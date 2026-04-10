pageextension 50170 "Prod. BOM Where-Used" extends "Prod. BOM Where-Used" //99000811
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

