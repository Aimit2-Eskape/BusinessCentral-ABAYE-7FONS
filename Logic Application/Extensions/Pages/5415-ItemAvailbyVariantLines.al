pageextension 50075 "Item Avail. by Variant Lines" extends "Item Avail. by Variant Lines" //5415
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = all;
            }
        }
        modify("Item.Inventory")
        {
            Visible = true;
        }
    }

}