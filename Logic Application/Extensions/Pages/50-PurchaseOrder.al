pageextension 50054 "Purchase Order" extends "Purchase Order"//50
{
    layout
    {
        addafter("Shipment Method Code")
        {
            field("Agreed Place"; Rec."Agreed Place")
            {
                ApplicationArea = All;
            }


        }
        addafter("Vendor Cr. Memo No.") {
            group("Divers")
{
    Caption = 'Divers';
  

    field("Nom du bateau / Camion"; Rec."Nom du bateau / Camion")
    {
        ApplicationArea = All;
    }

    field("Port livraison"; Rec."Port livraison")
    {
        ApplicationArea = All;
    }

    field("No Container"; Rec."No Container")
    {
        ApplicationArea = All;
    }

    field("No Plomb"; Rec."No Plomb")
    {
        ApplicationArea = All;
    }

    field("LC Number"; Rec."LC Number")
    {
        ApplicationArea = All;
    }

    field("LC Date"; Rec."LC Date")
    {
        ApplicationArea = All;
    }

    field("LC Banque"; Rec."LC Banque")
    {
        ApplicationArea = All;
    }

    field("Code Transitaire"; Rec."Code Transitaire")
    {
        ApplicationArea = All;
    }
}

        }
        addafter("No. of Archived Versions")
        {
            group("Dates Logistiques")
            {
                Caption = 'Dates Logistiques';

                field("Date de depart estimee (ETD)"; Rec."Date de départ estimée (ETD)")
                {
                    ApplicationArea = All;
                }

                field("Date d'arrivee estimee (ETA)"; Rec."Date d'arrivée estimée (ETA)")
                {
                    ApplicationArea = All;
                }

                field("Date de depart Reelle"; Rec."Date de départ Réelle")
                {
                    ApplicationArea = All;
                }

                field("Date d'arrivee Reelle"; Rec."Date d'arrivée Réelle")
                {
                    ApplicationArea = All;
                }

                field("Etat Marchandise"; Rec."Etat Marchandise")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {

    }


}