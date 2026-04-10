tableextension 50022 "Salesperson/Purchaser" extends "Salesperson/Purchaser" //13
{
    fields
    {
        field(50000; Adresse; Text[30])
        {
            Caption = 'Adresse';
        }
        field(50001; "Adresse (2ième ligne)"; Text[30])
        {
            Caption = 'Adresse (2ième ligne)';
        }
        field(50002; "Code postal"; Code[10])
        {
            Caption = 'Code postal';
        }
        field(50003; Ville; Text[30])
        {
            Caption = 'Ville';
        }
        field(50004; "Impression différée"; Boolean)
        {
            Caption = 'Impression différée';
        }
        field(65001; "Windows Login"; Text[132])
        {
            Description = 'Naviway : Gestion des droits';
            Caption = 'Windows Login';
        }
    }
}

