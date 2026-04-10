pageextension 50111 "Purch. Receipt Lines" extends "Purch. Receipt Lines" //5806
{
    layout
    {
        moveafter("Document No."; "Order No.")
        modify("Order No.")
        {
            Visible = true;
        }
        addafter("Order No.")
        {

            field("Whse. Receipt No."; Rec."Whse. Receipt No.")
            {
                ApplicationArea = All;
            }
            field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        bln_Transitaire: Boolean;

    trigger OnOpenPage()
    begin

        // MCO Le 10-12-2014 => Gestion des frais annexes
        IF bln_Transitaire THEN
            Rec.SETFILTER("Code Transitaire", '<>%1', '');
        // FIN MCO Le 10-12-2014 => Gestion des frais annexes  
    end;

    procedure SetFilterOnTransitaire(New_blnTransitaire: Boolean)
    begin
        bln_Transitaire := New_blnTransitaire;
    end;
}

