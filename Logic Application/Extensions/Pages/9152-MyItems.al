pageextension 50148 "My Items" extends "My Items" //9152
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; GetDescription2())
            {
                ApplicationArea = all;
                Caption = 'Description 2';
            }
        }
    }
    procedure GetDescription2(): Text[50]
    var
        RecLItem: Record Item;
    begin
        IF RecLItem.GET(Rec."Item No.") THEN
            exit(RecLItem."Description 2");
    end;
}

