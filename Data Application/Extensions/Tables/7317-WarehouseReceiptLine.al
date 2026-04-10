tableextension 50164 "Warehouse Receipt Line" extends "Warehouse Receipt Line" //7317
{
    // FBR Le 10-09-2013 => Réceptionné plus que la commande initiale.
    fields
    {
        field(60000; "Close Line"; Boolean)
        {
            Caption = 'Close Line';
            Description = 'AD Le 28-08-2009 => Possibilité de solder la ligne d''origine';
        }
    }
}

