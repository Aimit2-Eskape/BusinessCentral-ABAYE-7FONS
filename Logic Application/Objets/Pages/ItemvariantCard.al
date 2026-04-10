page 50003 "Item variant Card 2"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Item variant';
    PageType = Card;
    SourceTable = "Item Variant";

    layout
    {
        area(content)
        {
            group("Général")
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = all;
                }
            }
            group(Savebag)
            {
                field(Obsolète; Rec.Obsolète)
                {
                    ApplicationArea = all;
                }
                field("Année Lancement"; Rec."Année Lancement")
                {
                    ApplicationArea = all;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = all;
                }
                field(Gencod; Rec.Gencod)
                {
                    ApplicationArea = all;
                }
                field("Last Purch. Date"; Rec."Last Purch. Date")
                {
                    ApplicationArea = all;
                }
                field("Ancien Code NAV2.60"; Rec."Ancien Code NAV2.60")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Master Data")
            {
                Caption = 'Master Data';
                Image = DataEntry;
                /*TODO  action("Statut catalogue")
                 {
                     Caption = 'Statut catalogue';
                     RunObject = Page "Art_Var Statut";
                     RunPageLink = CodePays = FIELD("Item No."),
                                   TauxTVA = FIELD(Code);
                     RunPageView = SORTING(CodePays, TauxTVA, CompteComptable)
                                   ORDER(Ascending);
                 } */
            }
        }
    }
}

