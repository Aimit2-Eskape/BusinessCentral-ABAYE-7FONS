page 50000 "Commentaires Centrale"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commentaires Centrale';
    PageType = List;
    SourceTable = "Comment Line";
    SourceTableView = sorting("Table Name", "No.", "Line No.") order(ascending) where("Table Name" = const(Centrale));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = all;
                }
                field(Code; Rec.Code)
                {
                    ApplicationArea = all;
                }
                field(Comment; Rec.Comment)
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
            }
        }
    }

    actions
    {
    }
}

