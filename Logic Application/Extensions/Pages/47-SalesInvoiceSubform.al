pageextension 50079 "Sales Invoice Subform" extends "Sales Invoice Subform" //47
{

    layout
    {
        modify("Description 2")
        {
            Visible = true;
        }

        moveafter(LineDiscExists; "Line Discount 1 %", "Line Discount 2 %", "Line Discount 3 %")
        addafter("Line Discount 3 %")
        {
            field("Sales Commission"; Rec."Sales Commission")
            {
                ApplicationArea = all;
            }
        }
    }


}

