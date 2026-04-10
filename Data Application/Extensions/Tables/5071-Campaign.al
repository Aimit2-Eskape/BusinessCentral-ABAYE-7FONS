tableextension 50113 Campaign extends Campaign //5071
{
    fields
    {
        field(50000; "Cout Global"; Decimal)
        {
            Description = 'AD Le 22-12-2015 => 7FONS -> Saisie manuelle';
            Caption = 'Cout Global';
        }
        field(50001; "Groupement campagne"; Code[10])
        {
            Description = 'GB Le 31-03-2016 => Gestion regroupement campagne';
            TableRelation = "VN Generals Parameters".Code where(Type = const('CAMPAGNE'));
            Caption = 'Groupement campagne';
        }
    }
}

