page 50070 WsItem
{
    PageType = List;
    SourceTable = "Sales Price ESK";

    layout
    {
        area(content)
        {
            field(CustNo; CustNo)
            {
                ApplicationArea = All;
            }
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = all;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = all;
                }
                field("Minimum Quantity"; Rec."Minimum Quantity")
                {
                    ApplicationArea = all;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        Item: Record Item;
    begin
    end;

    trigger OnOpenPage()
    var
        Customer: Record Customer;
        Item: Record Item;
        Marked: Boolean;
    begin

        Customer.GET(CustNo);

        // filtrage par Groupe tarif client
        Rec.SETRANGE("Sales Type", Rec."Sales Type"::"Customer Price Group");
        // filtrage sur code vente
        Rec.SETRANGE("Sales Code", Customer."Customer Price Group");

        // on ne prend que les articles ayant un GenCod et étant publiable
        IF Rec.FINDSET() then
            REPEAT
                Marked := TRUE;
                IF Item.GET(Rec."Item No.") THEN BEGIN
                    IF Item.GTIN = '' THEN Marked := FALSE;
                    IF Item."Publiable site B2B" = FALSE THEN Marked := FALSE;
                END;
                Rec.MARK(Marked);
            UNTIL Rec.NEXT() = 0;

        // on n'affiche que les record 'markés'
        Rec.MARKEDONLY(TRUE);
        IF Rec.FINDFIRST() THEN;  //For auto-placement on first record
    end;

    var
        CustNo: Text;
}

