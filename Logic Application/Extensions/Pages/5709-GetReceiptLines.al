pageextension 50100 "Get Receipt Lines" extends "Get Receipt Lines" //5709
{
    layout
    {
        addafter("Document No.")
        {
            field("Whse. Receipt No."; Rec."Whse. Receipt No.")
            {
                ApplicationArea = All;
            }
            field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
            {
                ApplicationArea = All;
            }
        }
    }
}

