page 50054 "LAD Produits"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Item Reference";
    SourceTableView = SORTING("Reference No.")
                      ORDER(Ascending)
                      WHERE("Reference Type" = CONST(" "),
                            "Reference No." = FILTER(<> ''));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(NoArticleInterne; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(NoArticleCourt; Rec."Reference No.")
                {
                    ApplicationArea = All;

                }
                field(Designation; Item.Description)
                {
                    ApplicationArea = All;

                }
                field(Designation2; Item."Description 2")
                {
                    ApplicationArea = All;

                }
                field(NbpointCadeau; Item."Nb Point Cadeau")
                {
                    Caption = 'NbpointCadeau';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CLEAR(Item);
        Item.GET(Rec."Item No.");
    end;

    var
        Item: Record Item;
}

