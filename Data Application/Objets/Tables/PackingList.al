table 50633 "Packing List EDI"
{

    fields
    {
        field(1; "No. Packing List"; Code[20])
        {
            Caption = 'N° Packing List';
        }
        field(2; "N° Ligne"; Integer)
        {
        }
        field(6; "N° expedition magasin"; Code[20])
        {
        }
        field(7; "N° Ligne B.P."; Integer)
        {
        }
        field(9; "N° expedition enregistré"; Code[20])
        {
        }
        field(15; "N° BL"; Code[20])
        {
        }
        field(16; "N° Ligne BL"; Integer)
        {
        }
        field(30; "N° article"; Code[20])
        {
        }
        field(31; "Désignation"; Text[50])
        {
        }
        field(32; "Désignation 2"; Text[50])
        {
        }
        field(42; "Unit Weight"; Decimal)
        {
            Caption = 'Weight';
            DecimalPlaces = 0 : 5;
        }
        field(43; "Line Weight"; Decimal)
        {
            Caption = 'Poids Ligne';
            Editable = false;
        }
        field(50; "Quantité à expédié"; Decimal)
        {
        }
        field(60; "Quantité Dans le colis"; Decimal)
        {
        }
        field(70; "Numero de Colis"; Code[13])
        {
        }
        field(100; "N° de lot"; Code[20])
        {
        }
        field(101; "Date DLC"; Date)
        {
        }
    }

    keys
    {
        key(Key1; "No. Packing List", "N° Ligne")
        {
            Clustered = true;
        }
        key(Key2; "N° expedition magasin", "N° Ligne B.P.")
        {
        }
        key(Key3; "No. Packing List", "N° article")
        {
        }
        key(Key4; "No. Packing List", "Numero de Colis", "N° article")
        {
        }
    }

}

