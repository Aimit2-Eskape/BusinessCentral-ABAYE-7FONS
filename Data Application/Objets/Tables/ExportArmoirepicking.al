table 50001 "Export Armoire picking"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Shipment Header";
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(3; "Rang Export"; Integer)
        {
        }
        field(4; "Qte Totale"; Decimal)
        {
        }
        field(20; "Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
        }
        field(21; "Ship-to Name"; Text[50])
        {
            Caption = 'Ship-to Name';
        }
        field(22; "Ship-to Name 2"; Text[50])
        {
            Caption = 'Ship-to Name 2';
        }
        field(23; "Ship-to Address"; Text[50])
        {
            Caption = 'Ship-to Address';
        }
        field(24; "Ship-to Address 2"; Text[50])
        {
            Caption = 'Ship-to Address 2';
        }
        field(25; "Ship-to City"; Text[30])
        {
            Caption = 'Ship-to City';
            TableRelation = "Post Code".City;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(26; "Ship-to Contact"; Text[50])
        {
            Caption = 'Ship-to Contact';
        }
        field(27; "Ship-to Post Code"; Code[20])
        {
            Caption = 'Ship-to Post Code';
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(28; "Ship-to County"; Text[30])
        {
            Caption = 'Ship-to County';
        }
        field(29; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(30; "Ship-to Email"; Text[50])
        {
            Caption = 'Email Destinataire';
            Description = 'ESKVN1.0 => Gestion du transport';
        }
        field(40; "External Document No."; Code[35])
        {
            Caption = 'External Document No.';
        }
        field(84; "Sell-to Contact"; Text[50])
        {
            Caption = 'Sell-to Contact';
        }
        field(100; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(101; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(102; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(110; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(130; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 5;
        }
        field(131; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 5;
        }
        field(140; "Units per Parcel"; Decimal)
        {
            Caption = 'Units per Parcel';
            DecimalPlaces = 0 : 5;
        }
    }

    keys
    {
        key(Key1; "Rang Export", "Document No.", "No.")
        {
            Clustered = true;
        }
        key(Key2; "Rang Export", Quantity, "Document No.", "No.")
        {
        }
    }
}

