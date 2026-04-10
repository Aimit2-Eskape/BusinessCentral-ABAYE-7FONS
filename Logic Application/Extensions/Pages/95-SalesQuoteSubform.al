pageextension 50017 "Sales Quote Subform" extends "Sales Quote Subform" //95
{
    layout
    {

        addafter("Location Code")
        {
            field("Nb Unité Conditionnement"; Rec."Nb Unité Conditionnement")
            {
                ApplicationArea = All;
            }
        }
        moveafter(LineDiscExists; "Line Discount 1 %", "Line Discount 2 %", "Line Discount 3 %")
        addafter("Line Discount %")
        {
            field(Gencod; Rec.Gencod)
            {
                ApplicationArea = All;
            }
        }
    }

}

