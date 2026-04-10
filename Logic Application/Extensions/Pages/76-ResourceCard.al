pageextension 50140 "Resource Card" extends "Resource Card" //76
{
    layout
    {
        addafter("Time Sheet Approver User ID")
        {
            field("Internal Line Type"; Rec."Internal Line Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Type ligne interne field.';
            }
        }
    }
}

