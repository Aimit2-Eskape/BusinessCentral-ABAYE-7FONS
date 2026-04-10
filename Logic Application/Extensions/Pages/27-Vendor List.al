pageextension 50067 "Vendor List" extends "Vendor List" //27
{
    layout
    {
        addafter(Name)
        {
            field(Balance; Rec.Balance)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Balance field.';
            }
        }
    }

    actions
    {
        modify("Vendor - Trial Balance")
        {
            Visible = false;
        }
        addafter("Vendor - Trial Balance")
        {
            action("Vendor Trial Balance")
            {
                ApplicationArea = All;
                Caption = 'Vendor - Trial Balance';
                Image = "Report";
                RunObject = report "Vendor Trial Balance FR";
                ToolTip = 'View the beginning and ending balance for vendors with entries within a specified period. The report can be used to verify that the balance for a vendor posting group is equal to the balance on the corresponding general ledger account on a certain date.';
            }
        }
        modify("Vendor - Detail Trial Balance")
        {
            Visible = false;
        }
        addafter("Vendor - Detail Trial Balance")
        {
            action("Vendor Detail Trial Balance")
            {
                ApplicationArea = All;
                Caption = 'Vendor - Detail Trial Balance';
                Image = "Report";
                RunObject = report "Vendor Detail Trial Balance FR";
                ToolTip = 'View a detail trial balance for selected vendors.';
            }
        }
    }
}