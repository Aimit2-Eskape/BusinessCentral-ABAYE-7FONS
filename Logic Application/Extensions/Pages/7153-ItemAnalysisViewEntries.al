pageextension 50021 "Item Analysis View Entries" extends "Item Analysis View Entries"//7153
{
    layout
    {
        addafter("Item No.")
        {
            field("Source Type"; Rec."Source Type")
            {
                ApplicationArea = All;
            }
            field("Source No."; Rec."Source No.")
            {
                ApplicationArea = All;
            }
        }
        
    }

}