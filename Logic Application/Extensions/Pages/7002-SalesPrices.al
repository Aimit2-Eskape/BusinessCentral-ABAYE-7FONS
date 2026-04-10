pageextension 50126 "Sales Prices" extends "Sales Prices ESK" //7002
{
    layout
    {
        addafter("Item No.")
        {
            field("Item Description"; Rec."Item Description")
            {
                ApplicationArea = all;
            }
        }
    }
}

