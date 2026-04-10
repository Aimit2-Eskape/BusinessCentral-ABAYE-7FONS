pageextension 50040 "No. Series" extends "No. Series" //456
{
    layout
    {
        addafter("Date Order")
        {
            field("Attaché a la société"; Rec."Attaché a la société")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Attaché a la société field.';
            }
        }
    }
}

