pageextension 50065 "Customer Bank Account List" extends "Customer Bank Account List" //424
{
    layout
    {

        addfirst(Control1)
        {
            field("Customer No."; Rec."Customer No.")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
        addafter(Contact)
        {
            field("Bank Branch No."; Rec."Bank Branch No.")
            {
                ApplicationArea = All;
            }
            field("Agency Code"; Rec."Agency Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("Bank Account No.")
        {
            field("RIB Key"; Rec."RIB Key")
            {
                ApplicationArea = All;
            }
        }
        addafter("SWIFT Code")
        {
            field("RIB Checked"; Rec."RIB Checked")
            {
                ApplicationArea = All;
            }
        }

    }
}

