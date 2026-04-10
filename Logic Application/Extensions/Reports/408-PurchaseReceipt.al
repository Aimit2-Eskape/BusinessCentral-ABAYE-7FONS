reportextension 50004 "Purchase - Receipt" extends "Purchase - Receipt"//408
{
    RDLCLayout = 'Extensions/Reports/RDLC/PurchaseReceipt.rdlc';
    dataset
    {
        add("Purch. Rcpt. Line")
        {
            column(Desc2_PurchRcptLine; "Description 2")
            {
            }
            column(VarainteCode_PurchRcptLine; "Variant Code")
            {
            }
            column(Desc_PurchRcptLineLbl; FIELDCAPTION("Description 2"))
            {
            }
            column(VarainteCode_PurchRcptLineLbl; FIELDCAPTION("Variant Code"))
            {
            }

        }
    }

}