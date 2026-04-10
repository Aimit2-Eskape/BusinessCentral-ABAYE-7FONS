pageextension 50174 "Prod. Order Components" extends "Prod. Order Components" //99000818
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = all;
            }
        }
    }
}

