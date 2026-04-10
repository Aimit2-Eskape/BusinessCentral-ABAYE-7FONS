page 50074 WsCustLedgerEntry
{
    PageType = List;
    SourceTable = "Cust. Ledger Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Customer No."; Rec."Customer No.")
                {
                     ApplicationArea =all;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                     ApplicationArea =all;
                }
                field("Document Type"; Rec."Document Type")
                {
                     ApplicationArea =all;
                }
                field("Document No."; Rec."Document No.")
                {
                     ApplicationArea =all;
                }
                field(Description; Rec.Description)
                {
                     ApplicationArea =all;
                }
                field(Amount; Rec.Amount)
                {
                     ApplicationArea =all;
                }
                field("Remaining Amount"; Rec."Remaining Amount")
                {
                     ApplicationArea =all;
                }
                field("Due Date"; Rec."Due Date")
                {
                     ApplicationArea =all;
                }
            }
        }
    }

    actions
    {
    }
}

