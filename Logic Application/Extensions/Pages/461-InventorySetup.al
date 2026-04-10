pageextension 50078 "Inventory Setup" extends "Inventory Setup" //461
{
    layout
    {
        addafter(Numbering)
        {
            group("NAViNégoce")
            {
                Caption = 'NAViNégoce';
                field("Type Calcul Gencode"; Rec."Type Calcul Gencode")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type Calcul Gencode field.';
                }
                field(Radical; Rec.Radical)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Radical field.';
                }
                field("Gencode Nos."; Rec."Gencode Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Inventory Put-away Nos. field.';
                }
            }
        }
    }
}

