page 60033 "Packing List EDI"
{
    PageType = List;
    SourceTable = "Packing List EDI";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("N° article"; Rec."N° article")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Désignation; Rec.Désignation)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Quantité à expédié"; Rec."Quantité à expédié")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Quantité Dans le colis"; Rec."Quantité Dans le colis")
                {
                    ApplicationArea = all;
                }
                field("Numero de Colis"; Rec."Numero de Colis")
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
            action("Dupliquer Ligne")
            {
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.DupliquerLigne;
                end;
            }
        }
    }
}

