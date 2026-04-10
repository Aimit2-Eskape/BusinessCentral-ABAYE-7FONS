pageextension 50142 "Config. Template Subform" extends "Config. Template Subform" //8619
{
    layout
    {
        addafter(Type)
        {
            field("Field ID"; Rec."Field ID")
            {
                ApplicationArea = All;
            }
        }
    }
}

