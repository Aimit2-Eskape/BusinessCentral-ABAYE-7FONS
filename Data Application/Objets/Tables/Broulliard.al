table 50043 Broulliard
{

    fields
    {
        field(1; Date; Date)
        {
        }
        field(2; journal; Code[10])
        {
        }
        field(3; Compte; Code[10])
        {
        }
        field(4; "montant débit"; Decimal)
        {
        }
        field(5; "montant crédit"; Decimal)
        {
        }
        field(6; "Nombre de piece"; Decimal)
        {
            DecimalPlaces = 0 : 0;
        }
    }

    keys
    {
        key(Key1; Date, journal, Compte)
        {
            Clustered = true;
        }
    }


}

