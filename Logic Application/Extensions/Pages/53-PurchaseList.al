pageextension 50022 "Purchase List" extends "Purchase List" //53
{
    layout
    {
        addafter("Buy-from Vendor Name")
        {
            field("Vendor Order No."; Rec."Vendor Order No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the vendor''s order number.';
            }
        }
    }
}

