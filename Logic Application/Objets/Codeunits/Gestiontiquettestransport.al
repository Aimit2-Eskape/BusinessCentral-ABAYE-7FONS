codeunit 60040 "Gestion étiquettes transport"
{


    trigger OnRun()
    begin
    end;

    var
        SalesSetup: Record "Sales & Receivables Setup";
        SalesShptHeader: Record "Sales Shipment Header";
        NoSeriesMgt: Codeunit "No. Series";

    procedure ShipmentLabel(_pSalesShptHeader: Record "Sales Shipment Header"; _pSalesHeader: Record "Sales Header")
    var
        ShipLabel: Record "Shipping Label";
        "Quantité_collis": Integer;
        transporteur: Record "Shipping Agent";
        lSalesLine: Record "Sales Line";
        lWeight: Decimal;
        lItem: Record Item;
    begin
        // AD Le 07-04-2007 => Gestion des étiquettes transports

        SalesSetup.GET();


        // Generation de l'enregistrement dans la table.
        // ---------------------------------------------
        ShipLabel.INIT();

        ShipLabel."Shipping Agent Code" := _pSalesShptHeader."Shipping Agent Code";
        ShipLabel.VALIDATE("Shipping Agent Services Code", _pSalesShptHeader."Shipping Agent Service Code");
        ShipLabel."Entry No." := NoSeriesMgt.GetNextNo(SalesSetup."Shipment label Entry Nos.", WORKDATE, TRUE);

        ShipLabel."BL No." := _pSalesShptHeader."No.";
        ShipLabel."BL Date" := _pSalesShptHeader."Posting Date";

        // ANI le 19-04-2016 : FE20160316 => N° de FVT édition de l'étiquette
        ShipLabel."Document No." := _pSalesHeader."No.";
        ShipLabel."Document Type" := _pSalesHeader."Document Type".AsInteger();
        // FIN ANI le 19-04-2016

        ShipLabel."Recipient Code" := _pSalesShptHeader."Sell-to Customer No.";

        ShipLabel."Recipient Person" := _pSalesShptHeader."Ship-to Contact";

        ShipLabel."Recipient Name" := _pSalesShptHeader."Ship-to Name";
        ShipLabel."Recipient Address" := _pSalesShptHeader."Ship-to Address";
        ShipLabel."Recipient Address 2" := _pSalesShptHeader."Ship-to Address 2";
        ShipLabel."Recipient Post Code" := _pSalesShptHeader."Ship-to Post Code";
        ShipLabel."Recipient City" := _pSalesShptHeader."Ship-to City";
        ShipLabel."Recipient Country Code" := _pSalesShptHeader."Ship-to Country/Region Code";

        ShipLabel."Recipient Phone No." := _pSalesShptHeader."Ship-To Phone No. VN";
        // ANI Le 07-04-2016 : FE20160316 => ajout adresse email
        // ShipLabel."Recipient Email" := _pSalesShptHeader."Ship-to E-mail";

        IF _pSalesShptHeader."Imperative Delivery Date" <> 0D THEN
            ShipLabel."Imperative date of Delivery" := _pSalesShptHeader."Imperative Delivery Date"
        ELSE
            IF _pSalesShptHeader."Promised Delivery Date" <> 0D THEN BEGIN
                ShipLabel."Imperative date of Delivery" := _pSalesShptHeader."Promised Delivery Date";
            END;

        ShipLabel."Delivery Instruction" := _pSalesShptHeader."Shipping Instructions";
        // ShipLabel."Cash on delivery" := _pSalesShptHeader."Montant Contre Remboursement";
        ShipLabel."External Document No." := _pSalesShptHeader."External Document No.";

        ShipLabel."Number of Pallets" := _pSalesShptHeader."Handling Unit Quantity";
        ShipLabel."Number of Box" := _pSalesShptHeader."Handling Unit Quantity";
        ShipLabel.Weight := _pSalesShptHeader."True Weight";

        // ANI Le 30-03-2016 : FE20160316 => on force pour la génération de l'étiquette
        IF ShipLabel."Number of Pallets" = 0 THEN ShipLabel."Number of Pallets" := 1;
        IF ShipLabel."Number of Box" = 0 THEN ShipLabel."Number of Box" := 1;
        // le poid est calculé à partir du poids brut de chaque article
        IF ShipLabel.Weight = 0 THEN BEGIN
            lSalesLine.RESET();
            lSalesLine.SETRANGE("Document No.", _pSalesHeader."No.");
            lSalesLine.SETRANGE("Document Type", _pSalesHeader."Document Type");
            lSalesLine.SETRANGE(Type, lSalesLine.Type::Item);
            lWeight := 0;
            IF lSalesLine.FINDFIRST() THEN
                REPEAT
                    lItem.GET(lSalesLine."No.");
                    lWeight += lItem."Gross Weight";
                UNTIL lSalesLine.NEXT() = 0;

            ShipLabel.Weight := lWeight;
        END;
        // FIN ANI Le 30-03-2016 : FE20160316

        // ShipLabel."Prise rdv transport" := _pSalesShptHeader."Prise rdv transport";
        ShipLabel."Number of Pallets Deposit On 1" := _pSalesShptHeader."Returnable Pallet Quantity";
        ShipLabel.INSERT;

        // Affectation des numéros de colis uniques.
        // -----------------------------------------
        IF ShipLabel."Number of Pallets" <> 0 THEN BEGIN
            ShipLabel."Start Label No." := NoSeriesMgt.GetNextNo(SalesSetup."Shipment label Nos.", WORKDATE, TRUE);
            ShipLabel."End Label No." := ShipLabel."Start Label No.";

            Quantité_collis := 1;
            WHILE Quantité_collis < ShipLabel."Number of Pallets" DO BEGIN
                ShipLabel."End Label No." := NoSeriesMgt.GetNextNo(SalesSetup."Shipment label Nos.", WORKDATE, TRUE);
                Quantité_collis += 1;
            END;

            IF NOT ShipLabel.MODIFY() THEN
                ShipLabel.INSERT;
        END;


        // Edition de l'étiquette.
        // -----------------------
        IF ShipLabel."Start Label No." <> '' THEN BEGIN
            IF transporteur.GET(ShipLabel."Shipping Agent Code") THEN
                IF transporteur."Label Report ID" <> 0 THEN BEGIN
                    ShipLabel.SETRECFILTER;
                    REPORT.RUNMODAL(transporteur."Label Report ID", FALSE, FALSE, ShipLabel);
                    ShipLabel.RESET();
                END

        END;
    end;
}

