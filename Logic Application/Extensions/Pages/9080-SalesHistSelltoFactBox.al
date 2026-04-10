pageextension 50146 "Sales Hist. Sell-to FactBox" extends "Sales Hist. Sell-to FactBox" //9080
{
    layout
    {
        addafter("No. of Pstd. Credit Memos")
        {
            field("No. of Reminders"; Rec."No. of Reminders")
            {
                Caption = 'Reminders';
                ApplicationArea = all;
            }
        }
    }
}

