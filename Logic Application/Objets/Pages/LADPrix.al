page 50055 "LAD Prix"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Sales Price ESK";
    SourceTableView = SORTING("Item No.", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
                      WHERE("Price Includes VAT" = CONST(true),
                            "Sales Type" = CONST("Customer Price Group"),
                            "Sales Code" = CONST('VPC'));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(NoArticleInterne; Rec."Item No.")
                {
                    ApplicationArea = all;
                }
                field(QteMini; Rec."Minimum Quantity")
                {
                    ApplicationArea = all;
                }
                field(PrixUnitaireTTC; TxtPrice)
                {
                    Caption = 'PrixUnitaireTTC';
                    // DecimalPlaces = 2:2;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        TxtPrice := FORMAT(Rec."Unit Price", 0, '<Precision,2:2><Standard Format,2>');
    end;

    trigger OnOpenPage()
    begin
        Rec.SETRANGE("Starting Date", 0D, WORKDATE());
        Rec.SETFILTER("Ending Date", '%1|>=%2', 0D, WORKDATE());
    end;

    var
        TxtPrice: Text;
}

