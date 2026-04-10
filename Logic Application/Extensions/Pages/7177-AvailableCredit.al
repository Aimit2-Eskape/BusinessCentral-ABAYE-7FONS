pageextension 50132 "Available Credit" extends "Available Credit" //7177
{
    layout
    {
        addafter("Balance (LCY)")
        {
            field("Payment in progress (LCY)"; Rec."Payment in progress (LCY)")
            {
                ApplicationArea = all;
            }
        }
    }
}

