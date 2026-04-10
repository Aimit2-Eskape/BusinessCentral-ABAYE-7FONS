page 50013 "VPC Processor Activities"
{
    ApplicationArea = All;
    UsageCategory = None;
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
                field("Commande LAD A intégrer"; Rec."Commande LAD A intégrer")
                {
                    DrillDownPageID = "Import Commandes LAD";
                    ApplicationArea = all;
                }
                field("Commande Web A Intégrer"; Rec."Commande Web A Intégrer")
                {
                    DrillDownPageID = "Import Commandes WEB";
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
                    }
                    action("New Sales Order")
                    {
                        Caption = 'New Sales Order';
                        RunObject = Page "Sales Order";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Sales Orders Released Not Shipped")
            {
                Caption = 'Sales Orders Released Not Shipped';
                field("Facture V.P.C. A Vérifier"; Rec."Facture V.P.C. A Vérifier")
                {
                    DrillDownPageID = "Mini Sales Invoice 2 List";
                }
                field("Facture V.P.C. A Valider"; Rec."Facture V.P.C. A Valider")
                {
                    DrillDownPageID = "Mini Sales Invoice 2 List";
                }
                field("Facture V.P.C. En attente"; Rec."Facture V.P.C. En attente")
                {
                    DrillDownPageID = "Mini Sales Invoice 2 List";
                }

                actions
                {
                    action(Navigate)
                    {
                        Caption = 'Navigate';
                        // Image = Navigate;
                        Image = TileBrickProducts;
                        RunObject = Page Navigate;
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

