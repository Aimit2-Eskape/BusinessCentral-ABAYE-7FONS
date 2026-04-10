pageextension 50064 "Order Processor Role Center" extends "Order Processor Role Center"//9006 
{
    layout
    {

        modify(Control1901851508)
        {
            Visible = false;
        }
        addafter(Control104)
        {
            part("VPC Processor Activities"; "VPC Processor Activities")
            {
                ApplicationArea = All;
            }
        }
    }
}

