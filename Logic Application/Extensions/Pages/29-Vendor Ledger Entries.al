pageextension 50010 "Vendor Ledger Entries" extends "Vendor Ledger Entries" //29
{
    layout
    {
        addafter("Document No.")
        {
            field("Code recup Let"; Rec."Code recup Let")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Code recup Let field.';
            }
        }
    }
}