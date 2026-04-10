report 50002 "Production Order - Job Card"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Production Order - Job Card.rdlc';
    Caption = 'Prod. Order - Job Card';

    dataset
    {
        dataitem("Production Order"; "Production Order")
        {
            DataItemTableView = SORTING(Status, "No.");
            RequestFilterFields = Status, "No.", "Source Type", "Source No.";
            column(Status_ProdOrder; Status)
            {
            }
            column(No_ProdOrder; "No.")
            {
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = SORTING(Number)
                                    WHERE(Number = CONST(1));
                column(TodayFormatted; FORMAT(TODAY, 0, 4))
                {
                }
                column(CompanyName; COMPANYNAME)
                {
                }
                column(ProdOrderTableCaptionFilt; "Production Order".TABLECAPTION + ':' + ProdOrderFilter)
                {
                }
                column(ProdOrderFilter; ProdOrderFilter)
                {
                }
                column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
                {
                }
                column(ProdOrderJobCardCaption; ProdOrderJobCardCaptionLbl)
                {
                }
            }
            dataitem("Prod. Order Routing Line"; "Prod. Order Routing Line")
            {
                DataItemTableView = SORTING(Status, "Prod. Order No.", "Routing Reference No.", "Routing No.", "Operation No.");
                PrintOnlyIfDetail = true;
                column(RtngNo_ProdOrderRtngLine; "Routing No.")
                {
                    IncludeCaption = true;
                }
                column(OPNo_ProdOrderRtngLine; "Operation No.")
                {
                    IncludeCaption = true;
                }
                column(Type_ProdOrderRtngLine; Type)
                {
                    IncludeCaption = true;
                }
                column(No_ProdOrderRtngLine; "No.")
                {
                    IncludeCaption = true;
                }
                column(Desc_ProdOrderRtngLine; Description)
                {
                }
                column(StrtTim_ProdOrderRtngLine; "Starting Time")
                {
                    IncludeCaption = true;
                }
                column(StrtDt_ProdOrderRtngLine; FORMAT("Starting Date"))
                {
                }
                column(EndTime_ProdOrderRtngLine; "Ending Time")
                {
                    IncludeCaption = true;
                }
                column(EndDate_ProdOrderRtngLine; FORMAT("Ending Date"))
                {
                }
                column(ExpCapNd_ProdOrderRtngLine; "Expected Capacity Need")
                {
                }
                column(Desc_ProdOrder; "Production Order".Description)
                {
                }
                column(Desc2_ProdOrder; "Production Order"."Description 2")
                {
                }
                column(SourceNo_ProdOrder; "Production Order"."Source No.")
                {
                }
                column(ProdOrdrRtngLineRTUOMCode; CapacityUoM)
                {
                }
                column(PrdOrdNo_ProdOrderRtngLine; "Prod. Order No.")
                {
                    IncludeCaption = true;
                }
                column(Description2_Item; RecItem."Description 2")
                {
                }
                column(OFClient_ProdOrder; "Production Order"."OF Client")
                {
                    IncludeCaption = true;
                }
                column(CdeClient_ProdOrder; "Production Order"."Commande Client" + ' / ' + FORMAT("Production Order".Programme))
                {
                    IncludeCaption = false;
                }
                column(TypeOFLongchamp_ProdOrder; "Production Order"."Type OF")
                {
                    IncludeCaption = true;
                }
                column(DelaiProd_ProdOrder; "Production Order"."Délai de production (SSAA)")
                {
                    IncludeCaption = true;
                }
                column(Qantite_ProdOrder; "Production Order".Quantity)
                {
                    IncludeCaption = true;
                }
                column(IsCoupe; "Operation No." = '010')
                {
                }
                column(ProdOrderRtngLnStrtDtCapt; ProdOrderRtngLnStrtDtCaptLbl)
                {
                }
                column(ProdOrdRtngLnEndDatCapt; ProdOrdRtngLnEndDatCaptLbl)
                {
                }
                column(ProdOrdRtngLnExpcCapNdCpt; ProdOrdRtngLnExpcCapNdCptLbl)
                {
                }
                column(PrecalcTimesCaption; PrecalcTimesCaptionLbl)
                {
                }
                column(ProdOrderSourceNoCapt; ProdOrderSourceNoCaptLbl)
                {
                }
                column(OutputCaption; OutputCaptionLbl)
                {
                }
                column(ScrapCaption; ScrapCaptionLbl)
                {
                }
                column(DateCaption; DateCaptionLbl)
                {
                }
                column(ByCaption; ByCaptionLbl)
                {
                }
                column(EmptyStringCaption; EmptyStringCaptionLbl)
                {
                }
                column(ColorisCaption; ColorisCaptionLbl)
                {
                }
                dataitem("Production BOM Line"; "Production BOM Line")
                {
                    column(LineNo_ProdOrderComp; "Line No.")
                    {
                    }
                    column(Description_ProdOrderComp; Description)
                    {
                    }
                    column(Description2_ProdOrderComp; "Description 2")
                    {
                    }
                    column(CodeSsRub_ProdOrderComp; "Code sous rubrique")
                    {
                    }
                    column(LibSsRub_ProdOrderComp; LibSousRubrique)
                    {
                    }
                    column(EmportePiece_ProdOrderComp; "Emporte piece")
                    {
                    }
                    column(NbCC_ProdOrderComp; "Nombre CC")
                    {
                    }
                    column(NbSM_ProdOrderComp; "Nombre SM")
                    {
                    }
                    column(Quantity_ProdOrderComp; "Quantity per")
                    {
                    }
                    column(ExpectedQty_ProdOrderComp; "Production Order".Quantity * "Quantity per")
                    {
                        DecimalPlaces = 0 : 3;
                    }
                    column(OrderNo_ProdOrderComp; "Production Order"."No.")
                    {
                    }
                    column(Dimension_ProdOrderComp; Dimension)
                    {
                    }
                    column(Nombre_ProdOrderComp; Nombre)
                    {
                    }
                    column(DescriptionCaption; DescriptionCaptionLbl)
                    {
                    }
                    column(Description2Caption; Description2CaptionLbl)
                    {
                    }
                    column(CodeSsRubCaption; CodeSsRubCaptionLbl)
                    {
                    }
                    column(EmportePieceCaption; EmportePieceCaptionLbl)
                    {
                    }
                    column(NombreCCCaption; NombreCCCaptionLbl)
                    {
                    }
                    column(NombreSMCaption; NombreSMCaptionLbl)
                    {
                    }
                    column(QtyCaption; QtyCaptionLbl)
                    {
                    }
                    column(ExpectedQtyCaption; ExpectedQtyCaptionLbl)
                    {
                    }
                    column(DimensionCaption; DimensionCaptionLbl)
                    {
                    }
                    column(NombreCaption; NombreCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        LParam: Record "VN Generals Parameters";
                    begin

                        IF LParam.GET('PROD_SRUB', "Production BOM Line"."Code sous rubrique") THEN
                            LibSousRubrique := LParam."Long Description 1"
                        ELSE
                            LibSousRubrique := "Production BOM Line"."Code sous rubrique";
                    end;

                    trigger OnPreDataItem()
                    begin
                        SETRANGE("Production BOM No.", RecItem."Production BOM No.");
                        SETRANGE("Routing Link Code", "Prod. Order Routing Line"."Routing Link Code");
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    WorkCenter: Record "Work Center";
                    CalendarMgt: Codeunit "Shop Calendar Management";
                begin
                    WorkCenter.GET("Work Center No.");
                    CapacityUoM := WorkCenter."Unit of Measure Code";
                    "Expected Capacity Need" := "Expected Capacity Need" / CalendarMgt.TimeFactor(CapacityUoM);
                end;

                trigger OnPreDataItem()
                begin
                    SETRANGE(Status, "Production Order".Status);
                    SETRANGE("Prod. Order No.", "Production Order"."No.");
                end;
            }

            trigger OnAfterGetRecord()
            var
                ProdOrderRoutingLine: Record "Prod. Order Routing Line";
            begin
                ProdOrderRoutingLine.SETRANGE(Status, Status);
                ProdOrderRoutingLine.SETRANGE("Prod. Order No.", "No.");
                IF NOT ProdOrderRoutingLine.FINDFIRST() THEN
                    CurrReport.SKIP();

                IF "Production Order"."Source No." = '' THEN
                    RecItem.INIT()
                ELSE
                    RecItem.GET("Production Order"."Source No.");
            end;

            trigger OnPreDataItem()
            begin
                ProdOrderFilter := GETFILTERS;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ProdOrderFilter: Text;
        CapacityUoM: Code[10];
        CurrReportPageNoCaptionLbl: Label 'Page';
        ProdOrderJobCardCaptionLbl: Label 'Prod. Order - Job Card';
        ProdOrderRtngLnStrtDtCaptLbl: Label 'Starting Date';
        ProdOrdRtngLnEndDatCaptLbl: Label 'Ending Date';
        ProdOrdRtngLnExpcCapNdCptLbl: Label 'Time Needed';
        PrecalcTimesCaptionLbl: Label 'Precalc. Times';
        ProdOrderSourceNoCaptLbl: Label 'Item No.';
        OutputCaptionLbl: Label 'Output';
        ScrapCaptionLbl: Label 'Scrap';
        DateCaptionLbl: Label 'Date';
        ByCaptionLbl: Label 'By';
        EmptyStringCaptionLbl: Label '___________';
        MaterialRequirementsCaptLbl: Label 'Material Requirements';
        DescriptionCaptionLbl: Label 'Description';
        Description2CaptionLbl: Label 'Description 2';
        CodeSsRubCaptionLbl: Label 'Sous rubrique';
        EmportePieceCaptionLbl: Label 'Emporte pièce';
        NombreCCCaptionLbl: Label 'CC';
        NombreSMCaptionLbl: Label 'SM';
        QtyCaptionLbl: Label 'Quantité';
        ExpectedQtyCaptionLbl: Label 'Besoin';
        ColorisCaptionLbl: Label 'Coloris';
        RecItem: Record Item;
        DimensionCaptionLbl: Label 'Dimension';
        NombreCaptionLbl: Label 'Nombre';
        LibSousRubrique: Text[40];
        CdeClient_ProdOrderCaptionLbl: Label 'Cde Client / Programme :';
}

