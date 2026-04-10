pageextension 50028 "Posted Sales Shipments" extends "Posted Sales Shipments" //142
{
    layout
    {

        moveafter("Sell-to Customer Name"; "External Document No.")
        modify("External Document No.")
        {
            Visible = true;
        }

        moveafter("Shipment Method Code"; "Shipping Agent Service Code")
        modify("Shipment Method Code")
        {
            Visible = true;
        }
 
 
        addafter("Shipment Date")
        {
            field("Order No."; Rec."Order No.")
            {
                ApplicationArea = All;
            }
        }
    }

}

