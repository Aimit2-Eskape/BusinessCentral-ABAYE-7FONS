pageextension 50023 "Posted Sales Shipment" extends "Posted Sales Shipment" //130
{
    layout
    {
        moveafter("Sell-to Address 2"; "Sell-to County")
        modify("Sell-to County")
        {
            Editable = false;
            ApplicationArea = All;
            Visible = true;
        }

        moveafter("Ship-to Address 2"; "Ship-to County")

        modify("Ship-to County")
        {
            Editable = false;
            ApplicationArea = All;
            Visible = true;
        }

        addafter("Shipment Date")
        {
            field("Shipping Instructions"; Rec."Shipping Instructions")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field("True Weight"; Rec."True Weight")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(PrintCertificateofSupply)
        {
            action(Emballage)
            {
                RunObject = Page Emballages;
                RunPageLink = "Shipment no" = FIELD("No.");
                RunPageView = SORTING("Shipment no", "Packaging Code")
                              ORDER(Ascending);
                ApplicationArea = All;
            }
        }
        addafter("&Track Package")
        {
            action("Créer Paking List")
            {
                Caption = 'Créer Paking List';
                ApplicationArea = All;

                trigger OnAction()
                var
                    CreatePaking: Codeunit "Creation Colisage";
                begin
                    CLEAR(CreatePaking);
                    CreatePaking.RUN(Rec);
                    MESSAGE('Paking Liste Créer');
                end;
            }
        }

        addafter("&Navigate")
        {
            action("Mail Transporteur")
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Trigger OnAction()
                BEGIN
                    MailEnlevement
                END;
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
        // FBO le 28-07-2017 => Permettre l'envoi de mail transporteur depuis les expéditions enregistrées
        LEmballage.SETRANGE("Shipment no", Rec."No.");
        IF LEmballage.FINDFIRST() THEN LParam.GET('EMBALLAGE', LEmballage."Packaging Code");

        LGestionExp.MailAffretementExpeditionEnreg(Rec, Rec."Shipping Agent Code", Rec."Handling Unit Quantity", LParam."Long Description 1", Rec."True Weight", CalculerNbColis());
    end;

    procedure CalculerNbColis(): Integer
    var
        Lrec_ShipmentLine: Record "Sales Shipment Line";
        Lrec_Item: Record Item;
        Lint_NbColisTheoligne: Integer;
        Lint_NbColisTheorique: Integer;
    begin
        // FBO le 28-07-2017 => Ajout du nombre de colis dans mail transporteur
        Lrec_ShipmentLine.SETRANGE("Document No.", Rec."No.");
        Lrec_ShipmentLine.SETFILTER(Quantity, '<>0');
        IF Lrec_ShipmentLine.FINDSET() then
            REPEAT
                IF Lrec_Item.GET(Lrec_ShipmentLine."No.") THEN BEGIN
                    IF Lrec_Item."Sales multiple" = 0 THEN Lrec_Item."Sales multiple" := 1;
                    Lint_NbColisTheoligne := ROUND(Lrec_ShipmentLine.Quantity / Lrec_Item."Sales multiple", 1, '>');
                    Lint_NbColisTheorique += Lint_NbColisTheoligne;
                END;
            UNTIL Lrec_ShipmentLine.NEXT() = 0;
        EXIT(Lint_NbColisTheorique);
    end;
}

