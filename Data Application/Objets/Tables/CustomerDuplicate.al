table 50007 "Customer Duplicate"
{
    Caption = 'Contact Duplicate';
    DataCaptionFields = "Customer No.";

    fields
    {
        field(1; "Customer No."; Code[20])
        {
            Caption = 'Contact No.';
            Editable = false;
            NotBlank = true;
            TableRelation = Customer;
        }
        field(2; "Duplicate Customer No."; Code[20])
        {
            Caption = 'Duplicate Contact No.';
            Editable = false;
            NotBlank = true;
            TableRelation = Customer;
        }
        field(3; "Separate Customer"; Boolean)
        {
            Caption = 'Separate Contacts';
        }
        field(4; "No. of Matching Strings"; Integer)
        {
            Caption = 'No. of Matching Strings';
            Editable = false;
        }
        field(5; "Customer Name"; Text[50])
        {
            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Customer No.")));
            Caption = 'Contact Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Duplicate Customer Name"; Text[50])
        {
            CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Duplicate Customer No.")));
            Caption = 'Duplicate Contact Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Client Vérifié"; Boolean)
        {
        }
        field(11; "Doublon Vérifié"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Customer No.", "Duplicate Customer No.")
        {
            Clustered = true;
        }
        key(Key2; "Duplicate Customer No.", "Customer No.")
        {
        }
    }

}

