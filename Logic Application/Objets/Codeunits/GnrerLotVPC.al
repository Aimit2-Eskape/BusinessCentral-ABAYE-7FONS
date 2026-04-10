codeunit 50050 "Générer Lot VPC"
{

    TableNo = "Sales Header";

    trigger OnRun()
    var
        lSalesHeader: Record "Sales Header";
    begin
        // ANI Le 23-03-2016 : FE20160316 => sélection manuelle des factures VPC à valider
        Rec.MARKEDONLY := TRUE;
        lSalesHeader.COPY(Rec);

        LotValidationVPC(lSalesHeader);
        // FIN ANI Le 23-03-2016
    end;

    var
        ESK001: Label 'Voulez vous créer un lot avec les %1 factures V.P.C. non validées ?';
        SalesSetup: Record "Sales & Receivables Setup";
        ESK002: Label 'Voules vous valider les factures du lot %1 ?';
        ESK003: Label 'Aucun lot à générer.';
        ESK004: Label 'Téléphone Obligatoire !';
        ESK005: Label 'Des lignes de type Article sans code article sont présentes. Veuillez les traiter.';

    procedure LotValidationVPC(var pSalesHeader: Record "Sales Header")
    var
        LFac: Record "Sales Header";
        LNoSeriesMgt: Codeunit "No. Series";
        LNoSerieLotVal: Code[10];
        LNoLotVal: Code[10];
        LLot: Record "Lot VPC";
        LrptVal: Report "Batch Post Sales Invoices VPC";
        LGestionExp: Codeunit "Gestion Expeditions";
    begin
        // ANI Le 23-03-2016 : FE20160316 => sélection manuelle des factures VPC à valider
        IF pSalesHeader.COUNT = 0 THEN BEGIN
            // Pose des filtres
            CLEAR(LFac);
            LFac.SETRANGE("Document Type", LFac."Document Type"::Invoice);
            LFac.SETRANGE("On Hold", '');
            LFac.SETRANGE("Nature Commande", LFac."Nature Commande"::"V.P.C.");
            LFac.SETRANGE("Vérification VPC OK", TRUE);
        END ELSE BEGIN
            LFac.COPY(pSalesHeader);
        END;
        // FIN ANI Le 23-03-2016

        // Si rien a valider -> erreur
        IF NOT LFac.FINDFIRST() THEN ERROR(ESK003);

        // Confirmation
        IF NOT CONFIRM(ESK001, TRUE, LFac.COUNT) THEN EXIT;

        // ANI Le 23-03-2016 : FE20160316 => Purge des anciens lots (ne garde que la semaine en cours)
        PurgeLotsVPC('<-7D>');

        // On recherche le numéro du lot à réaliser.
        SalesSetup.GET();
        SalesSetup.TESTFIELD("Lot Validation VPC Nos.");
        // LNoSeriesMgt.InitSeries(SalesSetup."Lot Validation VPC Nos.", '', 0D, LNoLotVal, LNoSerieLotVal);
        LNoLotVal := LNoSeriesMgt.GetNextNo(SalesSetup."Lot Validation VPC Nos.", 0D, true);

        LNoSerieLotVal := SalesSetup."Lot Validation VPC Nos.";
        // On créer le lot
        CLEAR(LLot);
        LLot.VALIDATE("No Lot", LNoLotVal);
        LLot.VALIDATE("Type Lot", LLot."Type Lot"::Validation);
        LLot.VALIDATE("Date lot", WORKDATE());
        LLot.VALIDATE("Heure Lot", TIME);
        LLot.INSERT;

        // On affecte le lot
        REPEAT
            LFac.VALIDATE("Lot Validation VPC", LLot."No Lot");
            IF LFac."Shipping Agent Code" = '' THEN
                LGestionExp.AffecterTransporteur(LFac);
            LFac.MODIFY();
        UNTIL LFac.NEXT() = 0;



        // On Commit pour la suite
        COMMIT();

        // On demande la validation
        IF NOT CONFIRM(ESK002, TRUE, LLot."No Lot") THEN EXIT;

        // On lance la validation par lot
        LFac.SETRANGE("Lot Validation VPC", LLot."No Lot");
        LrptVal.CalculateInvoiceDiscount();
        LrptVal.SETTABLEVIEW(LFac);
        LrptVal.RUNMODAL;
    end;

    local procedure _PurgeLotsVPC(pBeginDate: Date; pEndDate: Date)
    var
        lLotVPC: Record "Lot VPC";
    begin
        // ANI Le 23-03-2016 : FE20160316 => Purge des anciens lots (ne garde que la semaine en cours)

        CLEAR(lLotVPC);

        lLotVPC.SETRANGE(Archived, FALSE); // on ne prend que ceux qui n'ont pas déjà été archivés

        IF (pBeginDate <> 0D) AND (pEndDate <> 0D) THEN
            // entre...
            lLotVPC.SETFILTER("Date lot", '>=%1&<=%2', pBeginDate, pEndDate)
        ELSE IF (pBeginDate = 0D) AND (pEndDate <> 0D) THEN
            // jusqu'à...
            lLotVPC.SETFILTER("Date lot", '<=%1', pEndDate)
        ELSE IF (pBeginDate <> 0D) AND (pEndDate = 0D) THEN
            // à partir de...
            lLotVPC.SETFILTER("Date lot", '>=%1', pBeginDate)
        ELSE IF NOT CONFIRM('Voulez-vous tout purger ?') THEN
            // sinon, on archive tout ?
            EXIT;

        lLotVPC.MODIFYALL(Archived, TRUE, TRUE);
    end;

    procedure PurgeLotsVPC(pDateExpression: Text[250])
    begin
        // ANI Le 23-03-2016 : FE20160316 => Purge des anciens lots (ne garde que la semaine en cours)
        //Exemple : _PurgeLotsVPC(0D, CALCDATE('<CW-7D>', WORKDATE())); // purge jusqu'au dernier jour de la semaine précédente => ne garde que la semaine en cours
        _PurgeLotsVPC(0D, CALCDATE(pDateExpression, WORKDATE()));
    end;

    procedure VerifierFactureVPC(var _pSalesHeader: Record "Sales Header")
    var
        GestionTransport: Codeunit "Gestion Expeditions";
        LPrestTransport: Record "Shipping Agent Services";
        LTransport: Record "Shipping Agent";
        LSalesLine: Record "Sales Line";
    begin

        // AD Le 23-11-2016 => Demande de FA par mail
        IF (_pSalesHeader."Ship-To Phone No. VN" = '') AND (STRLEN(_pSalesHeader."Ship-to GSM No.") <> 0) THEN
            _pSalesHeader."Ship-To Phone No. VN" := _pSalesHeader."Ship-to GSM No.";
        // FIN AD Le 23-11-2016

        IF _pSalesHeader."Shipping Agent Code" = '' THEN
            GestionTransport.AffecterTransporteur(_pSalesHeader);

        _pSalesHeader.TESTFIELD("Shipping Agent Code");
        _pSalesHeader.TESTFIELD("Shipping Agent Service Code");
        _pSalesHeader.TESTFIELD("Ship-to Country/Region Code");
        _pSalesHeader.TESTFIELD("Sell-to Country/Region Code");
        _pSalesHeader.TESTFIELD("Bill-to Country/Region Code");

        //GB Le 27-10-2016 : FE20161003 Contrôle pays par rapport au pays transporteur
        IF LTransport.GET(_pSalesHeader."Shipping Agent Code") THEN
            IF LTransport."Country/Region Code" <> '' THEN
                _pSalesHeader.TESTFIELD("Ship-to Country/Region Code", LTransport."Country/Region Code");
        //FIN GB Le 27-10-2016

        LPrestTransport.GET(_pSalesHeader."Shipping Agent Code", _pSalesHeader."Shipping Agent Service Code");
        IF LPrestTransport."N° Téléphone Obligatoire" THEN
            IF (STRLEN(_pSalesHeader."Ship-To Phone No. VN") + STRLEN(_pSalesHeader."Ship-to GSM No.")) = 0 THEN
                ERROR(ESK004);

        IF LPrestTransport."N° Portable Obligatoire" THEN
            _pSalesHeader.TESTFIELD("Ship-to GSM No.");


        //GB Le 27-10-2016 : FE20161003 Ne pas pouvoir trairer le document si des lignes de type article sont sans code article
        LSalesLine.RESET();
        LSalesLine.SETRANGE("Document Type", _pSalesHeader."Document Type");
        LSalesLine.SETRANGE("Document No.", _pSalesHeader."No.");
        LSalesLine.SETRANGE(Type, LSalesLine.Type::Item);
        LSalesLine.SETFILTER("No.", '=%1', '');
        IF NOT LSalesLine.ISEMPTY THEN ERROR(ESK005);
        //FIN GB Le 27-10-2016
    end;
}

