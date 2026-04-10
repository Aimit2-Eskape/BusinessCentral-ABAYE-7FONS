pageextension 50060 "Campaign List Abaye" extends "Campaign List" //5087
{
    layout
    {
        addafter(Description)
        {
            field("Groupement campagne"; Rec."Groupement campagne")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Groupement campagne field.';
            }
        }
    }
}

