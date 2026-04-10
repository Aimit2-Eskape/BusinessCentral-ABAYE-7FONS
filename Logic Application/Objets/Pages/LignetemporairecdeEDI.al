page 50029 "Ligne temporaire cde EDI"
{
    PageType = List;
    SourceTable = 50028;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("EDI Document Type";Rec."EDI Document Type")
                {
                    ApplicationArea = all;
                }
                field("EDI Document No";Rec."EDI Document No")
                {
                    ApplicationArea = all;
                }
                field("EDI Document Line No.";Rec."EDI Document Line No.")
                {
                    ApplicationArea = all;
                }
                field("Item ean";Rec."Item ean")
                {
                    ApplicationArea = all;
                }
                field("Item No";Rec."Item No")
                {
                    ApplicationArea = all;
                }

                field("Description 1";Rec."Description 1")
                {
                    ApplicationArea = all;
                }
                field("Description 2";Rec."Description 2")
                {
                    ApplicationArea = all;
                }
                field(Vat;Rec.Vat)
                {
                    ApplicationArea = all;
                }
                field(Quantity;Rec.Quantity)
                {
                    ApplicationArea = all;
                }
                field(Package;Rec.Package)
                {
                    ApplicationArea = all;
                }
                field("Net price";Rec."Net price")
                {
                    ApplicationArea = all;
                }
                field("Gross Price";Rec."Gross Price")
                {
                    ApplicationArea = all;
                }
                field("Discount 1";Rec."Discount 1")
                {
                    ApplicationArea = all;
                }
                field("Discount 2";Rec."Discount 2")
                {
                    ApplicationArea = all;
                }
                field("Comment 1";Rec."Comment 1")
                {
                    ApplicationArea = all;
                }
                field("Comment 2";Rec."Comment 2")
                {
                    ApplicationArea = all;
                }
                field("Comment 3";Rec."Comment 3")
                {
                    ApplicationArea = all;
                }
                field("Comment 4";Rec."Comment 4")
                {
                    ApplicationArea = all;
                }
                field("Comment 5";Rec."Comment 5")
                {
                    ApplicationArea = all;
                }
                field("Integration Document No.";Rec."Integration Document No.")
                {
                    ApplicationArea = all;
                }
                field("Integration Document Line No.";Rec."Integration Document Line No.")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

