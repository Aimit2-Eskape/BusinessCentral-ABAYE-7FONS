reportextension 50010 "Inventory - Transaction Detail" extends "Inventory - Transaction Detail" //704
{
    RDLCLayout = 'Extensions/Reports/RDLC/Inventory - Transaction Detail.rdlc';

    dataset
    {
        add(Item)
        {
            column(VariantCodeCaption; VariantCodeLbl)
            {
            }
        }
        add("Item Ledger Entry")
        {
            column(VariantCode; "Variant Code")
            {
            }
        }
    }

    var
        VariantCodeLbl: Label 'Variante';

}