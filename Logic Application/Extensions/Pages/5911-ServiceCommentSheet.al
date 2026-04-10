pageextension 50116 "Service Comment Sheet" extends "Service Comment Sheet" //5911
{
    layout
    {
        addafter(Comment)
        {
            field("Show in Input"; Rec."Show in Input")
            {
                ApplicationArea = All;
            }
            field("Print Quote"; Rec."Print Quote")
            {
                ApplicationArea = All;
            }
            field("Print Order"; Rec."Print Order")
            {
                ApplicationArea = All;
            }
            field("Print Shipment"; Rec."Print Shipment")
            {
                ApplicationArea = All;
            }
            field("Print Wharehouse Shipment"; Rec."Print Wharehouse Shipment")
            {
                ApplicationArea = All;
            }
            field("Print Invoice"; Rec."Print Invoice")
            {
                ApplicationArea = All;
            }
            field("Print Credit Memo"; Rec."Print Credit Memo")
            {
                ApplicationArea = All;
            }
        }
    }
}

