pageextension 50076 "Value Entries" extends "Value Entries" //5802
{
    layout
    {
        modify(Description)
        {
            Caption = 'Description';
        }
        addafter(Description)
        {
            field(GetDesignationItem; GetDesignationItem())
            {
                Caption = 'Désignation article'
;
                ApplicationArea = All;
            }
        }
        addafter(Type)
        {
            field("Net Weight"; Rec."Net Weight")
            {
                ApplicationArea = all;
            }
        }
    }

    PROCEDURE GetDesignationItem(): Text;
    VAR
        Item: Record Item;
    BEGIN
        IF Rec."Item No." <> '' THEN
            IF NOT Item.GET(Rec."Item No.") THEN CLEAR(Item);
        EXIT(Item.Description);


    END;
}