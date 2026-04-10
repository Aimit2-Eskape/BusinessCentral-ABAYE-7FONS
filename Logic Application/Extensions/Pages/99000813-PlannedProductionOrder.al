pageextension 50171 "Planned Production Order" extends "Planned Production Order" //99000813
{
    layout
    {
        modify("Variant Code")
        {
            Visible = true;
        }

        moveafter("Source No."; "Variant Code", Description, "Description 2")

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
        }
        addafter(Quantity)
        {
            field("Délai de production (SSAA)"; Rec."Délai de production (SSAA)")
            {
                ApplicationArea = All;
            }
        }
        addafter("Due Date")
        {
            field(Programme; Rec.Programme)
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
            field("Recipe version"; Rec."Recipe version")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("Subcontractor - Dispatch List")
        {
            action("Mat. &Requisition")
            {
                Caption = 'Mat. &Requisition';
                Ellipsis = true;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                BEGIN
                    ManuPrintReport.PrintProductionOrder(Rec, 1);
                END;
            }
        }
    }

    var
        ManuPrintReport: Codeunit 99000817;
}

