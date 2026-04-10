tableextension 50121 "Item Variant" extends "Item Variant" //5401
{
    DrillDownPageId = "Item Variants";
    fields
    {
        field(50000; "Obsolète"; Boolean)
        {
            Description = 'ANI Le 07-11-2014 => SAVEBAG';
            Caption = 'Obsolète';
        }
        field(50012; "Année Lancement"; Integer)
        {
            Description = 'AD Le 21-10-2014 => SAVEBAG';
            Caption = 'Année Lancement';
        }
        field(50015; Picture; Blob)
        {
            Caption = 'Picture';
            Description = 'AD Le 30-12-2014 => SAVEBAG';
            Subtype = Bitmap;
        }
        field(60003; Gencod; Code[13])
        {
            Caption = 'Gencode';
            Description = 'ESKVN1.0';
        }
        field(60030; "Last Purch. Date"; Date)
        {
            CalcFormula = max("Purch. Rcpt. Line"."Posting Date" where("No." = field("Item No."),
                                                                        "Variant Code" = field(Code)));
            Caption = 'Last Purch. Date';
            Description = 'ESKVN1.0';
            Editable = false;
            FieldClass = FlowField;
        }
        field(98999; "Dernier Achat 2,60"; Date)
        {
            Description = 'AD Le 26-03-2015 => SAVABAG';
            Caption = 'Dernier Achat 2,60';
        }
        field(99000; "Ancien Code NAV2.60"; Code[20])
        {
            Description = 'AD Le 21-10-2014 => SAVEBAG';
            Editable = true;
            Caption = 'Ancien Code NAV2.60';
        }
        field(99001; "Dernier Cout NAV2.60"; Decimal)
        {
            Description = 'AD Le 07-01-2015 => SAVEBAG';
            Caption = 'Dernier Cout NAV2.60';
        }
    }
    fieldgroups
    {
        addlast(DropDown; "Description 2") { }
    }
}

