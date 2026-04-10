tableextension 50142 "Warehouse Setup" extends "Warehouse Setup" //5769
{
    fields
    {
        field(50000; "Dossier Armoire Picking"; Text[250])
        {
            Caption = 'Dossier Armoire Picking';
        }
        field(50001; "Lot Armoire Picking Nos."; Code[10])
        {
            TableRelation = "No. Series";
            Caption = 'Lot Armoire Picking Nos.';
        }
    }
}

