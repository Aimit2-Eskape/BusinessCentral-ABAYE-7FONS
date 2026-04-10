tableextension 50145 "Shipping Agent Services" extends "Shipping Agent Services" //5790
{
    fields
    {
        field(50004; "N° Téléphone Obligatoire"; Boolean)
        {
            Description = 'AD Le 13-06-2016 => 7FONS ->';
            Caption = 'N° Téléphone Obligatoire';
        }
        field(50005; "N° Portable Obligatoire"; Boolean)
        {
            Description = 'AD Le 22-12-2015 => 7FONS -> Pour les SMS';
            Caption = 'N° Portable Obligatoire';
        }
        field(50010; "Code PRESTASHOP"; Code[20])
        {
            Caption = 'Code PRESTASHOP';
        }
    }
}

