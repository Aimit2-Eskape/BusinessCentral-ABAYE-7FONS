pageextension 50145 "Bookkeeper Activities" extends "Bookkeeper Activities" //9036
{
    layout
    {
        addafter("Approved Sales Orders")
        {
            cuegroup("Paiements Fournisseurs")
            {
                Caption = 'Paiements Fournisseurs';
                field("Paiement Fournisseur en cours"; Rec."Paiement Fournisseur en cours")
                {
                    ApplicationArea = All;
                }
                field("paiement Fournisseur échues"; Rec."paiement Fournisseur échues")
                {
                    ApplicationArea = All;
                }
            }
            cuegroup("Paiements Clients")
            {
                Caption = 'Paiements Clients';
                field("Paiement client en cours"; Rec."Paiement client en cours")
                {
                    ApplicationArea = All;
                }
                field("Paiement client échues"; Rec."Paiement client échues")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

