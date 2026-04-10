table 50010 "Shipement Packaging"
{

    fields
    {
        field(1; "Shipment no"; Code[20])
        {
            Caption = 'No bon Préparation';
        }
        field(2; "Packaging Code"; Code[20])
        {
            Caption = 'Code embalage';
            NotBlank = true;
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('EMBALLAGE'));
        }
        field(3; Qte; Decimal)
        {
        }
        field(4; Weight; Decimal)
        {
            Caption = 'Poids';
            Editable = false;
        }
        field(100; "Sales Shipment No."; Code[20])
        {
            Caption = 'N° Bon Livraison';
        }
    }

    keys
    {
        key(Key1; "Shipment no", "Packaging Code")
        {
            SumIndexFields = Qte;
            Clustered = true;
        }
    }

}

