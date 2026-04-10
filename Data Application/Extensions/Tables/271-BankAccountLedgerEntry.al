tableextension 50063 "Bank Account Ledger Entry" extends "Bank Account Ledger Entry" //271
{
    fields
    {
        field(60000; "Date de relevé"; Date)
        {
            CalcFormula = Lookup("Bank Account Statement"."Statement Date" where("Bank Account No." = field("Bank Account No."),
                                                                                  "Statement No." = field("Statement No.")));
            FieldClass = FlowField;
            Caption = 'Date de relevé';
        }
        field(60001; Select; Boolean)
        {
            Caption = 'Selection';
        }
    }
}

