tableextension 50070 "Customer Bank Account" extends "Customer Bank Account" //287
{
    fields
    {
        field(50000; "LCR NA"; Boolean)
        {
            Caption = 'LCR NO';
            Description = 'ANI Le 18-12-2014 => SAVEBAG  // AD Ne sert a rien Le 08-01-2015 ???';
        }
        field(98000; "Recup. Données"; Boolean)
        {
            Description = 'AD Le 29-04-2015 => Pour marquer les données récupérées';
            Caption = 'Recup. Données';
        }
    }
}

