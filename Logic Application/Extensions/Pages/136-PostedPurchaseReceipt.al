pageextension 50025 "Posted Purchase Receipt" extends "Posted Purchase Receipt" //136
{
    layout
    {
        addafter("Responsibility Center")
        {
            field(Closed; Rec.Closed)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Closed field.';
            }
        }
    }
    actions
    {
        addafter("&Navigate")
        {
            action("Clôturer")
            {
                ApplicationArea = All;
                Caption = 'Closed';
                Image = Close;
                ToolTip = 'Executes the Closed action.';

                trigger OnAction()
                var
                    CodeunitFunction: codeunit "Codeunit Functions";
                begin
                    CodeunitFunction.SetClosed(Rec, true);
                end;
            }
        }
    }
}

