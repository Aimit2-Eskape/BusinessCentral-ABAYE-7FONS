pageextension 50073 "Reminder List" extends "Reminder List" //436
{
    layout
    {
        addafter("Remaining Amount")
        {
            field("Reminder Terms Code"; Rec."Reminder Terms Code")
            {
                ApplicationArea = all;
            }
            field("Reminder Level"; Rec."Reminder Level")
            {
                ApplicationArea = all;
            }
        }
        addafter("Assigned User ID")
        {
            field("N° de dernière facture"; Rec."N° de dernière facture")
            {
                ApplicationArea = all;
            }
            field("date de dernière facture"; Rec."date de dernière facture")
            {
                ApplicationArea = all;
            }
            field("Montant de dernière facture"; Rec."Montant de dernière facture")
            {
                ApplicationArea = all;
            }
        }
        addbefore(Control1900383207)
        {
            part("Customer Statistics FactBox"; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = FIELD("Customer No."),
                            "Date Filter" = FIELD("Posting Date");
                Visible = TRUE;
                ApplicationArea = all;
            }

        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}