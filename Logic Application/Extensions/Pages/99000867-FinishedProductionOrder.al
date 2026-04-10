pageextension 50059 "Finished Production Order" extends "Finished Production Order" //99000867
{
    layout
    {
        addafter("Last Date Modified")
        {
            field("Recipe version"; Rec."Recipe version")
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        addafter("<Action2>")
        {
            action("Fiche Mélange")
            {
                Caption = 'Fiche Mélange';
                Image = Print;
                ApplicationArea = All;
                trigger OnAction()
                VAR
                    LrecProductionOrder: Record 5405;
                BEGIN
                    LrecProductionOrder.SETRANGE(LrecProductionOrder.Status, Rec.Status);
                    LrecProductionOrder.SETRANGE(LrecProductionOrder."No.", Rec."No.");
                    REPORT.RUNMODAL(50029, TRUE, FALSE, LrecProductionOrder);
                end;
            }
        }
    }
}

