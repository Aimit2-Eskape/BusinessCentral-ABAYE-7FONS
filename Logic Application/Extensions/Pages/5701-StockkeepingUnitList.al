pageextension 50098 "Stockkeeping Unit List" extends "Stockkeeping Unit List" //5701
{
    layout
    {
        addafter("Assembly Policy")
        {
            field("Standard Cost"; Rec."Standard Cost")
            {
                ApplicationArea = All;
            }
            field("Unit Cost"; Rec."Unit Cost")
            {
                ApplicationArea = All;
            }
        }
    }
}

