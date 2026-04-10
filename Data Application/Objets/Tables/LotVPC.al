table 50003 "Lot VPC"
{
    fields
    {
        field(1; "No Lot"; Code[20])
        {
            Caption = 'N° Lot LAD';
        }
        field(2; "Type Lot"; Option)
        {
            OptionMembers = LAD,Web,Validation;
        }
        field(10; "Date lot"; Date)
        {
        }
        field(11; "Heure Lot"; Time)
        {
        }
        field(1035; " --- LAD ---"; Integer)
        {
            Description = 'DONNES LAD';
            Enabled = false;
        }
        field(1036; "Nb Document LAD"; Integer)
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(1037; "Nb Nouveau Client LAD"; Integer)
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(1038; "Nb Nouvelle Adresse LAD"; Integer)
        {
            Editable = false;
            FieldClass = Normal;
        }
        field(1046; "Nb Documents A valider LAD"; Integer)
        {
            CalcFormula = Count("Sales Header" WHERE("Lot Intégration LAD" = FIELD("No Lot")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(1047; "Nb Factures Validées LAD"; Integer)
        {
            CalcFormula = Count("Sales Invoice Header" WHERE("Lot Intégration LAD" = FIELD("No Lot")));
            FieldClass = FlowField;
        }
        field(1060; Archived; Boolean)
        {
            Caption = 'Archived';
            Description = 'ANI Le 23-03-2016 : FE20160316';
        }
    }

    keys
    {
        key(Key1; "No Lot", "Type Lot", "Date lot", "Heure Lot")
        {
            Clustered = true;
        }
        key(Key2; Archived)
        {
        }
    }
}

