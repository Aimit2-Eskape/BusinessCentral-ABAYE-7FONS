tableextension 50124 "Prod. Order Line" extends "Prod. Order Line" //5406
{
    fields
    {
        field(50100; "Coupe Finie"; Boolean)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = false;
            Caption = 'Coupe Finie';
        }
        field(50101; "Piqure Finie"; Boolean)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = false;
            Caption = 'Piqure Finie';
        }
        field(50102; "Finition Finie"; Boolean)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = false;
            Caption = 'Finition Finie';
        }
        field(50103; "OF LGHP retour finition"; Boolean)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Caption = 'OF LGHP retour finition';
        }
        field(50110; "Quantité Coupe"; Decimal)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = true;
            Caption = 'Quantité Coupe';
        }
        field(50111; "Quantité Piqure"; Decimal)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = true;
            Caption = 'Quantité Piqure';
        }
        field(50112; "Quantité Finition"; Decimal)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = true;
            Caption = 'Quantité Finition';
        }
        field(50113; "Quantité produite"; Decimal)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Caption = 'Quantité produite';
        }
    }
}

