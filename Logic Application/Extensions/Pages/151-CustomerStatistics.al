pageextension 50027 "Customer Statistics" extends "Customer Statistics" //151
{
    layout
    {
        addafter("Balance (LCY)")
        {
            field("Payment in progress (LCY)"; Rec."Payment in progress (LCY)")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the customer''s payments in progress.';
            }
            field("Net amount (LCY)"; Rec."Balance (LCY)" - Rec."Payment in progress (LCY)")
            {
                Caption = 'Net amount (LCY)';
                Editable = false;
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Net amount (LCY) field.';
            }
        }
    }
}

