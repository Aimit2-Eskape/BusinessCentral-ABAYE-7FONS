tableextension 50052 "Vendor Ledger Entry" extends "Vendor Ledger Entry" //25
{
    fields
    {
        field(60020; "Vendor MArked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }
        field(60400; "Stat Vend 1"; Code[10])
        {
            CaptionClass = '9,3,1';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FOUSTAT1'));
            Caption = 'Stat Vend 1';
        }
        field(60401; "Stat Vend 2"; Code[10])
        {
            CaptionClass = '9,3,2';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FOUSTAT2'));
            Caption = 'Stat Vend 2';
        }
        field(60402; "Stat Vend 3"; Code[10])
        {
            CaptionClass = '9,3,3';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FOUSTAT3'));
            Caption = 'Stat Vend 3';
        }
        field(60403; "Stat Vend 4"; Code[10])
        {
            CaptionClass = '9,3,4';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FOUSTAT4'));
            Caption = 'Stat Vend 4';
        }
        field(60404; "Stat Vend 5"; Code[10])
        {
            CaptionClass = '9,3,5';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FOUSTAT5'));
            Caption = 'Stat Vend 5';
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
    keys
    {
        /*TODO
        key(Key1; "Vendor No.", "Seqence Nav260")
        {
        }
        key(Key2; "Vendor No.", "Seqence Final Nav260")
        {
        }
        */
    }
}

