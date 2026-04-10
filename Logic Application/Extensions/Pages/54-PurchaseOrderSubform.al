pageextension 50094 "Purchase Order Subform" extends "Purchase Order Subform" //54
{

    layout
    {
        addafter("Variant Code")
        {
            field(Taille; Rec.Taille)
            {
                Enabled = false;
                ApplicationArea = All;
            }
        }
        modify("Description 2")
        {
            Visible = true;
        }
        addafter("Drop Shipment")
        {
            field("Vendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
            }
        }
        moveafter("Line Amount"; "Line Discount 1 %", "Line Discount 2 %", "Line Discount 3 %")

    }

}

