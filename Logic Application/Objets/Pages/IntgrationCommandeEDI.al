page 50025 "Intégration Commande EDI"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ShowFilter = false;
    SourceTable = Integer;
    SourceTableTemporary = true;
    SourceTableView = SORTING(Number)
                      ORDER(Ascending)
                      WHERE(Number = CONST(1));

    layout
    {
        area(content)
        {
            group("Général")
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Intégrer les commandes EDI")
            {
                Image = ImportDatabase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Integration.RUN();
                end;
            }
        }
    }

    var
        Integration: Codeunit "EDI Integration ORDERS";
}

