pageextension 50001 "Countries/Regions" extends "Countries/Regions" //10
{
    layout
    {
        addafter("Intrastat Code")
        {
            field("Code pays GesCom"; Rec."Code pays GesCom")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Code pays GesCom field.';
            }
        }
    }
}