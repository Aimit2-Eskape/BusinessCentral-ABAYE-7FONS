pageextension 50018 "Sales Cr. Memo Subform" extends "Sales Cr. Memo Subform" //96
{

    layout
    {
        addafter("No.")
        {
            field("Raccourci Article"; Rec."Raccourci Article")
            {
                Visible = true;
                ApplicationArea = All;
            }
        }
        moveafter("Line Amount"; "Line Discount 1 %", "Line Discount 2 %", "Line Discount 3 %")
        addafter("Qty. Assigned")
        {
            field("Sales Commission"; Rec."Sales Commission")
            {
                ApplicationArea = All;
            }
            field(Gencod; Rec.Gencod)
            {
                ApplicationArea = All;
            }
        }
    }

}

