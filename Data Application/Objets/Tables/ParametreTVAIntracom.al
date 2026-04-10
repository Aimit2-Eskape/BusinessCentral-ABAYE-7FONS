table 50002 ParametreTVAIntracom
{

    fields
    {
        field(1; CodePays; Code[10])
        {
            Caption = 'Code Pays';
            TableRelation = "Country/Region".Code;
        }
        field(2; TauxTVA; Decimal)
        {
            Caption = 'Taux de TVA';
        }
        field(3; CompteComptable; Code[20])
        {
            Caption = 'Compte comptable';
            TableRelation = "G/L Account"."No.";
            ;
        }
    }

    keys
    {
        key(Key1; CodePays, TauxTVA)
        {
            Clustered = true;
        }
        key(Key2; CompteComptable)
        {
        }
    }
}

