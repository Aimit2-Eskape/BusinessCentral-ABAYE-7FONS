pageextension 50058 "Item Tracking Entries" extends "Item Tracking Entries" //6501
{
    layout
    {
        addafter("Variant Code")
        {
            field("Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = all;
            }
        }
    }
}

