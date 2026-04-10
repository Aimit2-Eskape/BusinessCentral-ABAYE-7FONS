pageextension 50090 "Sales Order Subform" extends "Sales Order Subform" //46
{
    layout
    {
        modify(Type)
        {
            QuickEntry = false;
        }
        modify("Item Reference No.")
        {
            Visible = true;
            QuickEntry = true;
        }
        addafter("Item Reference No.")
        {
            field("Raccourci Article"; Rec."Raccourci Article")
            {
                QuickEntry = false;
                ApplicationArea = All;
            }
        }
        moveafter("Raccourci Article"; "No.", "Variant Code")
        modify("No.")
        {
            QuickEntry = false;
        }
        modify("Variant Code")
        {
            QuickEntry = false;
        }
        moveafter(Nonstock; Description, "Description 2")
        modify("Description 2")
        {
            QuickEntry = false;
            Visible = true;
        }
        modify("Location Code")
        {
            Visible = false;
        }
        addafter(Control50)
        {
            field("Nb Unité Conditionnement"; Rec."Nb Unité Conditionnement")
            {
                ApplicationArea = All;
            }
        }
        modify("Reserved Quantity")
        {
            Visible = false;
        }
        modify("Unit Price")
        {
            QuickEntry = false;
        }
        moveafter("Unit Price"; "Line Discount 1 %", "Line Discount 2 %", "Line Discount 3 %")
        modify("Line Discount 1 %")
        {
            QuickEntry = false;
        }
        modify("Line Discount 2 %")
        {
            Visible = FALSE;
        }
        modify("Line Discount 3 %")
        {
            Visible = FALSE;
        }
        addafter("Line Discount 3 %")
        {
            field("Net Unit Price"; Rec."Net Unit Price")
            {
                QuickEntry = false;
                ApplicationArea = All;
            }
        }
        modify("Line Discount %")
        {
            Visible = FALSE;
            Editable = FALSE;
        }
        modify("Line Amount")
        {
            QuickEntry = false;
        }
        addafter("Line Amount")
        {
            field(Gencod; Rec.Gencod)
            {
                ApplicationArea = all;
            }
        }
        modify("Qty. to Ship")
        {
            Visible = false;
        }
        modify("Quantity Shipped")
        {
            Visible = false;
        }
        modify("Qty. to Invoice")
        {
            Visible = false;
        }
        modify("Quantity Invoiced")
        {
            Visible = false;
        }
        addafter("Allow Item Charge Assignment")
        {
            field("VAT %"; Rec."VAT %")
            {
                ApplicationArea = All;
            }
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Planned Delivery Date")
        {
            Visible = false;
        }
        modify("Planned Shipment Date")
        {
            Visible = false;
        }
        modify("Shipment Date")
        {
            Visible = false;
        }
        addafter("Line No.")
        {
            field("Sales Commission"; Rec."Sales Commission")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
    }


    actions
    {
        addafter(OrderPromising)
        {
            action(Detail)
            {
                Caption = 'Line Detail';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.ShowLineDetail;
                end;
            }
        }

    }


    PROCEDURE GetVendorNo(): Text[50];
    VAR
        LItem: Record Item;
        LVendor: Record Vendor;
    BEGIN
        IF Rec.Type = Rec.Type::Item THEN BEGIN
            IF LItem.GET(Rec."No.") THEN
                IF LVendor.GET(LItem."Vendor No.") THEN
                    EXIT(LVendor.Name);
        END;
    END;

    PROCEDURE ShowLineDetail_();
    BEGIN
        Rec.ShowLineDetail();
    END;
}