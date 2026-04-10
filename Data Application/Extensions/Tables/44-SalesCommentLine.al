tableextension 50106 "Sales Comment Line" extends "Sales Comment Line" //44
{
    fields
    {
        field(50000; "Date début"; Date)
        {
            Description = 'FB le 01-07-15 gestion pied de page';
            Caption = 'Date début';
        }
        field(50001; "Date fin"; Date)
        {
            Description = 'FB le 01-07-15 gestion pied de page';
            Caption = 'Date fin';
        }
        field(50010; "V.P.C."; Boolean)
        {
            Description = 'AD Le 11-07-2016';
            Caption = 'V.P.C.';
        }
    }
    keys
    {
        key(FKey1; "Document Type", "No.", Date)
        {
        }
    }
}

