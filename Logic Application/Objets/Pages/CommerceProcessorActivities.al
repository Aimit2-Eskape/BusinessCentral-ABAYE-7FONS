page 50016 "Commerce Processor Activities"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Sales Cue";

    layout
    {
        area(content)
        {
            cuegroup("For Release")
            {
                Caption = 'For Release';
                field("Sales Orders - Open"; Rec."Sales Orders - Open")
                {
                    ApplicationArea = all;
                }
                field("Ready to Ship"; Rec."Ready to Ship")
                {
                    ApplicationArea = all;
                }
                field("Expédition En cours"; Rec."Expédition En cours")
                {
                    ApplicationArea = all;
                }

                actions
                {
                    action("New Sales Quote")
                    {
                        Caption = 'New Sales Quote';
                        // Image = Quote;
                        Image = TileBrickNew;
                        RunObject = Page "Sales Quote";
                        RunPageMode = Create;
                        ApplicationArea = All;
                    }
                    action("New Sales Order")
                    {
                        Caption = 'New Sales Order';
                        RunObject = Page "Sales Order";
                        RunPageMode = Create;
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.RESET();
        IF NOT Rec.GET() THEN BEGIN
            Rec.INIT();
            Rec.INSERT;
        END;

        Rec.SetRespCenterFilter;
        Rec.SETRANGE("Date Filter", 0D, WORKDATE() - 1);
        Rec.SETFILTER("Date Filter2", '>=%1', WORKDATE());
    end;
}

