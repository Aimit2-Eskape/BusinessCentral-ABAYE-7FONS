pageextension 50091 "Purchase Lines" extends "Purchase Lines" //518
{
    layout
    {
        addafter("Buy-from Vendor No.")
        {
            field(NONVENDEUR; GetHeaderInfo('NONVENDEUR'))
            {
                ApplicationArea = All;
                Caption = 'Non-Vendeur';
            }
        }
        moveafter(Description; "Description 2")
        modify("Description 2")
        {
            Visible = true;
        }
        addafter("Expected Receipt Date")
        {
            field("Requested Receipt Date"; Rec."Requested Receipt Date")
            {
                ApplicationArea = All;
            }
            field("Promised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
            }
            field("Date de dépat estimée (ETD)"; Rec."Date de dépat estimée (ETD)")
            {
                ApplicationArea = All;
            }
            field("Date d'arrivée estimée (ETA)"; Rec."Date d'arrivée estimée (ETA)")
            {
                ApplicationArea = All;
            }
            field("Date de départ Réelle"; Rec."Date de départ Réelle")
            {
                ApplicationArea = All;
            }
            field("Date d'arrivée Réelle"; Rec."Date d'arrivée Réelle")
            {
                ApplicationArea = All;
            }
            field("Etat Marchandise"; Rec."Etat Marchandise")
            {
                ApplicationArea = All;
            }
        }
    }

    procedure GetHeaderInfo(_pType: Code[20]): Text[50]
    var
        LPurchHeader: Record 38;
    begin
        LPurchHeader.GET(Rec."Document Type", Rec."Document No.");

        CASE _pType OF
            'NONVENDEUR':
                EXIT(LPurchHeader."Buy-from Vendor Name");
            ELSE
                ERROR('non géré');
        END;
    end;
}

