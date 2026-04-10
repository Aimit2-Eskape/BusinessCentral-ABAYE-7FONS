tableextension 50131 "Item Reference" extends "Item Reference" //5777
{
    fields
    {
        field(50000; "Item Description"; Text[50])
        {
            CalcFormula = Lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Désignation Article';
            Description = 'AD Le 23-10-2015 => 7FONS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

