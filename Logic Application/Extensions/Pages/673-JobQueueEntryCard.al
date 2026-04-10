pageextension 50047 "Job Queue Entry Card" extends "Job Queue Entry Card" //673
{
    layout
    {
        addafter(Status)
        {
            field("Send Error Email"; Rec."Send Error Email")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Send Error Email field.';
            }
            field("Restart Enabled"; Rec."Restart Enabled")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Restart Enabled field.';
            }
            field("Restart Filter"; Rec."Restart Filter")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Restart Filter field.';
            }
        }
    }
}

