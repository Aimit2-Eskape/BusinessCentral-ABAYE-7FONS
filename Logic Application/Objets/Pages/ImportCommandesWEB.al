page 50014 "Import Commandes WEB"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = 50046;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Id Commande"; Rec."Id Commande")
                {
                    ApplicationArea = all;
                }
                field("Id Client"; Rec."Id Client")
                {
                    ApplicationArea = all;
                }
                field("No Client Nav"; Rec."No Client Nav")
                {
                    ApplicationArea = all;
                }
                field(Particule; Rec.Particule)
                {
                    ApplicationArea = all;
                }
                field("Nom Personne"; Rec."Nom Personne")
                {
                    ApplicationArea = all;
                }
                field("Prénom Personne"; Rec."Prénom Personne")
                {
                    ApplicationArea = all;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = all;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = all;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = all;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("GSM No."; Rec."GSM No.")
                {
                    ApplicationArea = all;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = all;
                }
                field("Id Adresse"; Rec."Id Adresse")
                {
                    ApplicationArea = all;
                }
                field("Code Adresse Nav"; Rec."Code Adresse Nav")
                {
                    ApplicationArea = all;
                }
                field("Date Commande Web"; Rec."Date Commande Web")
                {
                    ApplicationArea = all;
                }
                field("Code Transporteur"; Rec."Code Transporteur")
                {
                    ApplicationArea = all;
                }
                field("Code Prestation Transp"; Rec."Code Prestation Transp")
                {
                    ApplicationArea = all;
                }
                field("Code Point Relais"; Rec."Code Point Relais")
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
                    SupprimerCde()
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

