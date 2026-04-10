page 50052 "LAD Commandes"
{
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "LAD Import Données";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Document_No; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = all;
                }
                field(Line_No; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field(Donnees_Ligne_1; Rec."Données Ligne 1")
                {
                    ApplicationArea = all;
                }
                field(Donnees_Ligne_2; Rec."Données Ligne 2")
                {
                    ApplicationArea = all;
                }
                field(Donnees_Ligne_3; Rec."Données Ligne 3")
                {
                    ApplicationArea = all;
                }
                field(Donnees_Ligne_4; Rec."Données Ligne 4")
                {
                    ApplicationArea = all;
                }
                field(Donnees_Ligne_5; Rec."Données Ligne 5")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

