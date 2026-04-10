tableextension 50194 "Production BOM Line" extends "Production BOM Line" //99000772
{
    fields
    {
        field(50001; "Position ligne"; Integer)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            Caption = 'Position ligne';
        }
        field(50002; "Niveau nomenclature"; Option)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            OptionMembers = Coupe,Piqure,Finition;
            Caption = 'Niveau nomenclature';
        }
        field(50003; "Code edition"; Option)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            OptionMembers = "0-Sans édition","1-Edition du nbre","2-Edition qté + dim","3-Edition dimension","4-Edition sans qté sans dim";
            Caption = 'Code edition';
        }
        field(50004; "Emporte piece"; Text[30])
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            Caption = 'Emporte piece';
        }
        field(50005; "Nombre CC"; Integer)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            Caption = 'Nombre CC';
        }
        field(50006; "Nombre SM"; Integer)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            Caption = 'Nombre SM';
        }
        field(50007; Nombre; Integer)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            Caption = 'Nombre';
        }
        field(50008; Dimension; Decimal)
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            Caption = 'Dimension';
        }
        field(50009; "Code sous rubrique"; Code[3])
        {
            Description = 'AD Le 03-11-2014 => SAVEBAG';
            TableRelation = "VN Generals Parameters".Code where(Type = const('PROD_SRUB'));
            Caption = 'Code sous rubrique';
        }
        field(50010; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            Description = 'AD Le 03-11-2014 => SAVEBAG';
        }
    }
}

