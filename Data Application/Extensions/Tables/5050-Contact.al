tableextension 50112 Contact extends Contact //5050
{
    fields
    {
        field(65000; Latitude; Decimal)
        {
            DecimalPlaces = 2 : 10;
            Description = 'Naviway - GeoLocalisation => Ajout de la latitude';
            Caption = 'Latitude';
        }
        field(65001; Longitude; Decimal)
        {
            DecimalPlaces = 2 : 10;
            Description = 'Naviway - GeoLocalisation => Ajout de la longitude';
            Caption = 'Longitude';
        }
        field(65002; "Relation Code Iph"; Code[10])
        {
            CalcFormula = lookup("Contact Business Relation"."Business Relation Code" where("Contact No." = field("No.")));
            Description = 'Naviway - Filtrage => Ajout de la business relation';
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Relation Code Iph';
        }
        field(65003; "Result Code"; Text[30])
        {
            Description = 'Naviway - GeoLocalisation => Ajout du résultat de la requete Google';
            Editable = false;
            Caption = 'Result Code';
        }
        field(65004; "Change Coordinate"; Boolean)
        {
            Caption = 'Reclaculer les coordonnées';
            Description = 'Naviway - GeoLocalisation => Ajout du résultat de la requete Google';
        }
    }
}

