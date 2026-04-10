pageextension 50074 "Item Variants" extends "Item Variants" //5401
{
    Editable = false;
    layout
    {
        modify(Description)
        {
            Editable = false;
        }
        modify("Description 2")
        {
            Editable = false;
        }
        addafter("Description 2")
        {
            field("Année Lancement"; Rec."Année Lancement")
            {
                Editable = false;
                ApplicationArea = All;
            }
            field(Gencod; Rec.Gencod)
            {
                ApplicationArea = All;

            }
            field("Obsolète"; Rec."Obsolète")
            {
                ApplicationArea = All;

            }
            field("Last Purch. Date"; Rec."Last Purch. Date")
            {
                ApplicationArea = All;

            }
            field("Qté Dernier Arrivage"; Rec.GetQteDernierArrivage())
            {
                DecimalPlaces = 0 : 5;
                BlankZero = true;
                ApplicationArea = All;
                Caption = 'Qté Dernier Arrivage';
            }
            field("Cout Magasin Principal"; Rec.GetInfoSKU('COUT'))
            {
                ApplicationArea = All;
                Caption = 'Coût Magasin Principal';
            }
            field("Stock Magasin Principal"; Rec.GetInfoSKU('STOCK'))
            {
                ApplicationArea = All;
                Caption = 'Stock Magasin Principal';
            }
            field("Dernier Coût ALL IN"; Rec.GetDernierCoutAvecFrais())
            {
                ApplicationArea = All;
                Caption = 'Dernier Coût ALL IN';
            }
            field("Dernière Réception Validée"; Rec.GetDernierCoutValidé())
            {
                ApplicationArea = All;
                Caption = 'Dernière Réception Validée';

            }

        }
    }
}