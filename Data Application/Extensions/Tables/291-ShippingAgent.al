tableextension 50072 "Shipping Agent" extends "Shipping Agent" //291
{
    fields
    {
        field(50000; "Taxe Gasoil"; Decimal)
        {
            Description = 'AD Le 17-12-2014 => Taxe GAsoil sur le port';
            Caption = 'Taxe Gasoil';
        }
        field(50002; "Export Armoire Picking"; Boolean)
        {
            Description = 'AD Le 19-06-2015 => 7FONS -> Savoir si on export ses Bls vers l''armoire de picking';
            Caption = 'Export Armoire Picking';
        }
        field(50003; "Tri Armoire Picking"; Integer)
        {
            Description = 'AD Le 11-07-2016';
            Caption = 'Tri Armoire Picking';
        }
        field(50010; "Primary Email"; Text[250])
        {
            Caption = 'Email principal';
            Description = 'ANI Le 21-10-2016 FE20161003 => mail enlèvement';
        }
        field(50011; "Secondary Email"; Text[250])
        {
            Caption = 'Email secondaire';
            Description = 'ANI Le 21-10-2016 FE20161003 => mail enlèvement';
        }
        field(50012; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(50015; "Prestation Par Defaut"; Code[10])
        {
            Description = 'AD Le 04-11-2016 => FE20161003';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field(Code));
            Caption = 'Prestation Par Defaut';
        }


    }
}

