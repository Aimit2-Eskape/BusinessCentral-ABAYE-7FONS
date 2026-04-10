pageextension 50183 "Simulated Production Order" extends "Simulated Production Order" //99000912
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

