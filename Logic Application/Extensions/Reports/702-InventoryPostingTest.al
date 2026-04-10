reportextension 50008 "Inventory Posting - Test" extends "Inventory Posting - Test" //702
{
    RDLCLayout = 'Extensions/Reports/RDLC/InventoryPostingTest.rdlc';

    dataset
    {
        add("Item Journal Line")
        {
            column(Item_Journal_Line_Description_Ext; Description + ' ' + GetDescr2("Item No."))
            {
            }
        }
    }

}