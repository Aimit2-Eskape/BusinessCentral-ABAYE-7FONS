reportextension 50009 "Item Register - Quantity" extends "Item Register - Quantity" //703
{
    RDLCLayout = 'Extensions/Reports/RDLC/Item Register - Quantity.rdlc';

    dataset
    {
        add("Item Register")
        {
            column(ItemDescription2Caption; ItemDescription2CaptionLbl)
            {
            }
        }

        modify("Item Ledger Entry")
        {
            trigger OnAfterAfterGetRecord()
            var
                LItemVariant: Record "Item Variant";
                Item: Record Item;
            begin
                IF "Variant Code" <> '' THEN BEGIN
                    IF LItemVariant.GET("Item No.", "Variant Code") THEN
                        ItemDescription2 := LItemVariant."Description 2";
                END
                ELSE
                    IF Item.GET("Item No.") THEN
                        ItemDescription2 := Item."Description 2";
            end;
        }
        add("Item Ledger Entry")
        {
            column(ItemDescription2; ItemDescription2)
            {
            }
            column(Variant_ItemLedgEntry; "Variant Code")
            {
            }
        }
    }

    var
        ItemDescription2: Text[50];
        ItemDescription2CaptionLbl: Label 'Désignation 2';
}