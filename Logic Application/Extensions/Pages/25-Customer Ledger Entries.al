pageextension 50068 "Customer Ledger Entries" extends "Customer Ledger Entries" //25
{
    layout
    {
        moveafter("Document No."; "External Document No.")
        moveafter("Pmt. Discount Date"; "Debit Amount (LCY)", "Credit Amount (LCY)")
        addafter("Direct Debit Mandate ID")
        {
            field("Code recup Let"; Rec."Code recup Let")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Code recup Let field.';
            }
        }
    }
}