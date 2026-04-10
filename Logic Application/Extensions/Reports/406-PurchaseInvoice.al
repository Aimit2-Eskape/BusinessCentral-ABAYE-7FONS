reportextension 50005 "Purchase - Invoice" extends "Purchase - Invoice"//406
{
    RDLCLayout = 'Extensions/Reports/RDLC/PurchaseInvoice.rdlc';
    dataset
    {
        add(PageLoop)
        {
            column(AgreedPlace_PurchInvHeader; "Purch. Inv. Header"."Agreed Place")
            { }
            column(AgreedPlace_PurchInvHeaderCaption; "Purch. Inv. Header".FIELDCAPTION("Agreed Place"))
            { }
        }
        add("Purch. Inv. Line") {
            column(Desc2_PurchInvLine;"Description 2")
            {
            }
            column(Variant_PurchInvLine;"Variant Code")
            {
            }           
            column(Variant_PurchInvLineCaption; FIELDCAPTION("Variant Code"))
            {
            }
        }
    }
}