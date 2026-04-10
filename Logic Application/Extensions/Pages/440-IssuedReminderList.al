pageextension 50071 "Issued Reminder List" extends "Issued Reminder List" //440
{
    layout
    {
        addafter("Currency Code")
        {
            field("Document Date"; Rec."Document Date")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("Reminder Terms Code"; Rec."Reminder Terms Code")
            {
                ApplicationArea = All;
            }
            field("Reminder Level"; Rec."Reminder Level")
            {
                ApplicationArea = All;
            }
        }
    }
}

