report 50012 "Stocks Disponibles"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Stocks Disponibles.rdlc';

    dataset
    {
        dataitem(Item; Item)
        {
            CalcFields = Inventory;
            DataItemTableView = SORTING("Vendor No.")
                                ORDER(Ascending);
            RequestFilterFields = "No.", "Descriptif 2", "Gen. Prod. Posting Group", "Inventory Posting Group", "Vendor No.", "Location Filter";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(NomMagasin; Location.Name)
            {
            }
            column(Item_TABLECAPTION__________ItemFilter; TABLECAPTION + ': ' + ItemFilter)
            {
            }
            column(Item___ListCaption; Item___ListCaptionLbl)
            {
            }
            column(CurrReportPageNoCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(ItemFilter; ItemFilter)
            {
            }
            column(NoFournisseur; Item."Vendor No.")
            {
            }
            column(NomFournisseur; NomFournisseur)
            {
            }
            column(NoArticle; Item."No.")
            {
            }
            column(Designation; Item.Description)
            {
            }
            column(Designation2; Item."Description 2")
            {
            }
            column(Stock; Item.Inventory)
            {
            }
            column(GrossRequirement; GrossRequirement)
            {
            }
            column(ScheduledRcpt; ScheduledRcpt)
            {
            }
            column(QtyAvailable; QtyAvailable)
            {
            }
            column(DernierCoutDirect; Item."Last Direct Cost")
            {
                DecimalPlaces = 2 : 4;
            }
            column(UnitBase; Item."Base Unit of Measure")
            {
            }
            column(UnitPurch; Item."Purch. Unit of Measure")
            {
            }
            column(DelaiAppro; Item."Lead Time Calculation")
            {
            }
            dataitem("Item Variant"; "Item Variant")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemLinkReference = Item;
                DataItemTableView = SORTING("Item No.", Code)
                                    ORDER(Ascending);
                column(Designation2Var; "Item Variant"."Description 2")
                {
                }
                column(PhysiqueVar; PhysiqueVar)
                {
                }
                column(GrossRequirementVar; GrossRequirementVar)
                {
                }
                column(ScheduledRcptVar; ScheduledRcptVar)
                {
                }
                column(QtyAvailableVar; QtyAvailableVar)
                {
                }

                trigger OnAfterGetRecord()
                var
                    LItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
                    PlannedOrderRcptVar: Decimal;
                    PlannedOrderReleasesVar: Decimal;
                    ProjAvailableBalanceVar: Decimal;
                    ExpectedInventoryVar: Decimal;
                    LItem2: Record Item;
                begin

                    Item.SETRANGE("Date Filter", 0D, 20990101D);
                    LItem2 := Item;
                    LItem2.COPYFILTERS(Item);
                    LItem2.SETFILTER("Variant Filter", "Item Variant".Code);
                    // AD Le 14-11-2014
                    LItem2.CALCFIELDS(Inventory);
                    PhysiqueVar := LItem2.Inventory;
                    LItemAvailFormsMgt.CalcAvailQuantities(
                      LItem2, TRUE,
                      GrossRequirementVar, PlannedOrderRcptVar, ScheduledRcptVar,
                      PlannedOrderReleasesVar, ProjAvailableBalanceVar, ExpectedInventoryVar, QtyAvailableVar);


                    IF (PhysiqueVar + GrossRequirementVar + ScheduledRcptVar + QtyAvailableVar) = 0 THEN
                        CurrReport.SKIP();

                    IF UniquementAvecReserve AND (GrossRequirementVar = 0) THEN
                        CurrReport.SKIP();
                end;
            }

            trigger OnAfterGetRecord()
            var
                LVendor: Record Vendor;
                LLocation: Record Location;
                LItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
                PlannedOrderRcpt: Decimal;
                PlannedOrderReleases: Decimal;
                ProjAvailableBalance: Decimal;
                ExpectedInventory: Decimal;
                LItem2: Record Item;
            begin

                // ANI Le 07-10-2014 : le stock imprimé sera celui à la date en paramètre
                Item.SETRANGE(Item."Date Filter", 0D, FilterDate);
                Item.CALCFIELDS(Inventory);

                NomFournisseur := '';
                IF LVendor.GET(Item."Vendor No.") THEN
                    NomFournisseur := LVendor.Name;


                Item.SETRANGE("Date Filter", 0D, 20990101D);
                LItem2 := Item;
                LItem2.COPYFILTERS(Item);
                // AD Le 14-11-2014
                LItemAvailFormsMgt.CalcAvailQuantities(
                  LItem2, TRUE,
                  GrossRequirement, PlannedOrderRcpt, ScheduledRcpt,
                  PlannedOrderReleases, ProjAvailableBalance, ExpectedInventory, QtyAvailable);

                IF UniquementAvecReserve AND (GrossRequirement = 0) THEN
                    CurrReport.SKIP();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(General)
                {
                    field(Date; FilterDate)
                    {
                        ApplicationArea = All;
                    }
                    field("Uniquement Avec Besoin"; UniquementAvecReserve)
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            FilterDate := TODAY;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin

        FiltreMagasin := Item.GETFILTER("Location Filter");


        ItemFilter := Item.GETFILTERS;

        // AD Le 14-11-2014 => Pour avoir plusieurs Magasin
        //Location.GET(FiltreMagasin); CODE D'ORIGINE
        // FIN AD Le 14-11-2014
    end;

    var
        NomFournisseur: Text[50];
        ItemFilter: Text[1024];
        Item___ListCaptionLbl: Label 'Customer - List';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        DateDernierMvt: Date;
        FiltreMagasin: Code[10];
        Location: Record Location;
        FilterDate: Date;
        UniquementAvecReserve: Boolean;
        GrossRequirement: Decimal;
        ScheduledRcpt: Decimal;
        QtyAvailable: Decimal;
        GrossRequirementVar: Decimal;
        ScheduledRcptVar: Decimal;
        QtyAvailableVar: Decimal;
        PhysiqueVar: Decimal;
}

