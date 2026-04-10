pageextension 50176 "Firm Planned Prod. Order" extends "Firm Planned Prod. Order" //99000829
{
    layout
    {
        addafter("Last Date Modified")
        {
            field("Recipe version"; Rec."Recipe version")
            {
                ApplicationArea = all;
            }
        }
    }
}

