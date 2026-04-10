pageextension 50049 "Transport Buffer Page" extends "Transport Buffer Page"//60011
{
    layout
    {
        addafter("Imperative Delivery Date")
        {

            field("Joint Au Bl"; Rec."Joint Au Bl")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Joint Au Bl field.';
                trigger OnDrillDown()
                var
                    LShipHeader: Record "Sales Shipment Header";
                    LsalesHeader: Record "Sales Header";
                    LFrmBL: Page "Posted Sales Shipments";
                begin
                    LsalesHeader.GET(LsalesHeader."Document Type"::Order, Rec."Order No.");

                    CLEAR(LShipHeader);
                    LShipHeader.SETCURRENTKEY("Sell-to Customer No.", "No.");
                    LShipHeader.SETRANGE("Sell-to Customer No.", LsalesHeader."Sell-to Customer No.");
                    LShipHeader.SETRANGE("Posting Date", CALCDATE('<-7D>', WORKDATE()), WORKDATE());

                    CLEAR(LFrmBL);
                    LFrmBL.SETTABLEVIEW(LShipHeader);
                    LFrmBL.LOOKUPMODE(TRUE);

                    IF LFrmBL.RUNMODAL = ACTION::LookupOK THEN BEGIN
                        LFrmBL.GETRECORD(LShipHeader);
                        Rec.VALIDATE("Joint Au Bl", LShipHeader."No.");
                    END;
                end;
            }
        }
        addafter(Group)
        {
            part(Shipement_Packaging; "Shipement Packaging")
            {
                ApplicationArea = All;
                SubPageView = SORTING("Shipment no", "Packaging Code") ORDER(Ascending);
                SubPageLink = "Shipment no" = FIELD("Order No.");
                ShowFilter = true;
                UpdatePropagation = Both;
            }
        }

    }

    procedure MailEnlevement()
    var
        LGestionExp: Codeunit "Gestion Expeditions";
        LSalesHeader: Record "Sales Header";
        LEmballage: Record "Shipement Packaging";
        LParam: Record "VN Generals Parameters";
    begin
        LSalesHeader.GET(LSalesHeader."Document Type"::Order, Rec."Order No.");
        LEmballage.SETRANGE("Shipment no", Rec."Order No.");
        IF LEmballage.FINDFIRST() THEN LParam.GET('EMBALLAGE', LEmballage."Packaging Code");

        // FBO le 28-07-2017 => Ajout du nombre de colis dans mail transporteur
        // LGestionExp.MailAffretement(LSalesHeader, "Shipping Agent Code", "Nb Unité manut. réel (saisi)", LParam.LongDescription, "Poids réel (saisi)")
        LGestionExp.MailAffretement(LSalesHeader, Rec."Shipping Agent Code", Rec."Handling Unit Quantity", LParam."Long Description 1", Rec."True Weight", CalculerNbColis());
        // FIN FBO le 28-07-2017
    end;

    procedure CalculerNbColis(): Integer
    var
        Lrec_ShipmentLine: Record "Warehouse Shipment Line";
        Lrec_Item: Record Item;
        Lint_NbColisTheoligne: Integer;
        Lint_NbColisTheorique: Integer;
    begin
        // FBO le 28-07-2017 => Ajout du nombre de colis dans mail transporteur
        Lrec_ShipmentLine.SETRANGE("No.", Rec."Order No.");
        Lrec_ShipmentLine.SETFILTER("Qty. to Ship", '<>0');
        IF Lrec_ShipmentLine.FINDSET() then
            REPEAT
                IF Lrec_Item.GET(Lrec_ShipmentLine."Item No.") THEN BEGIN
                    IF Lrec_Item."Sales multiple" = 0 THEN Lrec_Item."Sales multiple" := 1;
                    Lint_NbColisTheoligne := ROUND(Lrec_ShipmentLine."Qty. to Ship" / Lrec_Item."Sales multiple", 1, '>');
                    Lint_NbColisTheorique += Lint_NbColisTheoligne;
                END;
            UNTIL Lrec_ShipmentLine.NEXT() = 0;
        EXIT(Lint_NbColisTheorique);
    end;

}
