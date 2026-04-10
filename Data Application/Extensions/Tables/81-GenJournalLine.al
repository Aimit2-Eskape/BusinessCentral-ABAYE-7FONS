tableextension 50180 "Gen. Journal Line" extends "Gen. Journal Line" //81
{
    fields
    {
        field(60020; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'ESKVN1.0';
            TableRelation = Customer;
        }
        field(50620; "Vendor MArked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }
        field(90000; "Code recup Let"; Text[10])
        {
            Description = 'Pour migration';
            Caption = 'Code recup Let';
        }
        field(90001; "Seqence Nav260"; Integer)
        {
            Caption = 'Seqence Nav260';
        }
        field(90002; "Seqence Final Nav260"; Integer)
        {
            Caption = 'Seqence Final Nav260';
        }
    }
}