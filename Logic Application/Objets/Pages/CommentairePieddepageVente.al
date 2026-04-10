page 50007 "Commentaire Pied de page Vente"
{
    AutoSplitKey = true;
    PageType = List;
    SourceTable = "Sales Comment Line";
    SourceTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                      WHERE("Document Type" = CONST("Pied de page"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = all;
                }
                field("Date début"; Rec."Date début")
                {
                    ApplicationArea = all;
                }
                field("Date fin"; Rec."Date fin")
                {
                    ApplicationArea = all;
                }
                field("Print Quote"; Rec."Print Quote")
                {
                    ApplicationArea = all;
                }
                field("Print Order"; Rec."Print Order")
                {
                    ApplicationArea = all;
                }
                field("Print Shipment"; Rec."Print Shipment")
                {
                    ApplicationArea = all;
                }
                field("Print Wharehouse Shipment"; Rec."Print Wharehouse Shipment")
                {
                    ApplicationArea = all;
                }
                field("Print Invoice"; Rec."Print Invoice")
                {
                    ApplicationArea = all;
                }
                field("Print Credit Memo"; Rec."Print Credit Memo")
                {
                    ApplicationArea = all;
                }
                field("V.P.C."; Rec."V.P.C.")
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

