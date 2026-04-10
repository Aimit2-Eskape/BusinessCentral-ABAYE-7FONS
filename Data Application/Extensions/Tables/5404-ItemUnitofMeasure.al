tableextension 50122 "Item Unit of Measure" extends "Item Unit of Measure" //5404
{
    fields
    {
        field(50000; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 5;
            Description = 'AD Le 29-04-2015';
            MinValue = 0;
        }
        field(60000; "Code ADV DBX"; Code[10])
        {
            Caption = 'Code ADV DBX';
        }
        field(98000; "Recup. Données"; Boolean)
        {
            Description = 'AD Le 29-04-2015 => Pour marquer les données récupérées';
            Caption = 'Recup. Données';
        }
    }
}

