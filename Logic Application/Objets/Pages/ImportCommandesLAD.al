page 50015 "Import Commandes LAD"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = 50045;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field("Données Ligne 1"; Rec."Données Ligne 1")
                {
                    ApplicationArea = all;
                }
                field("Données Ligne 2"; Rec."Données Ligne 2")
                {
                    ApplicationArea = all;
                }
                field("Données Ligne 3"; Rec."Données Ligne 3")
                {
                    ApplicationArea = all;
                }
                field("Données Ligne 4"; Rec."Données Ligne 4")
                {
                    ApplicationArea = all;
                }
                field("Données Ligne 5"; Rec."Données Ligne 5")
                {
                    ApplicationArea = all;
                }
                field("Type Intégration"; Rec."Type Intégration")
                {
                    ApplicationArea = all;
                }
                field("Integration status"; Rec."Integration status")
                {
                    ApplicationArea = all;
                }
                field("Integration Date"; Rec."Integration Date")
                {
                    ApplicationArea = all;
                }
                field("Integration Time"; Rec."Integration Time")
                {
                    ApplicationArea = all;
                }
                field("Integration User"; Rec."Integration User")
                {
                    ApplicationArea = all;
                }
                field("Integration Document No."; Rec."Integration Document No.")
                {
                    ApplicationArea = all;
                }
                field("Edition status"; Rec."Edition status")
                {
                    ApplicationArea = all;
                }
                field("Edition Date"; Rec."Edition Date")
                {
                    ApplicationArea = all;
                }
                field("Edition Time"; Rec."Edition Time")
                {
                    ApplicationArea = all;
                }
                field("Edition User"; Rec."Edition User")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Supprimer)
            {
                Image = DeleteXML;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    SupprimerCde();
                end;
            }
        }
    }

    procedure SupprimerCde()
    begin
        Rec.VALIDATE("Integration status", TRUE);
        Rec.VALIDATE("Integration Document No.", 'SUPP');
        Rec.MODIFY();
        CurrPage.UPDATE(TRUE);
    end;
}

