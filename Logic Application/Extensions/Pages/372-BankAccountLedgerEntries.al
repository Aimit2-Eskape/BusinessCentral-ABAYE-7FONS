pageextension 50031 "Bank Account Ledger Entries" extends "Bank Account Ledger Entries" //372
{
    layout
    {
        addafter("Entry No.")
        {
            field("Closed at Date"; Rec."Closed at Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Closed at Date field.';
            }
            field("Statement Status"; Rec."Statement Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the statement status of the bank account ledger entry.';
            }
            field("Statement No."; Rec."Statement No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the bank account statement that the ledger entry has been applied to, if the Statement Status is Bank Account Ledger Applied.';
            }
            field("Statement Line No."; Rec."Statement Line No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the statement line that has been applied to by this ledger entry line.';
            }
            field("Date de relevé"; Rec."Date de relevé")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Date de relevé field.';
            }
        }
    }
}

