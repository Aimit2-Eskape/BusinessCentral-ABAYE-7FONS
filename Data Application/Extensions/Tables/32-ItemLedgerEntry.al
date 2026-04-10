tableextension 50091 "Item Ledger Entry" extends "Item Ledger Entry" //32
{
    fields
    {
        field(50027; "N° Série Spécial"; Text[50])
        {
            Description = 'AD Le 18-12-2014 => SAVEBAG';
            Editable = false;
            Caption = 'N° Série Spécial';
        }
        field(50028; "Specifique Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
            Description = 'AD Le 19-05-2016 => 7FON -> Car le standard écrase la date réelle';
        }
        field(50620; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'ESKVN1.0';
            TableRelation = Customer;
        }
        field(60070; "Recept. Closed"; Boolean)
        {
            CalcFormula = lookup("Purch. Rcpt. Line".Closed where("Document No." = field("Document No.")));
            Caption = 'Closed';
            Description = 'AD Le 30-03-2015';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

