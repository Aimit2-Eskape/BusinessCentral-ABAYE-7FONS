pageextension 50024 "Posted Sales Cr. Memo Subform" extends "Posted Sales Cr. Memo Subform" //135
{
    layout
    {
        addafter("Line Amount")
        {
            field("Sales Commission"; Rec."Sales Commission")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Sales Commission field.';
            }
        }
    }
    actions
    {
        addafter("&Line")
        {
            group(Fonctions)
            {
                Caption = 'Fonctions';
                action("Modif. Commission")
                {
                    ApplicationArea = All;
                    Caption = 'Modif. Commission';
                    Image = Edit;
                    ToolTip = 'Executes the Modif. Commission action.';

                    trigger OnAction()
                    var
                        LModifTxCom: Codeunit "Modifier Commission Enrg";
                    begin
                        LModifTxCom.ModifComAvo(Rec);// AD Le 22-01-2015
                    end;
                }
            }
        }
    }
}

