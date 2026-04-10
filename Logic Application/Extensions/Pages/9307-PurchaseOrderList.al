pageextension 50158 "Purchase Order List" extends "Purchase Order List" //9307
{
    layout
    {
        addafter("Job Queue Status")
        {
            field("Promised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
            }
        }
    }
}

