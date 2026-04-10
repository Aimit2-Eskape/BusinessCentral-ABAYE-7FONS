pageextension 50166 "Manufacturing Setup" extends "Manufacturing Setup" //99000768
{
    layout
    {
        addafter("Cost Incl. Setup")
        {
            field(Editor; Rec.Editor)
            {
                ApplicationArea = All;
            }
            field(Approvator; Rec.Approvator)
            {
                ApplicationArea = All;
            }
        }
        addlast(Planning)
        {
            group(SAVEBAG)
            {
                field("Délai Production -> échéance"; Rec."Délai Production -> échéance")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

