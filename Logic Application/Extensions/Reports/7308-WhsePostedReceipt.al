reportextension 50001 "Whse. - Posted Receipt" extends "Whse. - Posted Receipt"//7308
{
    RDLCLayout = 'Extensions/Reports/RDLC/Whse. - Posted Receipt.rdlc';
    dataset
    {
        add("Posted Whse. Receipt Header")
        {
            column(No_WhseRcpHeader; "Posted Whse. Receipt Header"."Whse. Receipt No.")
            {
            }
        }
        add("Posted Whse. Receipt Line")
        {
            column(VariantCode_PostedWhseRcpLine; "Posted Whse. Receipt Line"."Variant Code")
            {
            }
            column(Desc2_PostedWhseRcptLine; "Posted Whse. Receipt Line"."Description 2")
            {
            }
        }
    }
}