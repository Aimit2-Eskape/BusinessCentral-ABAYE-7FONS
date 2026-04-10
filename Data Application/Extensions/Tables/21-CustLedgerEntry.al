tableextension 50039 "Cust. Ledger Entry" extends "Cust. Ledger Entry" //21
{
    fields
    {
        field(50000; "N° commande"; Code[20])
        {
            Caption = 'N° commande';
        }
        field(50001; "Montant commissions"; Decimal)
        {
            Caption = 'Montant commissions';
        }
        field(50002; "Montant Port"; Decimal)
        {
            Caption = 'Montant Port';
        }
        field(50003; "Montant Emballage"; Decimal)
        {
            Caption = 'Montant Emballage';
        }
        field(50004; "Montant Port (dev soc)"; Decimal)
        {
            Caption = 'Montant Port (dev soc)';
        }
        field(50005; "Montant Emballage (dev soc)"; Decimal)
        {
            Caption = 'Montant Emballage (dev soc)';
        }
        field(50006; "Référence Effet"; Code[10])
        {
            Caption = 'Référence Effet';
        }
        field(60010; "Statement No."; Code[10])
        {
            Caption = 'N° relevé';
            Description = 'ESKVN1.0';
        }
        field(60011; "Statement Date"; Date)
        {
            Caption = 'Date de relevé';
            Description = 'ESKVN1.0';
        }
        field(50620; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'ESKVN1.0';
            TableRelation = Customer;
        }
        field(60200; "Stat Cust 1"; Code[10])
        {
            CaptionClass = '9,1,1';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLSTAT1'));
            Caption = 'Stat Cust 1';
        }
        field(60201; "Stat Cust 2"; Code[10])
        {
            CaptionClass = '9,1,2';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLSTAT2'));
            Caption = 'Stat Cust 2';
        }
        field(60202; "Stat Cust 3"; Code[10])
        {
            CaptionClass = '9,1,3';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLSTAT3'));
            Caption = 'Stat Cust 3';
        }
        field(60203; "Stat Cust 4"; Code[10])
        {
            CaptionClass = '9,1,4';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLSTAT4'));
            Caption = 'Stat Cust 4';
        }
        field(60204; "Stat Cust 5"; Code[10])
        {
            CaptionClass = '9,1,5';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLSTAT5'));
            Caption = 'Stat Cust 5';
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
        /*
        key(Key1; "Customer No.", "Seqence Nav260")
        {
        }
        key(Key2; "Customer No.", "Seqence Final Nav260")
        {
        }
        key(Key3; "Customer No.", "Code recup Let")
        {
        }
        */
        key(Key38; "Sell-to Customer No.", "Document Type","Posting Date")
        {
        }
    }
}