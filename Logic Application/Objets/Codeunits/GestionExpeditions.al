codeunit 50003 "Gestion Expeditions"
{
    trigger OnRun()
    begin
        //MailAffretement
    end;

    var
        Mail001: Label 'ORDRE D''ENLEVEMENT %1';
        Mail002: Label 'Bonjour,<Br><BR>';
        Mail003: Label 'Nous avons un enlèvement à vous confier.<BR>';
        Mail004: Label 'Veuillez confirmer votre acceptation dans les <B><U>24 heures</B></U>. Sinon nous serons obligés de le confier à un autre transporteur.<BR><BR>';
        Mail005: Label '<U>ADRESSE DE LIVRAISON</U><BR>';
        Mail006: Label '          %1<BR>';
        Mail007: Label 'Si un rendez-vous est demandé, veuillez prendre rendez-vous avec le numéro de commande du client : %1.<BR>';
        Mail008: Label 'NOMBRE DE PALETTES : %1<BR>';
        Mail009: Label 'TYPE DE PALETTE : %1<BR>';
        Mail010: Label 'POIDS BRUT : %1<BR>';
        Mail011: Label 'DATE D''ENLEVEMENT : %1<BR>';
        Mail012: Label 'DATE DE LIVRAISON : %1<BR>';
        Mail013: Label 'Merci de votre collaboration.<BR>';
        Mail014: Label 'Le Moulin de la Trappe<BR>';
        Mail015: Label 'Tél standard : 04 70 48 14 70. En cas d''urgence, Père Raphael : 04 70 48 14 83<BR>';
        Mail016: Label 'NOMBRE DE COLIS : %1 <BR>';
        Mail006B: Label '          <B>%1</B><BR>';

    procedure EditerEtqBP(_pBP: Record "Warehouse Shipment Header"; _NbEtq: Integer)
    var
        LLigneBP: Record "Warehouse Shipment Line";
        LNb: Integer;
        LEntCde: Record "Sales Header";
        LItem: Record Item;
        LSalesSetup: Record "Sales & Receivables Setup";
        LNomFichierEtqPrdt: Text[1024];
        LFichierEtqPrdt: File;
        LNbPourLigne: Integer;
    begin

        CLEAR(LLigneBP);
        LLigneBP.SETRANGE("No.", _pBP."No.");
        IF LLigneBP.FINDFIRST() THEN BEGIN
            // Chargement de l'adresse
            CLEAR(LEntCde);
            IF LEntCde.GET(LLigneBP."Source Subtype", LLigneBP."Source No.") THEN;

            //LLigneBP."Format Etiquette Expédition" := 'ADA';


            // On compte le nb a imprimer
            IF _NbEtq = 0 THEN BEGIN
                LNb := 0;
                REPEAT
                    LItem.GET(LLigneBP."Item No.");
                    IF LItem."Units per Parcel" = 0 THEN LItem."Sales multiple" := 1;
                    LNbPourLigne := ROUND(LLigneBP."Qty. to Ship" / LItem."Sales multiple", 1, '>');
                    LNb += LNbPourLigne;

                UNTIL LLigneBP.NEXT() = 0;
            END
            ELSE
                LNb := _NbEtq;

            // Seuil étriquette
            LSalesSetup.GET();
            IF LNb > LSalesSetup."Seuil pour etq. colis" THEN
                IF NOT CONFIRM('Le nombre d''étiquette (%1) pour le BP %2 est suppérieur au seuil pour l''impression (%3)\Voulez vous quand même imprimer ?',
                     FALSE, LNb, _pBP."No.", LSalesSetup."Seuil pour etq. colis") THEN
                    EXIT;
        END;
    end;

    procedure AffecterNoLotDefaut(_pWhseLine: Record "Warehouse Shipment Line")
    var
        LReservation: Record "Reservation Entry";
        LCreateReservEntry: Codeunit "Create Reserv. Entry";
        LItem: Record Item;
    begin

        LItem.GET(_pWhseLine."Item No.");
        IF LItem."Item Tracking Code" = '' THEN EXIT;
        IF LItem."No Lot Spécifique par défaut" = '' THEN EXIT;

        CLEAR(LReservation);
        LReservation.SETRANGE("Source Type", _pWhseLine."Source Type");
        LReservation.SETRANGE("Source Subtype", _pWhseLine."Source Subtype");
        LReservation.SETRANGE("Source ID", _pWhseLine."Source No.");
        LReservation.SETRANGE("Source Ref. No.", _pWhseLine."Source Line No.");
        IF NOT LReservation.ISEMPTY THEN EXIT;


        // CLEAR(LReservation);

        // Gestion du numéro de série
        LCreateReservEntry.CreateReservEntryFor(
          _pWhseLine."Source Type",
          _pWhseLine."Source Subtype",
          _pWhseLine."Source No.",
          '',
          0,
          _pWhseLine."Source Line No.",
          _pWhseLine."Qty. per Unit of Measure",
          _pWhseLine."Qty. to Ship",
          _pWhseLine."Qty. to Ship (Base)",
          LReservation
        );

        //   '',
        //   LItem."No Lot Spécifique par défaut");

        IF LItem."DLUO par défaut" <> 0D THEN
            LCreateReservEntry.SetDates(0D, LItem."DLUO par défaut");

        LCreateReservEntry.CreateEntry(
          _pWhseLine."Item No.",
          '',
          _pWhseLine."Location Code",
          _pWhseLine.Description,
          0D,
          WORKDATE,
          0,
          Enum::"Reservation Status"::Prospect);
    end;

    procedure AffecterTransporteur(var _pSalesHeader: Record "Sales Header")
    var
        LGestionTrsp: Record "Shipping Agent Services Line";
        LSalesLine: Record "Sales Line";
        LSalesSetup: Record "Sales & Receivables Setup";
        Poids: Decimal;
    begin
        IF LGestionTrsp."Shipping Agent Code" <> '' THEN EXIT; // AD Le 11-07-2016 =

        Poids := 0;
        CLEAR(LSalesLine);
        LSalesLine.SETRANGE("Document Type", _pSalesHeader."Document Type");
        LSalesLine.SETRANGE("Document No.", _pSalesHeader."No.");
        IF LSalesLine.FINDFIRST() THEN
            REPEAT
                Poids += LSalesLine."Outstanding Quantity" * LSalesLine."Gross Weight";
            UNTIL LSalesLine.NEXT() = 0;

        // ANI Le 21-10-2016 FE20161003 Gestion téléphone DPD (ticket 15470)
        LSalesSetup.GET();
        IF (NOT PaysExport(_pSalesHeader."Ship-to Country/Region Code")) AND // le pays est France
          (Poids < LSalesSetup."Poids Limite Messagerie") AND // le poids de facture ne dépasse pas le poids limite messagerie
          (_pSalesHeader."Ship-to GSM No." <> '') // le téléphone GSM livraison est renseigné
          THEN BEGIN
            // on affecte le transporteur paramétré dans "Transporteur si mobile"
            IF LSalesSetup."Transporteur si mobile" <> '' THEN BEGIN
                _pSalesHeader.VALIDATE("Shipping Agent Code", LSalesSetup."Transporteur si mobile");
                //_pSalesHeader.VALIDATE("Shipping Agent Service Code", LSalesSetup."Transporteur si mobile");
                EXIT;
            END;
        END;
        // FIN ANI Le 21-10-2016 FE20161003

        // AD Le 11-07-2016 =>
        LSalesSetup.GET();
        IF Poids >= LSalesSetup."Poids Limite Messagerie" THEN BEGIN
            _pSalesHeader.VALIDATE("Shipping Agent Code", LSalesSetup."Transporteur Messagerie");
            _pSalesHeader.VALIDATE("Shipping Agent Service Code", LSalesSetup."Prestation Messagerie");
            EXIT;
        END;
        // FIN AD Le 11-07-2016

        LGestionTrsp.SETFILTER("Max Weight", '>=%1', Poids);
        IF NOT PaysExport(_pSalesHeader."Ship-to Country/Region Code") THEN BEGIN
            LGestionTrsp.SETRANGE(Type, LGestionTrsp.Type::"Transport Sector Code");
            LGestionTrsp.SETRANGE(Code, COPYSTR(_pSalesHeader."Ship-to Post Code", 1, 2));
            IF LGestionTrsp.FINDFIRST() THEN BEGIN
                _pSalesHeader.VALIDATE("Shipping Agent Code", LGestionTrsp."Shipping Agent Code");
                _pSalesHeader.VALIDATE("Shipping Agent Service Code", LGestionTrsp."Shipping Agent Services Code");
                EXIT;
            END;
        END;

        LGestionTrsp.SETRANGE(Type, LGestionTrsp.Type::"All Customers");
        LGestionTrsp.SETRANGE(Code);
        IF LGestionTrsp.FINDFIRST() THEN BEGIN
            _pSalesHeader.VALIDATE("Shipping Agent Code", LGestionTrsp."Shipping Agent Code");
            _pSalesHeader.VALIDATE("Shipping Agent Service Code", LGestionTrsp."Shipping Agent Services Code");
            EXIT;
        END;
    end;

    procedure GetRangEditionVPC(_pSalesHeader: Record "Sales Header"): Integer
    var
        LRangExport: Integer;
        LSalesLine: Record "Sales Line";
        LShipAgent: Record "Shipping Agent";
    begin
        // Initialisation du rang - par défaut c'est 3 (l'ordre des controles est important)
        LRangExport := 300000;

        // Si Forcer Debut c'est 1
        IF _pSalesHeader."Groupe 1 Impression Facture" THEN
            EXIT(100);

        // Si l'adresse de livraion est différente de l'adresse de donneur d'ordre, c'est 1
        IF PointDeChute(_pSalesHeader) THEN
            LRangExport := 100;

        // Sauf pour les factures à mettre dans le colis. dans ce cas, on reste en 3
        IF _pSalesHeader."Facture Dans le Colis" THEN
            LRangExport := 300000;

        // Les commande avec **  ??????, c'est 1
        IF COPYSTR(_pSalesHeader."External Document No.", 1, 2) = '**' THEN LRangExport := 100;

        // Si la commande contient un article fromage, c'est 1
        _pSalesHeader.CALCFIELDS("Contient Article fromage");
        IF _pSalesHeader."Contient Article fromage" THEN LRangExport := 100;

        // Si export c'est
        IF PaysExport(_pSalesHeader."Ship-to Country/Region Code") THEN LRangExport := 100;

        IF LShipAgent.GET(_pSalesHeader."Shipping Agent Code") THEN
            LRangExport += LShipAgent."Tri Armoire Picking";

        // AD Le 22-12-2015
        CLEAR(LSalesLine);
        LSalesLine.SETRANGE("Document Type", _pSalesHeader."Document Type");
        LSalesLine.SETRANGE("Document No.", _pSalesHeader."No.");
        LSalesLine.SETRANGE(Type, LSalesLine.Type::Item);
        LSalesLine.SETFILTER("Type Produit", '%1|%2', LSalesLine."Type Produit"::Normal, LSalesLine."Type Produit"::Fromage);
        IF LSalesLine.FINDFIRST() THEN
            REPEAT
                LRangExport += Round(LSalesLine.Quantity);
            UNTIL LSalesLine.NEXT() = 0;


        EXIT(LRangExport);
    end;

    procedure PointDeChute(_pSalesHeader: Record "Sales Header"): Boolean
    begin
        IF (_pSalesHeader."Ship-to Name" <> _pSalesHeader."Sell-to Customer Name") OR
            (_pSalesHeader."Ship-to Name 2" <> _pSalesHeader."Sell-to Customer Name 2") OR
            (_pSalesHeader."Ship-to Address" <> _pSalesHeader."Sell-to Address") OR
            (_pSalesHeader."Ship-to Address 2" <> _pSalesHeader."Sell-to Address 2") OR
            (_pSalesHeader."Ship-to City" <> _pSalesHeader."Sell-to City") OR
            (_pSalesHeader."Ship-to Contact" <> _pSalesHeader."Sell-to Contact") OR
            (_pSalesHeader."Ship-to Post Code" <> _pSalesHeader."Sell-to Post Code") OR
            (_pSalesHeader."Ship-to County" <> _pSalesHeader."Sell-to County") THEN
            //(_pSalesHeader."Ship-to Country/Region Code" <> _pSalesHeader."Sell-to Country/Region Code") THEN
         EXIT(TRUE) ELSE
            EXIT(FALSE)
    end;

    procedure PointDeChuteBL(_pSalesShip: Record "Sales Shipment Header"): Boolean
    begin
        IF (_pSalesShip."Ship-to Name" <> _pSalesShip."Sell-to Customer Name") OR
            (_pSalesShip."Ship-to Name 2" <> _pSalesShip."Sell-to Customer Name 2") OR
            (_pSalesShip."Ship-to Address" <> _pSalesShip."Sell-to Address") OR
            (_pSalesShip."Ship-to Address 2" <> _pSalesShip."Sell-to Address 2") OR
            (_pSalesShip."Ship-to City" <> _pSalesShip."Sell-to City") OR
            (_pSalesShip."Ship-to Contact" <> _pSalesShip."Sell-to Contact") OR
            (_pSalesShip."Ship-to Post Code" <> _pSalesShip."Sell-to Post Code") OR
            (_pSalesShip."Ship-to County" <> _pSalesShip."Sell-to County") THEN
            //(_pSalesHeader."Ship-to Country/Region Code" <> _pSalesHeader."Sell-to Country/Region Code") THEN
         EXIT(TRUE) ELSE
            EXIT(FALSE)
    end;

    procedure PointDeChuteFacture(_pInvoiceHeader: Record "Sales Invoice Header"): Boolean
    begin
        IF (_pInvoiceHeader."Ship-to Name" <> _pInvoiceHeader."Sell-to Customer Name") OR
            (_pInvoiceHeader."Ship-to Name 2" <> _pInvoiceHeader."Sell-to Customer Name 2") OR
            (_pInvoiceHeader."Ship-to Address" <> _pInvoiceHeader."Sell-to Address") OR
            (_pInvoiceHeader."Ship-to Address 2" <> _pInvoiceHeader."Sell-to Address 2") OR
            (_pInvoiceHeader."Ship-to City" <> _pInvoiceHeader."Sell-to City") OR
            (_pInvoiceHeader."Ship-to Contact" <> _pInvoiceHeader."Sell-to Contact") OR
            (_pInvoiceHeader."Ship-to Post Code" <> _pInvoiceHeader."Sell-to Post Code") OR
            (_pInvoiceHeader."Ship-to County" <> _pInvoiceHeader."Sell-to County") THEN
            //(_pInvoiceHeader."Ship-to Country/Region Code" <> _pInvoiceHeader."Sell-to Country/Region Code") THEN
         EXIT(TRUE) ELSE
            EXIT(FALSE)
    end;

    procedure GetRangEditionVPCSecours(_pSalesHeader: Record "Sales Invoice Header"): Integer
    var
        LRangExport: Integer;
        LSalesLine: Record "Sales Invoice Line";
    begin
        // Initialisation du rang - par défaut c'est 3 (l'ordre des controles est important)
        LRangExport := 300000;

        // Si Forcer Debut c'est 1
        IF _pSalesHeader."Groupe 1 Impression Facture" THEN
            EXIT(100);

        // Si l'adresse de livraion est différente de l'adresse de donneur d'ordre, c'est 1
        IF PointDeChuteSecours(_pSalesHeader) THEN
            LRangExport := 100;

        // Sauf pour les factures à mettre dans le colis. dans ce cas, on reste en 3
        IF _pSalesHeader."Facture Dans le Colis" THEN
            LRangExport := 300000;

        // Les commande avec **  ??????, c'est 1
        IF COPYSTR(_pSalesHeader."External Document No.", 1, 2) = '**' THEN LRangExport := 100;

        // Si la commande contient un article fromage, c'est 1
        _pSalesHeader.CALCFIELDS("Contient Article fromage");
        IF _pSalesHeader."Contient Article fromage" THEN LRangExport := 100;

        // AD Le 22-12-2015
        CLEAR(LSalesLine);
        LSalesLine.SETRANGE("Document No.", _pSalesHeader."No.");
        LSalesLine.SETRANGE(Type, LSalesLine.Type::Item);
        LSalesLine.SETFILTER("Type Produit", '%1|%2', LSalesLine."Type Produit"::Normal, LSalesLine."Type Produit"::Fromage);
        IF LSalesLine.FINDFIRST() THEN
            REPEAT
                LRangExport += LSalesLine.Quantity;
            UNTIL LSalesLine.NEXT() = 0;


        EXIT(LRangExport);
    end;

    procedure PointDeChuteSecours(_pSalesHeader: Record "Sales Invoice Header"): Boolean
    begin
        IF (_pSalesHeader."Ship-to Name" <> _pSalesHeader."Sell-to Customer Name") OR
            (_pSalesHeader."Ship-to Name 2" <> _pSalesHeader."Sell-to Customer Name 2") OR
            (_pSalesHeader."Ship-to Address" <> _pSalesHeader."Sell-to Address") OR
            (_pSalesHeader."Ship-to Address 2" <> _pSalesHeader."Sell-to Address 2") OR
            (_pSalesHeader."Ship-to City" <> _pSalesHeader."Sell-to City") OR
            (_pSalesHeader."Ship-to Contact" <> _pSalesHeader."Sell-to Contact") OR
            (_pSalesHeader."Ship-to Post Code" <> _pSalesHeader."Sell-to Post Code") OR
            (_pSalesHeader."Ship-to County" <> _pSalesHeader."Sell-to County") THEN
            EXIT(TRUE) ELSE
            EXIT(FALSE)
    end;

    procedure AffecteRangSecours()
    var
        LFac: Record "Sales Invoice Header";
    begin
        CLEAR(LFac);
        LFac.SETRANGE("Lot Validation VPC", 'L15-00019');
        //LFac.SETRANGE("No.", 'FV-15000077');
        LFac.FINDFIRST();
        REPEAT
            LFac."Rang Impression" := GetRangEditionVPCSecours(LFac);
            LFac.MODIFY();
        UNTIL LFac.NEXT() = 0;
    end;

    procedure PaysExport(_Pays: Code[10]): Boolean
    var
        LCompanyInfo: Record "Company Information";
    begin
        LCompanyInfo.GET();

        IF (_Pays = '') OR (_Pays = LCompanyInfo."Country/Region Code") THEN
            EXIT(FALSE)
        ELSE
            EXIT(TRUE);
    end;

    procedure PaysHorsCEE(_Pays: Code[10]): Boolean
    var
        LCompanyInfo: Record "Company Information";
        LPays: Record "Country/Region";
    begin
        LCompanyInfo.GET();

        IF (_Pays = '') OR (_Pays = LCompanyInfo."Country/Region Code") THEN
            EXIT(FALSE)
        ELSE BEGIN
            LPays.GET(_Pays);
            EXIT(LPays."EU Country/Region Code" = '')
        END;
    end;

    procedure MailAffretement(_pSalesHeader: Record "Sales Header"; _pTransporteur: Code[10]; _pNbpalettes: Integer; _ptypepalette: Text[50]; _PoidsBrut: Decimal; _pNbcolis: Integer)
    var
        Transporteur: Record "Shipping Agent";
        CompanyInfo: Record "Company Information";
        Cust: Record Customer;
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        BodyText: Text;
        Recipients: List of [Text];
    begin
        Transporteur.Get(_pTransporteur);
        CompanyInfo.Get();
        Cust.Get(_pSalesHeader."Sell-to Customer No.");

        // Construction du body HTML
        BodyText :=
            Mail002 + '<br>' +
            Mail003 + '<br>' +
            Mail004 + '<br>' +
            Mail005 + '<br>' +
            StrSubstNo(Mail006, _pSalesHeader."Ship-to Name") + '<br>';

        if _pSalesHeader."Ship-to Address" <> '' then
            BodyText += StrSubstNo(Mail006, _pSalesHeader."Ship-to Address") + '<br>';

        if _pSalesHeader."Ship-to Address 2" <> '' then
            BodyText += StrSubstNo(Mail006, _pSalesHeader."Ship-to Address 2") + '<br>';

        BodyText += '<br>' +
            StrSubstNo(Mail007, _pSalesHeader."External Document No.") + '<br>' +
            StrSubstNo(Mail008, _pNbpalettes) + '<br>' +
            StrSubstNo(Mail016, _pNbcolis) + '<br>' +
            StrSubstNo(Mail009, _ptypepalette) + '<br>' +
            StrSubstNo(Mail010, Format(_PoidsBrut)) + '<br>' +
            StrSubstNo(Mail011, _pSalesHeader."Date départ") + '<br>';

        if _pSalesHeader."Requested Delivery Date" = 0D then
            BodyText += StrSubstNo(Mail012, 'DELAI STANDARD') + '<br>'
        else
            BodyText += StrSubstNo(Mail012, _pSalesHeader."Requested Delivery Date") + '<br>';

        BodyText += '<br>' + Mail013 + '<br>' + Mail014 + '<br>' + Mail015;

        // Destinataires
        Recipients.Add(Transporteur."Primary Email");

        if Transporteur."Secondary Email" <> '' then
            Recipients.Add(Transporteur."Secondary Email");

        // Création du message
        EmailMessage.Create(
            Recipients,
            StrSubstNo(Mail001, CompanyInfo.Name),
            BodyText,
            true); // true = HTML

        // Envoi via scénario par défaut
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    procedure MailAffretementExpeditionEnreg(_pSalesShipmentHeader: Record "Sales Shipment Header"; _pTransporteur: Code[10]; _pNbpalettes: Integer; _ptypepalette: Text[50]; _PoidsBrut: Decimal; _pNbcolis: Integer)
    var
        Transporteur: Record "Shipping Agent";
        CompanyInfo: Record "Company Information";
        Cust: Record Customer;
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        BodyText: Text;
        Recipients: List of [Text];
    begin
        Transporteur.Get(_pTransporteur);
        CompanyInfo.Get();
        Cust.Get(_pSalesShipmentHeader."Sell-to Customer No.");

        // Construction du corps HTML
        BodyText :=
            Mail002 + '<br>' +
            Mail003 + '<br>' +
            Mail004 + '<br>' +
            Mail005 + '<br>' +
            StrSubstNo(Mail006, _pSalesShipmentHeader."Ship-to Name") + '<br>';

        if _pSalesShipmentHeader."Ship-to Address" <> '' then
            BodyText += StrSubstNo(Mail006, _pSalesShipmentHeader."Ship-to Address") + '<br>';

        if _pSalesShipmentHeader."Ship-to Address 2" <> '' then
            BodyText += StrSubstNo(Mail006, _pSalesShipmentHeader."Ship-to Address 2") + '<br>';

        if _pSalesShipmentHeader."Ship-to County" <> '' then
            BodyText += StrSubstNo(Mail006, _pSalesShipmentHeader."Ship-to County") + '<br>';

        BodyText +=
            StrSubstNo(
                Mail006,
                _pSalesShipmentHeader."Ship-to Post Code" + ' ' +
                _pSalesShipmentHeader."Ship-to City") + '<br>';

        if _pSalesShipmentHeader."Ship-To Phone No. VN" <> '' then
            BodyText += StrSubstNo(
                Mail006,
                _pSalesShipmentHeader.FieldCaption("Ship-To Phone No. VN") +
                ' : ' + _pSalesShipmentHeader."Ship-To Phone No. VN") + '<br>';

        if _pSalesShipmentHeader."Ship-to GSM No." <> '' then
            BodyText += StrSubstNo(
                Mail006,
                _pSalesShipmentHeader.FieldCaption("Ship-to GSM No.") +
                ' : ' + _pSalesShipmentHeader."Ship-to GSM No.") + '<br>';

        if Cust."Fax No." <> '' then
            BodyText += StrSubstNo(
                Mail006,
                Cust.FieldCaption("Fax No.") + ' : ' + Cust."Fax No.") + '<br>';

        if _pSalesShipmentHeader."Ship-to E-mail" <> '' then
            BodyText += StrSubstNo(
                Mail006,
                _pSalesShipmentHeader.FieldCaption("Ship-to E-mail") +
                ' : ' + _pSalesShipmentHeader."Ship-to E-mail") + '<br>';

        BodyText += '<br>' +
            StrSubstNo(Mail006B, _pSalesShipmentHeader."Shipping Instructions") + '<br><br>' +
            StrSubstNo(Mail007, _pSalesShipmentHeader."External Document No.") + '<br>' +
            StrSubstNo(Mail008, _pNbpalettes) + '<br>' +
            StrSubstNo(Mail016, _pNbcolis) + '<br>' +
            StrSubstNo(Mail009, _ptypepalette) + '<br>' +
            StrSubstNo(Mail010, Format(_PoidsBrut)) + '<br>' +
            StrSubstNo(Mail011, _pSalesShipmentHeader."Date départ") + '<br>';

        if _pSalesShipmentHeader."Requested Delivery Date" = 0D then
            BodyText += StrSubstNo(Mail012, 'DELAI STANDARD') + '<br>'
        else
            BodyText += StrSubstNo(Mail012, _pSalesShipmentHeader."Requested Delivery Date") + '<br>';

        BodyText += '<br>' + Mail013 + '<br>' + Mail014 + '<br>' + Mail015;

        // Destinataires
        Recipients.Add(Transporteur."Primary Email");

        if Transporteur."Secondary Email" <> '' then
            Recipients.Add(Transporteur."Secondary Email");

        // Création message
        EmailMessage.Create(
            Recipients,
            StrSubstNo(Mail001, CompanyInfo.Name),
            BodyText,
            true); // HTML

        // Envoi
        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
    end;
}

