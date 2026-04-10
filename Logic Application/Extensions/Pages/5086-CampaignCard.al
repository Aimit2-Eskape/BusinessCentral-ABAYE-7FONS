pageextension 50048 "Campaign Card Abaye" extends "Campaign Card" //5086
{
    layout
    {
        addafter(Activated)
        {
            field("Cout Global"; Rec."Cout Global")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Cout Global field.';
            }
        }
        addafter("Global Dimension 2 Code")
        {
            field("Groupement campagne"; Rec."Groupement campagne")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Groupement campagne field.';
            }
        }
    }
}

