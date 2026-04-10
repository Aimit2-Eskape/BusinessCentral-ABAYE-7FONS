page 50075 WsSalesCommentLine
{
    PageType = List;
    SourceTable = "Sales Comment Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                     ApplicationArea =all;
                }
                field("No."; Rec."No.")
                {
                     ApplicationArea =all;
                }
                field("Line No."; Rec."Line No.")
                {
                     ApplicationArea =all;
                }
                field(Date; Rec.Date)
                {
                     ApplicationArea =all;
                }
                field(Code; Rec.Code)
                {
                     ApplicationArea =all;
                }
                field(Comment; Rec.Comment)
                {
                     ApplicationArea =all;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                     ApplicationArea =all;
                }
                field("Date début"; Rec."Date début")
                {
                     ApplicationArea =all;
                }
                field("Date fin"; Rec."Date fin")
                {
                     ApplicationArea =all;
                }
                field("V.P.C."; Rec."V.P.C.")
                {
                     ApplicationArea =all;
                }
                field("Print Quote"; Rec."Print Quote")
                {
                     ApplicationArea =all;
                }
                field("Print Order"; Rec."Print Order")
                {
                     ApplicationArea =all;
                }
                field("Print Shipment"; Rec."Print Shipment")
                {
                     ApplicationArea =all;
                }
                field("Print Wharehouse Shipment"; Rec."Print Wharehouse Shipment")
                {
                     ApplicationArea =all;
                }
                field("Print Invoice"; Rec."Print Invoice")
                {
                     ApplicationArea =all;
                }
                field("Print Credit Memo"; Rec."Print Credit Memo")
                {
                     ApplicationArea =all;
                }
                field("Show in Input"; Rec."Show in Input")
                {
                     ApplicationArea =all;
                }
            }
        }
    }

    actions
    {
    }
}

