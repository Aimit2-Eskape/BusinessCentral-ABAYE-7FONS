codeunit 50019 "Génération AR Edi"
{

    trigger OnRun()
    var
        Head: Record "Sales Header";
    begin
        Head.GET(Head."Document Type"::Order, 'CV-13004216');
        GenerateEDIOrders(Head);
    end;

    var
        FichierEdi: File;
        "--- Variable Générales ---": Integer;
        sep: Code[1];
        Ligne: Text[1024];
        i: Integer;
        "InfoSociété": Record "Company Information";
        TabCommentaire: array[5] of Text[250];
        Window: Dialog;
        CUFonctionEDI: Codeunit "Fonction EDI";
        Text010: Label 'Type adresse incorrect !';
        j: Integer;

    procedure GenerateEDIOrders(var SalesHeader: Record "Sales Header")
    var
        EdiHeader: Record "EDI Ordes Header__";
        SalesLine: Record "Sales Line";
        Cust: Record Customer;
        Item: Record Item;
        Param: Record "VN Generals Parameters";
        Ligne: array[2000] of Text[1024];
        Nomfichier: Text[250];
        LLigneEntete: Text[1024];
        "LModifDélaiLigne": Boolean;
        LModifPrixLigne: Boolean;
        LModifQteLigne: Boolean;
        "LModifDélaiEntete": Boolean;
        LModifPrixEntete: Boolean;
        LModifQteEntete: Boolean;
    begin
        sep := ';';

        IF NOT Cust.GET(SalesHeader."Sell-to Customer No.") THEN
            EXIT;

        IF (Cust."Code AR EDI" = '') OR (Cust."Date Début Export AR EDI" > WORKDATE()) THEN
            EXIT;

        Param.GET('FIC_EDI', Cust."Code AR EDI");
        Param.TESTFIELD(Param."Long Description 2");

        InfoSociété.GET();
        InfoSociété.TESTFIELD("Export EDI Folder");

        //TODO AzureFileShare FichierEdi.TEXTMODE(TRUE);
        //TODO AzureFileShare FichierEdi.WRITEMODE(TRUE);


        IF SalesHeader."No." = 'CV-13004216' THEN InfoSociété."Export EDI Folder" := 'c:\tmp';

        Nomfichier := InfoSociété."Export EDI Folder" + '/' + Param."Long Description 2";



        /*TODO AzureFileShare  IF FILE.EXISTS(Nomfichier) THEN
              FichierEdi.OPEN(Nomfichier)
          ELSE
              FichierEdi.CREATE(Nomfichier);

          FichierEdi.SEEK(FichierEdi.LEN); */

        //IF NOT FILE.EXISTS(Param.LongDescription) THEN
        //  FichierEdi.CREATE(Param.LongDescription)
        //ELSE

        EdiHeader.GET('ORDERS', SalesHeader."EDI Document No.");


        LLigneEntete := 'ENR' + sep;
        LLigneEntete += SalesHeader."No." + sep;
        LLigneEntete += CUFonctionEDI.FormatDate(SalesHeader."Order Date") + sep;
        LLigneEntete += Cust."Customer EDI Code" + sep;
        LLigneEntete += SalesHeader."EDI Document No." + sep;
        LLigneEntete += CUFonctionEDI.FormatDate(EdiHeader."EDI Document Date") + sep;

        IF SalesHeader."Promised Delivery Date" <> 0D THEN
            LLigneEntete += CUFonctionEDI.FormatDate(SalesHeader."Promised Delivery Date") + sep
        ELSE
            IF SalesHeader."Requested Delivery Date" <> 0D THEN
                LLigneEntete += CUFonctionEDI.FormatDate(SalesHeader."Requested Delivery Date") + sep
            ELSE
                LLigneEntete += CUFonctionEDI.FormatDate(SalesHeader."Order Date") + sep;

        LModifDélaiEntete := FALSE;
        LModifPrixEntete := FALSE;
        LModifQteEntete := FALSE;

        i := 0;
        SalesLine.RESET();
        SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
        SalesLine.SETRANGE("Document No.", SalesHeader."No.");
        SalesLine.SETRANGE(Type, SalesLine.Type::Item);
        IF SalesLine.FINDFIRST() THEN
            REPEAT
                i += 1;

                LModifDélaiLigne := FALSE;
                LModifPrixLigne := FALSE;
                LModifQteLigne := FALSE;

                CLEAR(Item);
                IF NOT Item.GET(SalesLine."No.") THEN;

                Ligne[i] := 'LIG' + sep;

                IF SalesLine."EDI Line No." <> 0 THEN
                    Ligne[i] += CUFonctionEDI.FormatInteger(SalesLine."EDI Line No.") + sep
                ELSE
                    Ligne[i] += CUFonctionEDI.FormatInteger(SalesLine."Line No.") + sep;

                Ligne[i] += Item.GTIN + sep;
                IF SalesLine."Promised Delivery Date" <> 0D THEN
                    Ligne[i] += CUFonctionEDI.FormatDate(SalesLine."Promised Delivery Date") + sep
                ELSE
                    IF SalesHeader."Requested Delivery Date" <> 0D THEN
                        Ligne[i] += CUFonctionEDI.FormatDate(SalesLine."Requested Delivery Date") + sep
                    ELSE
                        Ligne[i] += CUFonctionEDI.FormatDate(SalesHeader."Order Date") + sep;

                Ligne[i] += CUFonctionEDI.FormatDecimal(SalesLine."Net Unit Price") + sep;
                // MC Le 20-02-2014 => On passe la quantité EDI à la place de vide
                // Ancien Code
                // Ligne[i] += '' + sep;
                // Nouveau Code
                Ligne[i] += CUFonctionEDI.FormatDecimal(SalesLine."EDI Quantity") + sep;
                // FIN MC Le 20-02-2014
                Ligne[i] += CUFonctionEDI.FormatDecimal(SalesLine.Quantity) + sep;

                // Code Acceptation Ligne
                IF (SalesLine."Promised Delivery Date" <> 0D) AND
                   (SalesLine."Promised Delivery Date" <> SalesLine."Requested Delivery Date") THEN
                    LModifDélaiLigne := TRUE;

                IF (SalesLine."EDI Net Price" <> 0) AND (SalesLine."EDI Net Price" <> SalesLine."Net Unit Price") THEN
                    LModifPrixLigne := TRUE;

                IF (SalesLine."EDI Quantity" <> SalesLine.Quantity) THEN
                    LModifQteLigne := TRUE;

                // Mise à jour des codes acceptations Entete
                IF LModifDélaiLigne AND (NOT LModifDélaiEntete) THEN
                    LModifDélaiEntete := TRUE;
                IF LModifPrixLigne AND (NOT LModifPrixEntete) THEN
                    LModifPrixEntete := TRUE;
                IF LModifQteLigne AND (NOT LModifQteEntete) THEN
                    LModifQteEntete := TRUE;

                Ligne[i] += CodeACCEPT(LModifDélaiLigne, LModifPrixLigne, LModifQteLigne);

            UNTIL SalesLine.NEXT() = 0;

        LLigneEntete += CodeACCEPT(LModifDélaiEntete, LModifPrixEntete, LModifQteEntete);
        //TODO AzureFileShare FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(LLigneEntete));

        ExportAdresseFournisseur(SalesHeader."No.");
        ExportAdresseClient(SalesHeader, 'IV', SalesHeader."Bill-to Customer No.");
        ExportAdresseClient(SalesHeader, 'BY', SalesHeader."Sell-to Customer No.");
        ExportAdresseClient(SalesHeader, 'DP', SalesHeader."Sell-to Customer No.");

        /*TODO   FOR j := 1 TO i DO
              FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne[j]));


          FichierEdi.CLOSE; */

        SalesHeader.VALIDATE("EDI AR Generate", TRUE);
        SalesHeader.VALIDATE("EDI AR Date", WORKDATE());
        SalesHeader.VALIDATE("EDI AR Time", TIME);
        SalesHeader.VALIDATE("EDI AR User", USERID);
    end;

    procedure ExportAdresseFournisseur(DocNo: Code[20])
    var
        LLigne: Text[1024];
    begin
        // Export les données société dans la ligne d'adresse.
        // ---------------------------------------------------

        // ------------------------
        // Verification des données
        // ------------------------
        InfoSociété.TESTFIELD("Company EDI Code");

        LLigne := '';
        LLigne += 'ADR' + sep;
        LLigne += 'FOU' + sep;                        // Type adresse
        LLigne += DocNo + sep;         // No Facture
        LLigne += InfoSociété."Company EDI Code" + sep;   // Code Ean
        LLigne += InfoSociété.Name + sep;
        LLigne += InfoSociété.Address + sep;
        LLigne += InfoSociété."Address 2" + sep;
        LLigne += InfoSociété."Post Code" + sep;
        LLigne += InfoSociété.City + sep;
        LLigne += InfoSociété."Country/Region Code" + sep;
        LLigne += InfoSociété."VAT Registration No." + sep;
        LLigne += InfoSociété."Registration No." + sep;
        LLigne += InfoSociété."Stock Capital" + sep;

        // AD Le 06-09-2012
        LLigne += '' + sep;
        LLigne += InfoSociété."Legal Form" + sep;
        // FIN AD Le 06-09-2012


        //TODO AzureFileShare FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(LLigne));
    end;

    procedure ExportAdresseClient(LEntete: Record "Sales Header"; TypeAdresse: Code[10]; CodeClient: Code[20])
    var
        Client: Record Customer;
        LLigne: Text[1024];
    begin
        // Export les données société dans la ligne d'adresse.
        // ---------------------------------------------------

        Client.GET(CodeClient);

        // ------------------------
        // Verification des données
        // ------------------------
        Client.TESTFIELD("Customer EDI Code");


        LLigne := '';
        LLigne += 'ADR' + sep;
        LLigne += TypeAdresse + sep;             // Type adresse
        LLigne += LEntete."No." + sep;    // No Facture
        LLigne += Client."Customer EDI Code" + sep;            // Code Ean

        IF NOT Client."Adresse Edi Spécifique" THEN
            CASE TypeAdresse OF
                'IV':
                    BEGIN
                        LLigne += LEntete."Bill-to Name" + sep;
                        LLigne += LEntete."Bill-to Address" + sep;
                        LLigne += LEntete."Bill-to Address 2" + sep;
                        LLigne += LEntete."Bill-to Post Code" + sep;
                        LLigne += LEntete."Bill-to City" + sep;
                        LLigne += LEntete."Bill-to Country/Region Code" + sep;
                    END;
                'BY':
                    BEGIN
                        LLigne += LEntete."Sell-to Customer Name" + sep;
                        LLigne += LEntete."Sell-to Address" + sep;
                        LLigne += LEntete."Sell-to Address 2" + sep;
                        LLigne += LEntete."Sell-to Post Code" + sep;
                        LLigne += LEntete."Sell-to City" + sep;
                        LLigne += LEntete."Sell-to Country/Region Code" + sep;
                    END;
                'DP':
                    BEGIN
                        LLigne += LEntete."Ship-to Name" + sep;
                        LLigne += LEntete."Ship-to Address" + sep;
                        LLigne += LEntete."Ship-to Address 2" + sep;
                        LLigne += LEntete."Ship-to Post Code" + sep;
                        LLigne += LEntete."Ship-to City" + sep;
                        LLigne += LEntete."Ship-to Country/Region Code" + sep;
                    END;

                ELSE
                    ERROR(Text010, TypeAdresse)
            END
        ELSE BEGIN
            LLigne += Client."EDI Name" + sep;
            LLigne += Client."EDI Address" + sep;
            LLigne += Client."EDI Address 2" + sep;
            LLigne += Client."EDI Post Code" + sep;
            LLigne += Client."EDI City" + sep;
            LLigne += Client."EDI Country/Region Code" + sep;
        END;


        LLigne += Client."VAT Registration No." + sep;
        LLigne += '' + sep;
        LLigne += '' + sep;

        // AD Le 06-09-2012
        LLigne += '' + sep;
        LLigne += '' + sep;
        // FIN AD Le 06-09-2012

        //TODO  AzureFileShare FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(LLigne));
    end;

    procedure CodeACCEPT("_pDélai": Boolean; _Prix: Boolean; _Qte: Boolean) LCodeAcceptation: Code[20]
    begin
        LCodeAcceptation := '';

        IF _pDélai THEN
            LCodeAcceptation := 'DELAI';

        IF _Prix THEN BEGIN
            IF LCodeAcceptation <> '' THEN LCodeAcceptation := LCodeAcceptation + '-';
            LCodeAcceptation := LCodeAcceptation + 'PRIX';
        END;

        IF _Qte THEN BEGIN
            IF LCodeAcceptation <> '' THEN LCodeAcceptation += '-';
            LCodeAcceptation := LCodeAcceptation + 'QTE';
        END;

        IF LCodeAcceptation = '' THEN
            LCodeAcceptation := 'OK';
    end;
}

