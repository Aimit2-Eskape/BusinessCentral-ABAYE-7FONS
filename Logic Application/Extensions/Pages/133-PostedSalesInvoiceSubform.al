pageextension 50086 "Posted Sales Invoice Subform" extends "Posted Sales Invoice Subform" //133
{
    layout
    {
        modify("Item Reference No.")
        {
            Visible = true;
        }
        addafter("Line Amount")
        {
            field("Sales Commission"; Rec."Sales Commission")
            {
                ApplicationArea = all;
            }
        }
        moveafter("Shortcut Dimension 2 Code"; "Gross Weight", "Net Weight")
        modify("Gross Weight")
        {
            Visible = true;
        }
        modify("Net Weight")
        {
            Visible = true;
        }
    }

    actions
    {
        addafter("&Invoice")
        {
            group(Fonctions)
            {
                action("Modif. Commission")
                {
                    Image = Edit;
                    ApplicationArea = all;
                    trigger OnAction()
                    var
                        LModifTxCom: Codeunit 50004;
                    begin

                        LModifTxCom.ModifComFac(Rec);// AD Le 22-01-2015
                    end;
                }
            }
        }
    }

    var
        myInt: Integer;
}