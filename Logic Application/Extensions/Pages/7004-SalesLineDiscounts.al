pageextension 50055 "Sales Line Discounts" extends "Sales Line Discounts ESK" //7004
{
    layout
    {
        addafter("Minimum Quantity")
        {

            field("Line Discount 1 % ESK"; Rec."Line Discount 1 % ESK")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the % remise ligne 1 field.', Comment = '%';
            }
            field("Line Discount 2 % ESK"; Rec."Line Discount 2 % ESK")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the % remise ligne 2 field.', Comment = '%';
            }
            field("Line Discount 3 % ESK"; Rec."Line Discount 3 % ESK")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the % remise ligne 3 field.', Comment = '%';
            }
        }
    }
}

