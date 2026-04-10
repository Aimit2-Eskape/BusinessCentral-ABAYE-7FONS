tableextension 50168 "Warehouse Shipment Line" extends "Warehouse Shipment Line" //7321
{
    fields
    {
        field(50021; "Format Etiquette Expédition"; Code[10])
        {
            Description = 'AD Le 05-01-2014 => SAVEBAG';
            Editable = false;
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('ETQ_EXP'));
            Caption = 'Format Etiquette Expédition';
        }
        field(50027; "N° Série Spécial"; Text[50])
        {
            Description = 'AD Le 18-12-2014 => SAVEBAG';
            Editable = false;
            Caption = 'N° Série Spécial';
        }
    }
}

