pageextension 50085 "Released Production Order" extends "Released Production Order" //99000831
{
    layout
    {
        moveafter("No."; "Source Type", "Source No.", "Variant Code")
        modify("Source Type")
        {
            QuickEntry = false;
        }
        modify("Variant Code")
        {
            Visible = true;
        }
        addafter("Description 2")
        {
            field("OF Client"; Rec."OF Client")
            {
                ApplicationArea = All;

            }
            field("Commande Client"; Rec."Commande Client")
            {
                ApplicationArea = All;

            }
            field("Type OF"; Rec."Type OF")
            {
                ApplicationArea = All;

            }
            field("Annulée"; Rec."Annulée")
            {
                ApplicationArea = All;

            }
        }
        modify("Search Description")
        {
            Importance = Additional;
        }
        addafter(Quantity)
        {
            field("Délai de production (SSAA)"; Rec."Délai de production (SSAA)")
            {
                ApplicationArea = All;

            }
        }
        modify("Due Date")
        {
            Visible = true;
        }
        addafter("Due Date")
        {
            field(Bloquant; Rec.Bloquant)
            {
                ApplicationArea = All;

            }
            field(Programme; Rec.Programme)
            {
                ApplicationArea = All;

            }
            field("Date Livraison"; Rec."Date Livraison")
            {
                ApplicationArea = All;

            }
        }
        modify("Assigned User ID")
        {
            Importance = Additional;
        }
        modify(Blocked)
        {
            Importance = Additional;
        }
        modify("Last Date Modified")
        {
            Importance = Additional;
        }
        addafter("Last Date Modified")
        {
            field("Quantité Coupe"; Rec."Quantité Coupe")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("Quantité Piqure"; Rec."Quantité Piqure")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("Quantité Finition"; Rec."Quantité Finition")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("Quantité produite"; Rec."Quantité produite")
            {
                Visible = false;
                ApplicationArea = All;
            }
            field("Recipe version"; Rec."Recipe version")
            {
                ApplicationArea = All;

            }
        }

    }

    actions
    {
        addafter(RefreshProductionOrder)
        {
            action("Annuler MES")
            {
                Caption = 'Annuler MES';
                Image = ReopenCancelled;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.AnnulerMES;
                end;
            }
        }
        addafter("Mat. &Requisition")
        {
            action("Fiche Mélange")
            {
                Caption = 'Fiche Mélange';
                Image = Print;
                ApplicationArea = All;
                trigger OnAction()
                var
                    LrecProductionOrder: Record 5405;
                begin
                    LrecProductionOrder.SETRANGE(LrecProductionOrder.Status, Rec.Status);
                    LrecProductionOrder.SETRANGE(LrecProductionOrder."No.", Rec."No.");
                    REPORT.RUNMODAL(50029, TRUE, FALSE, LrecProductionOrder);
                end;
            }
        }
        addafter(RefreshProductionOrder_Promoted)
        {
            actionref("Annuler MES_Promoted"; "Annuler MES")
            {

            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    VAR
        LProdLine: Record 5406;
    BEGIN
        // AD Le 22-01-2015
        IF (Rec."Source Type" = Rec."Source Type"::Item) AND (Rec."Source No." <> '') THEN BEGIN
            LProdLine.SETRANGE(Status, Rec.Status);
            LProdLine.SETRANGE("Prod. Order No.", Rec."No.");
            IF NOT LProdLine.FINDFIRST() THEN BEGIN
                ERROR('Il faut saisir une ligne minimum !');
                EXIT(FALSE);
            END;
        END;
    end;
}