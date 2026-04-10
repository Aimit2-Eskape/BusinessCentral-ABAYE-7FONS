pageextension 50157 "Sales Order List" extends "Sales Order List" //9305
{
    layout
    {
        addafter("Sell-to Contact")
        {
            field("Sell-to City"; Rec."Sell-to City")
            {
                ApplicationArea = All;
            }
        }
        addafter("Ship-to Contact")
        {
            field("Ship-to City"; Rec."Ship-to City")
            {
                ApplicationArea = All;
            }
        }
    }
}

