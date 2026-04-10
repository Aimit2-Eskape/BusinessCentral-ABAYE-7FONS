tableextension 50160 "Sales Price" extends "Sales Price ESK" //7002
{
    fields
    {
        field(50000; "Item Description"; Text[50])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Désignation Article';
            Description = 'AD Le 22-12-2015 => 7FONS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

