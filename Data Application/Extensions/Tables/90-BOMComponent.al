tableextension 50184 "BOM Component" extends "BOM Component" //90
{
    fields
    {
        field(50000; "Parent Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Description = 'AD Le 29-01-2015 => Pour gérer avec des variantes';
            TableRelation = "Item Variant".Code where("Item No." = field("Parent Item No."));
        }
    }
}

