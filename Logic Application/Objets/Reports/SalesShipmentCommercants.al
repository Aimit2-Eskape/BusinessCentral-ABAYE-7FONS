report 50007 "Sales - Shipment - Commercants"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Sales - Shipment - Commercants.rdlc';
    Caption = 'Sales - Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed", "Posting Date";
            RequestFilterHeading = 'Posted Sales Shipment';
            column(No_SalesShptHeader; "No.")
            {
            }
            column(PageCaption; DocumentCaption)
            {
            }
            column(PageNo; PageCaptionCap)
            {
            }
            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; Integer)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(TextPied; SalesSetup."Texte Pied BL Commerçants")
                    {
                    }
                    column(CompanyInfo2Picture; CompanyInfo2.Picture)
                    {
                    }
                    column(CompanyInfo1Picture; CompanyInfo1.Picture)
                    {
                    }
                    column(CompanyInfo3Picture; CompanyInfo3.Picture)
                    {
                    }
                    column(SalesShptCopyText; STRSUBSTNO(Text002, CopyText))
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEmail; CompanyInfo."E-Mail")
                    {
                    }
                    column(CompanyInfoFaxNo; CompanyInfo."Fax No.")
                    {
                    }
                    column(CompanyInfoVATRegtnNo; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                    {
                    }
                    column(CompanyInfoBankName; CompanyInfo."Bank Name")
                    {
                    }
                    column(CompanyInfoBankAccountNo; CompanyInfo."Bank Account No.")
                    {
                    }
                    column(SelltoCustNo_SalesShptHeader; "Sales Shipment Header"."Sell-to Customer No.")
                    {
                    }
                    column(DocDate_SalesShptHeader; FORMAT("Sales Shipment Header"."Document Date", 0, 4))
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Name)
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_SalesShptHeader; "Sales Shipment Header"."Your Reference")
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(ShptDate_SalesShptHeader; FORMAT("Sales Shipment Header"."Shipment Date"))
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(ItemTrackingAppendixCaption; ItemTrackingAppendixCaptionLbl)
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
                    {
                    }
                    column(FaxNoCaption; FaxNoCaptionLbl)
                    {
                    }
                    column(VATRegNoCaption; VATRegNoCaptionLbl)
                    {
                    }
                    column(GiroNoCaption; GiroNoCaptionLbl)
                    {
                    }
                    column(BankNameCaption; BankNameCaptionLbl)
                    {
                    }
                    column(BankAccNoCaption; BankAccNoCaptionLbl)
                    {
                    }
                    column(ShipmentNoCaption; ShipmentNoCaptionLbl)
                    {
                    }
                    column(ShipmentDateCaption; ShipmentDateCaptionLbl)
                    {
                    }
                    column(HomePageCaption; HomePageCaptionLbl)
                    {
                    }
                    column(EmailCaption; EmailCaptionLbl)
                    {
                    }
                    column(GSMCaption; GSMLbl)
                    {
                    }
                    column(DocumentDateCaption; DocumentDateCaptionLbl)
                    {
                    }
                    column(SelltoCustNo_SalesShptHeaderCaption; "Sales Shipment Header".FIELDCAPTION("Sell-to Customer No."))
                    {
                    }
                    column(NoDocExterne; "Sales Shipment Header"."External Document No.")
                    {
                    }
                    column(NumCommande; "Sales Shipment Header"."Order No.")
                    {
                    }
                    column(ShippingAgentName; ShippingAgent.Name)
                    {
                    }
                    column(ShippingAgentCaption; ShippingAgentText)
                    {
                    }
                    column(CustAddr1; CustAddr[1])
                    {
                    }
                    column(CustAddr2; CustAddr[2])
                    {
                    }
                    column(CustAddr3; CustAddr[3])
                    {
                    }
                    column(CustAddr4; CustAddr[4])
                    {
                    }
                    column(CustAddr5; CustAddr[5])
                    {
                    }
                    column(CustAddr6; CustAddr[6])
                    {
                    }
                    column(CustAddr7; CustAddr[7])
                    {
                    }
                    column(CustAddr8; CustAddr[8])
                    {
                    }
                    column(SellToAddr1; SellToAddr[1])
                    {
                    }
                    column(SellToAddr2; SellToAddr[2])
                    {
                    }
                    column(SellToAddr3; SellToAddr[3])
                    {
                    }
                    column(SellToAddr4; SellToAddr[4])
                    {
                    }
                    column(SellToAddr5; SellToAddr[5])
                    {
                    }
                    column(SellToAddr6; SellToAddr[6])
                    {
                    }
                    column(SellToAddr7; SellToAddr[7])
                    {
                    }
                    column(SellToAddr8; SellToAddr[8])
                    {
                    }
                    column(CustomerPhoneNo; RecCustomer."Phone No.")
                    {
                    }
                    column(CustomerFaxNo; RecCustomer."Fax No.")
                    {
                    }
                    column(GSMNo; "Sales Shipment Header"."Ship-to GSM No.")
                    {
                    }
                    column(InstructionLivraison; "Sales Shipment Header"."Shipping Instructions")
                    {
                    }
                    column(NbColis; "Sales Shipment Header"."Handling Unit Quantity")
                    {
                    }
                    column(PoidsBrut; FORMAT("Sales Shipment Header"."True Weight") + ' kg')
                    {
                    }
                    column(NbPalettes; 0)
                    {
                    }
                    column(AfficherTexteCentrale; "Sales Shipment Header"."Afficher Texte Centrale")
                    {
                    }
                    column(NoSerieSpecialCaption; NoSerieSpecialCaptionLbl)
                    {
                    }
                    column(DateEnlevement; FORMAT("Sales Shipment Header"."Date départ", 0, 4))
                    {
                    }
                    column("DateLivrDemandée"; DateLivrDemandée)
                    {
                    }
                    column(Colisage; ListeColisage)
                    {
                    }
                    column(JointBl; "Sales Shipment Header"."Joint Au Bl")
                    {
                    }
                    dataitem(DimensionLoop1; Integer)
                    {
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(HeaderDimensionsCaption; HeaderDimensionsCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN BEGIN
                                IF NOT DimSetEntry1.FINDSET() then
                                    CurrReport.BREAK();
                            END ELSE
                                IF NOT Continue THEN
                                    CurrReport.BREAK();

                            CLEAR(DimText);
                            Continue := FALSE;
                            REPEAT
                                OldDimText := DimText;
                                IF DimText = '' THEN
                                    DimText := STRSUBSTNO('%1 - %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                ELSE
                                    DimText :=
                                      STRSUBSTNO(
                                        '%1; %2 - %3', DimText,
                                        DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code");
                                IF STRLEN(DimText) > MAXSTRLEN(OldDimText) THEN BEGIN
                                    DimText := OldDimText;
                                    Continue := TRUE;
                                    EXIT;
                                END;
                            UNTIL DimSetEntry1.NEXT() = 0;
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowInternalInfo THEN
                                CurrReport.BREAK();
                        end;
                    }
                    dataitem("Sales Shipment Line"; "Sales Shipment Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING("Document No.", "Line No.")
                                            WHERE("Type Produit" = FILTER(<> "Don"));
                        column(Description_SalesShptLine; Description)
                        {
                        }
                        column(Description2_SalesShptLine; "Description 2")
                        {
                        }
                        column(ShowInternalInfo; ShowInternalInfo)
                        {
                        }
                        column(ShowCorrectionLines; ShowCorrectionLines)
                        {
                        }
                        column(Type_SalesShptLine; FORMAT(Type, 0, 2))
                        {
                        }
                        column(AsmHeaderExists; AsmHeaderExists)
                        {
                        }
                        column(DocumentNo_SalesShptLine; "Document No.")
                        {
                        }
                        column(LinNo; LinNo)
                        {
                        }
                        column(Qty_SalesShptLine; Quantity)
                        {
                        }
                        column(QtyLot_SalesShptLine; "Sales Shipment Line".GetInfoLot('QTE'))
                        {
                        }
                        column(UOM_SalesShptLine; "Unit of Measure")
                        {
                        }
                        column(No_SalesShptLine; ItemNo)
                        {
                        }
                        column(LineNo_SalesShptLine; "Line No.")
                        {
                        }
                        column(Description_SalesShptLineCaption; FIELDCAPTION(Description))
                        {
                        }
                        column(Description2_SalesShptLineCaption; FIELDCAPTION("Description 2"))
                        {
                        }
                        column(Qty_SalesShptLineCaption; FIELDCAPTION(Quantity))
                        {
                        }
                        column(UOM_SalesShptLineCaption; FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(No_SalesShptLineCaption; NoSalesShptLineCaptionLbl)
                        {
                        }
                        column(LineNo_SalesShptLineCaption; LineNoSalesShptLineCaptionLbl)
                        {
                        }
                        column(GenCode_SalesShptLine; Gencod)
                        {
                        }
                        column(DLUO_SalesShptLine; "Sales Shipment Line".GetInfoLot('DLUO'))
                        {
                        }
                        column(Lot_SalesShptLine; "Sales Shipment Line".GetInfoLot('LOT'))
                        {
                        }
                        column(QtyUoM_SalesShptLine; Conditionnement)
                        {
                        }
                        column(QtyColis; NbColisTheoligne)
                        {
                        }
                        column(QtyLotColis; "Sales Shipment Line".GetInfoLot('CARTON'))
                        {
                        }
                        column(GencodCaption; FIELDCAPTION(Gencod))
                        {
                        }
                        column(CodeBarreEan13Image; CodeBarreEan13)
                        {
                        }
                        column(CodeBarreEan13; txtEan13)
                        {
                        }
                        column(PxNet_SalesShptLineCaption; PxNetSalesShptLineCaption)
                        {
                        }
                        column(PrixUnitaireNet; "Sales Shipment Line"."Net Unit Price")
                        {
                        }
                        dataitem(SalesCommentLine; "Sales Comment Line")
                        {
                            DataItemLink = "No." = FIELD("Document No."),
                                           "Document Line No." = FIELD("Line No.");
                            DataItemLinkReference = "Sales Shipment Line";
                            DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                                WHERE("Document Type" = CONST(Shipment),
                                                      "Print Shipment" = CONST(true),
                                                      "Document Line No." = FILTER(<> 0));
                            column(CommentLine_SalesCommentLine; Comment)
                            {
                            }
                        }
                        dataitem(DimensionLoop2; Integer)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText1; DimText)
                            {
                            }
                            column(LineDimensionsCaption; LineDimensionsCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN BEGIN
                                    IF NOT DimSetEntry2.FINDSET() then
                                        CurrReport.BREAK();
                                END ELSE
                                    IF NOT Continue THEN
                                        CurrReport.BREAK();

                                CLEAR(DimText);
                                Continue := FALSE;
                                REPEAT
                                    OldDimText := DimText;
                                    IF DimText = '' THEN
                                        DimText := STRSUBSTNO('%1 - %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    ELSE
                                        DimText :=
                                          STRSUBSTNO(
                                            '%1; %2 - %3', DimText,
                                            DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code");
                                    IF STRLEN(DimText) > MAXSTRLEN(OldDimText) THEN BEGIN
                                        DimText := OldDimText;
                                        Continue := TRUE;
                                        EXIT;
                                    END;
                                UNTIL DimSetEntry2.NEXT() = 0;
                            end;

                            trigger OnPreDataItem()
                            begin
                                IF NOT ShowInternalInfo THEN
                                    CurrReport.BREAK();
                            end;
                        }
                        dataitem(DisplayAsmInfo; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            column(PostedAsmLineItemNo; BlanksForIndent() + PostedAsmLine."No.")
                            {
                            }
                            column(PostedAsmLineDescription; BlanksForIndent() + PostedAsmLine.Description)
                            {
                            }
                            column(PostedAsmLineQuantity; PostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(PostedAsmLineUOMCode; GetUnitOfMeasureDescr(PostedAsmLine."Unit of Measure Code"))
                            {
                                // DecimalPlaces = 0 : 5;
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN
                                    PostedAsmLine.FINDSET
                                ELSE
                                    PostedAsmLine.NEXT();
                            end;

                            trigger OnPreDataItem()
                            begin
                                IF NOT DisplayAssemblyInformation THEN
                                    CurrReport.BREAK();
                                IF NOT AsmHeaderExists THEN
                                    CurrReport.BREAK();

                                PostedAsmLine.SETRANGE("Document No.", PostedAsmHeader."No.");
                                SETRANGE(Number, 1, PostedAsmLine.COUNT);
                            end;
                        }

                        trigger OnAfterGetRecord()
                        var
                            RecItem: Record Item;
                        begin
                            LinNo := "Line No.";// / 10000;
                            IF NOT ShowCorrectionLines AND Correction THEN
                                CurrReport.SKIP();

                            // ESKVN1.0 => Gestion de l'impression des commentaires
                            IF "Sales Shipment Line".Type = "Sales Shipment Line".Type::" " THEN BEGIN
                                IF NOT "Sales Shipment Line"."Print Shipment" THEN
                                    CurrReport.SKIP();
                            END;
                            // FIN ESKVN1.0


                            IF (Quantity = 0)
                            AND ("Sales Shipment Line".Type <> "Sales Shipment Line".Type::" ")
                            THEN
                                CurrReport.SKIP();  // AD Le 17-12-2014 => Pas le lignes vides

                            DimSetEntry2.SETRANGE("Dimension Set ID", "Dimension Set ID");
                            IF DisplayAssemblyInformation THEN
                                AsmHeaderExists := AsmToShipmentExists(PostedAsmHeader);

                            CLEAR(RecItem);
                            CLEAR(txtEan13);
                            CLEAR(CodeBarreEan13);
                            CLEAR(CodeBarreEan13Compo);
                            CLEAR(txtEan13Compo);

                            NbColisTheoligne := 0;
                            Conditionnement := 0;
                            IF "Sales Shipment Line".Type = "Sales Shipment Line".Type::Item THEN BEGIN
                                RecItem.GET("Sales Shipment Line"."No.");
                                Conditionnement := RecItem."Sales multiple";
                                IF Conditionnement = 0 THEN Conditionnement := 1;
                                NbColisTheoligne := ROUND("Sales Shipment Line".Quantity / Conditionnement, 1, '>');
                            END;

                            ItemNo := "No.";
                            IF (STRLEN(ItemNo) = 7) THEN
                                ItemNo := COPYSTR(ItemNo, 3, STRLEN(ItemNo) - 2);

                            /*
                            txtEan13 := Gencod;
                            IF (txtEan13 <> '') THEN
                              cduBarcodeMgt.EncodeEAN13(COPYSTR(txtEan13,1,12),1,FALSE,CodeBarreEan13);
                            CodeBarreEan13 := GenerateBarcode(COPYSTR(txtEan13,1,12));

                            */

                        end;

                        trigger OnPostDataItem()
                        begin

                            // Item Tracking:
                            if ShowLotSN then begin
                                ItemTrackingDocMgt.SetRetrieveAsmItemTracking(true);
                                TrackingSpecCount :=
                                  ItemTrackingDocMgt.RetrieveDocumentItemTracking(
                                      TrackingSpecBuffer, "Sales Shipment Header"."No.", DATABASE::"Sales Shipment Header", 0);
                                ItemTrackingDocMgt.SetRetrieveAsmItemTracking(false);
                            end;

                        end;



                        trigger OnPreDataItem()
                        begin
                            MoreLines := FIND('+');
                            WHILE MoreLines AND (Description = '') AND ("No." = '') AND (Quantity = 0) DO
                                MoreLines := NEXT(-1) <> 0;
                            IF NOT MoreLines THEN
                                CurrReport.BREAK();
                            SETRANGE("Line No.", 0, "Line No.");
                        end;
                    }
                    dataitem("Sales Comment Line"; "Sales Comment Line")
                    {
                        DataItemLink = "No." = FIELD("No.");
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                            WHERE("Document Type" = CONST(Shipment),
                                                  "Print Shipment" = CONST(true),
                                                  "Document Line No." = CONST(0));
                        column(Comment_SalesCommentLine; "Sales Comment Line".Comment)
                        {
                        }
                    }
                    dataitem("<Sales Comment Line Pied Page>"; "Sales Comment Line")
                    {
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                            WHERE("Document Type" = CONST("Pied de page"),
                                                  "Print Shipment" = CONST(true),
                                                  "Document Line No." = CONST(0),
                                                  "V.P.C." = CONST(False));
                        column(Comment_SalesCommentLine_PiedPage; Comment)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            SETFILTER("Date début", '..%1', TODAY);
                            SETFILTER("Date fin", '%1..', TODAY);
                        end;
                    }
                    dataitem("Shipement Packaging"; "Shipement Packaging")
                    {
                        DataItemLink = "Sales Shipment No." = FIELD("No.");
                        DataItemLinkReference = "Sales Shipment Header";
                        column(Qte_Packaging; Qte)
                        {
                        }
                        column(PackagingName_Packaging; PackagingName)
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                            GeneralParameters: Record "VN Generals Parameters";
                        begin

                            GeneralParameters.INIT();
                            GeneralParameters.SETRANGE(Code, "Packaging Code");
                            GeneralParameters.SETRANGE(Type, 'EMBALLAGE');
                            IF GeneralParameters.FINDFIRST() THEN
                                PackagingName := GeneralParameters."Short Description"
                            ELSE
                                PackagingName := '?';
                            //"VN Generals Parameters".Code WHERE (Type=CONST(EMBALLAGE))
                        end;
                    }
                    dataitem(Total; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                    }
                    dataitem(Total2; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = CONST(1));
                        column(BilltoCustNo_SalesShptHeader; "Sales Shipment Header"."Bill-to Customer No.")
                        {
                        }
                        column(BilltoAddressCaption; BilltoAddressCaptionLbl)
                        {
                        }
                        column(BilltoCustNo_SalesShptHeaderCaption; "Sales Shipment Header".FIELDCAPTION("Bill-to Customer No."))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowCustAddr THEN
                                CurrReport.BREAK();
                        end;
                    }
                    dataitem(ItemTrackingLine; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(TrackingSpecBufferNo; TrackingSpecBuffer."Item No.")
                        {
                        }
                        column(TrackingSpecBufferDesc; TrackingSpecBuffer.Description)
                        {
                        }
                        column(TrackingSpecBufferLotNo; TrackingSpecBuffer."Lot No.")
                        {
                        }
                        column(TrackingSpecBufferSerNo; TrackingSpecBuffer."Serial No.")
                        {
                        }
                        column(TrackingSpecBufferQty; TrackingSpecBuffer."Quantity (Base)")
                        {
                        }
                        column(ShowTotal; ShowTotal)
                        {
                        }
                        column(ShowGroup; ShowGroup)
                        {
                        }
                        column(QuantityCaption; QuantityCaptionLbl)
                        {
                        }
                        column(SerialNoCaption; SerialNoCaptionLbl)
                        {
                        }
                        column(LotNoCaption; LotNoCaptionLbl)
                        {
                        }
                        column(DescriptionCaption; DescriptionCaptionLbl)
                        {
                        }
                        column(NoCaption; NoCaptionLbl)
                        {
                        }
                        dataitem(TotalItemTracking; Integer)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = CONST(1));
                            column(Quantity1; TotalQty)
                            {
                            }
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF Number = 1 THEN
                                TrackingSpecBuffer.FINDSET
                            ELSE
                                TrackingSpecBuffer.NEXT();

                            ShowTotal := FALSE;
                            IF ItemTrackingAppendix.IsStartNewGroup(TrackingSpecBuffer) THEN
                                ShowTotal := TRUE;

                            ShowGroup := FALSE;
                            IF (TrackingSpecBuffer."Source Ref. No." <> OldRefNo) OR
                               (TrackingSpecBuffer."Item No." <> OldNo)
                            THEN BEGIN
                                OldRefNo := TrackingSpecBuffer."Source Ref. No.";
                                OldNo := TrackingSpecBuffer."Item No.";
                                TotalQty := 0;
                            END ELSE
                                ShowGroup := TRUE;
                            TotalQty += TrackingSpecBuffer."Quantity (Base)";
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF TrackingSpecCount = 0 THEN
                                CurrReport.BREAK();

                            SETRANGE(Number, 1, TrackingSpecCount);
                            TrackingSpecBuffer.SETCURRENTKEY("Source ID", "Source Type", "Source Subtype", "Source Batch Name",
                              "Source Prod. Order Line", "Source Ref. No.");
                        end;
                    }
                    dataitem(TexteCentrale; "Comment Line")
                    {
                        DataItemLinkReference = "Sales Shipment Header";
                        DataItemTableView = SORTING("Table Name", "No.", "Line No.")
                                            WHERE("Table Name" = CONST(Centrale),
                                                  "Print Shipment" = CONST(true));
                        column(CentraCode_TexteCentrale; RecCustomer."Centrale Code")
                        {
                        }
                        column(Comment_TexteCentrale; TexteCentrale.Comment)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            CLEAR(RecCustomer);
                            IF RecCustomer.GET("Sales Shipment Header"."Sell-to Customer No.") THEN BEGIN
                                SETRANGE("No.", RecCustomer."Centrale Code");
                            END ELSE BEGIN
                                CurrReport.BREAK();
                            END;
                        end;
                    }

                    trigger OnPreDataItem()
                    begin
                        // Item Tracking:
                        IF ShowLotSN THEN BEGIN
                            TrackingSpecCount := 0;
                            OldRefNo := 0;
                            ShowGroup := FALSE;
                        END;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := Text001;
                        OutputNo += 1;
                    END;
                    TotalQty := 0;           // Item Tracking
                    NombreDeLigneImprimer := 0;
                end;

                trigger OnPostDataItem()
                begin
                    IF NOT CurrReport.PREVIEW THEN
                        ShptCountPrinted.RUN("Sales Shipment Header");
                end;

                trigger OnPreDataItem()
                var
                    LCust: Record Customer;
                begin
                    // AD Le 19-12-2014 => SAVEBAG
                    IF "Sales Shipment Header"."No. Printed" = 0 THEN BEGIN
                        //LCust.GET("Sales Shipment Header"."Sell-to Customer No.");
                        NoOfLoops := 2 + ABS(NoOfCopies);
                        NoOfLoops := 1 + "Sales Shipment Header"."Handling Unit Quantity" + ABS(NoOfCopies); // AD Le 11-07-2016 => 7FONS
                    END
                    ELSE
                        // FIN AD Le 19-12-2014
                        NoOfLoops := 1 + ABS(NoOfCopies);

                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                LShipPack: Record "Shipement Packaging";
                LParam: Record "VN Generals Parameters";
            begin
                CurrReport.LANGUAGE := GLanguage.GetLanguageID("Language Code");
                //CLEAR(RecLogo);
                //RecLogo.SETRANGE(Code,"Code Logo Impression");
                //IF RecLogo.FINDFIRST() THEN
                // RecLogo.CALCFIELDS(Logo);

                // IF managementCompany.CodeSociétéEnCours <> '' THEN BEGIN
                //     RecSocNavi.GET(managementCompany.CodeSociétéEnCours);
                //     IF "Imprimer Logo société" THEN
                //         RecSocNavi.CALCFIELDS(Picture);
                // END;


                IF RespCenter.GET("Responsibility Center") THEN BEGIN
                    FormatAddr.RespCenter(CompanyAddr, RespCenter);
                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                END ELSE
                    FormatAddr.Company(CompanyAddr, CompanyInfo);

                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                IF "Salesperson Code" = '' THEN BEGIN
                    SalesPurchPerson.INIT();
                    SalesPersonText := '';
                END ELSE BEGIN
                    SalesPurchPerson.GET("Salesperson Code");
                    SalesPersonText := Text000;
                END;
                IF "Your Reference" = '' THEN
                    ReferenceText := ''
                ELSE
                    ReferenceText := FIELDCAPTION("Your Reference");
                FormatAddr.SalesShptShipTo(ShipToAddr, "Sales Shipment Header");

                FormatAddr.SalesShptBillTo(CustAddr, CustAddr, "Sales Shipment Header");
                ShowCustAddr := "Bill-to Customer No." <> "Sell-to Customer No.";
                FOR i := 1 TO ARRAYLEN(CustAddr) DO
                    IF CustAddr[i] <> ShipToAddr[i] THEN
                        ShowCustAddr := TRUE;

                // adresse de facturation
                FormatAddr.SalesShptSellTo(SellToAddr, "Sales Shipment Header");

                IF LogInteraction THEN
                    IF NOT CurrReport.PREVIEW THEN
                        SegManagement.LogDocument(
                          5, "No.", 0, 0, DATABASE::Customer, "Sell-to Customer No.", "Salesperson Code",
                          "Campaign No.", "Posting Description", '');

                // Le transporteur
                IF "Shipping Agent Code" = '' THEN BEGIN
                    ShippingAgent.INIT();
                    ShippingAgentText := '';
                END ELSE BEGIN
                    ShippingAgent.GET("Shipping Agent Code");
                    ShippingAgentText := Text003;
                END;

                SalesShptLine.RESET();
                SalesShptLine.SETRANGE("Document No.", "No.");

                IF SalesShptLine.FIND('-') THEN
                    REPEAT
                        LineQty := LineQty + SalesShptLine.Quantity;
                        TotalNetWeight := TotalNetWeight + (SalesShptLine.Quantity * SalesShptLine."Net Weight");
                        TotalGrossWeight := TotalGrossWeight + (SalesShptLine.Quantity * SalesShptLine."Gross Weight");
                        TotalVolume := TotalVolume + (SalesShptLine.Quantity * SalesShptLine."Unit Volume");
                        IF SalesShptLine."Units per Parcel" > 0 THEN
                            TotalParcels := TotalParcels + ROUND(SalesShptLine.Quantity / SalesShptLine."Units per Parcel", 1, '>');
                    UNTIL SalesShptLine.NEXT() = 0;

                // AD Le 21-12-2015 =>
                IF "Sales Shipment Header"."Requested Delivery Date" <> 0D THEN
                    DateLivrDemandée := FORMAT("Sales Shipment Header"."Requested Delivery Date", 0, 4)
                ELSE
                    DateLivrDemandée := ESK001;

                // GR Le 27-04-2016
                CLEAR(RecCustomer);
                IF RecCustomer.GET("Sales Shipment Header"."Sell-to Customer No.") THEN;

                // AD Le 02-05-2016
                CLEAR(LShipPack);
                ListeColisage := '';
                LShipPack.SETRANGE("Shipment no", "Sales Shipment Header"."No.");
                IF LShipPack.FINDSET(FALSE) THEN
                    REPEAT
                        LParam.GET('EMBALLAGE', LShipPack."Packaging Code");
                        IF ListeColisage <> '' THEN ListeColisage += ' - ';
                        ListeColisage += FORMAT(LShipPack.Qte) + ' ' + LParam."Long Description 1";
                    UNTIL LShipPack.NEXT() = 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NoOfCopies; NoOfCopies)
                    {
                        Caption = 'No. of Copies';
                        ApplicationArea = All;
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        Caption = 'Show Internal Information';
                        ApplicationArea = All;
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                        ApplicationArea = All;
                    }
                    field("Show Correction Lines"; ShowCorrectionLines)
                    {
                        Caption = 'Show Correction Lines';
                        ApplicationArea = All;
                    }
                    field(ShowLotSN; ShowLotSN)
                    {
                        Caption = 'Show Serial/Lot Number Appendix';
                        ApplicationArea = All;
                    }
                    field(DisplayAsmInfo; DisplayAssemblyInformation)
                    {
                        Caption = 'Show Assembly Components';
                        ApplicationArea = All;
                    }
                    field("Imprimer Logo société"; "Imprimer Logo société")
                    {
                        Caption = 'Imprimer Logo société';
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            LogInteractionEnable := TRUE;
        end;

        trigger OnOpenPage()
        begin
            InitLogInteraction;
            LogInteractionEnable := LogInteraction;
            "Imprimer Logo société" := TRUE;
        end;
    }

    labels
    {
        NoCommande = 'N° de commande';
        VotreRef = 'Votre Référence';
        NoClient = 'N° client';
        SellToAddrCaption = 'Adresse du donneur d''ordre';
        BillToAddrCaption = 'Adresse de facturation';
        NbColisCaption = 'Nb Unité manut.';
        PoidsBrutCaption = 'Poids brut';
        NbPaletteCaption = 'Nb palettes';
        QtyTotalCaption = 'Qté UVC';
        DateLivraisonCaption = 'Date livraison';
        DateEnlevementCaption = 'Date Enlèvement';
        DLUOCaption = 'DLUO';
        LotCaption = 'Lot';
        QtyUoMCaption = 'UVC Par carton';
        QtyCaption = 'Nb. de cartons';
    }

    trigger OnInitReport()
    begin
        CompanyInfo.GET();
        SalesSetup.GET();



        CASE SalesSetup."Logo Position on Documents" OF
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                BEGIN
                    CompanyInfo3.GET();
                    CompanyInfo3.CALCFIELDS(Picture);
                END;
            SalesSetup."Logo Position on Documents"::Center:
                BEGIN
                    CompanyInfo1.GET();
                    CompanyInfo1.CALCFIELDS(Picture);
                END;
            SalesSetup."Logo Position on Documents"::Right:
                BEGIN
                    CompanyInfo2.GET();
                    CompanyInfo2.CALCFIELDS(Picture);
                END;
        END;

        CompanyInfo1.GET();
        CompanyInfo1.CALCFIELDS(Picture);

        "Imprimer Logo société" := TRUE;
    end;

    trigger OnPreReport()
    begin
        IF NOT CurrReport.USEREQUESTPAGE THEN
            InitLogInteraction;
        AsmHeaderExists := FALSE;
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'COPY';
        Text002: Label 'Sales - Shipment%1';
        SalesPurchPerson: Record "Salesperson/Purchaser";
        ShippingAgent: Record "Shipping Agent";
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        GLanguage: Codeunit Language;
        TrackingSpecBuffer: Record "Tracking Specification" temporary;
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        ShptCountPrinted: Codeunit "Sales Shpt.-Printed";
        SegManagement: Codeunit SegManagement;
        ItemTrackingDocMgt: Codeunit "Item Tracking Doc. Management";
        RespCenter: Record "Responsibility Center";
        ItemTrackingAppendix: Report 6521;
        CustAddr: array[8] of Text[50];
        SellToAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        SalesPersonText: Text[20];
        ReferenceText: Text[80];
        ShippingAgentText: Text[80];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        OutputNo: Integer;
        NoOfLoops: Integer;
        TrackingSpecCount: Integer;
        OldRefNo: Integer;
        OldNo: Code[20];
        CopyText: Text[30];
        ShowCustAddr: Boolean;
        i: Integer;
        FormatAddr: Codeunit "Format Address";
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        ShowCorrectionLines: Boolean;
        ShowLotSN: Boolean;
        ShowTotal: Boolean;
        ShowGroup: Boolean;
        TotalQty: Decimal;


        LogInteractionEnable: Boolean;
        DisplayAssemblyInformation: Boolean;
        AsmHeaderExists: Boolean;
        LinNo: Integer;
        Text003: Label 'Transporteur';
        ItemTrackingAppendixCaptionLbl: Label 'Item Tracking - Appendix';
        PhoneNoCaptionLbl: Label 'Phone No.';
        FaxNoCaptionLbl: Label 'Notre N° fax';
        VATRegNoCaptionLbl: Label 'VAT Reg. No.';
        GiroNoCaptionLbl: Label 'Giro No.';
        BankNameCaptionLbl: Label 'Bank';
        BankAccNoCaptionLbl: Label 'Account No.';
        ShipmentNoCaptionLbl: Label 'Shipment No.';
        ShipmentDateCaptionLbl: Label 'Shipment Date';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'E-Mail';
        DocumentDateCaptionLbl: Label 'Document Date';
        HeaderDimensionsCaptionLbl: Label 'Header Dimensions';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        BilltoAddressCaptionLbl: Label 'Bill-to Address';
        QuantityCaptionLbl: Label 'Quantity';
        SerialNoCaptionLbl: Label 'Serial No.';
        LotNoCaptionLbl: Label 'Lot No.';
        DescriptionCaptionLbl: Label 'Description';
        NoCaptionLbl: Label 'No.';
        PageCaptionCap: Label 'Page %1 of %2';
        NombredelignepossibleparPage: Integer;
        NombreDeLigneImprimer: Integer;
        NombredelignepossibleparPagePleine: Integer;
        // managementCompany: Codeunit ManagementCompany;
        // RecSocNavi: Record "NAViNégoce : Company";
        "Imprimer Logo société": Boolean;
        SalesShptLine: Record "Sales Shipment Line";
        LineQty: Decimal;
        TotalNetWeight: Decimal;
        TotalGrossWeight: Decimal;
        TotalVolume: Decimal;
        TotalParcels: Decimal;
        TotalGrossWeightCaptionLbl: Label 'Poids brut';
        LineQtyCaptionLbl: Label 'Quantité';
        // cduBarcodeMgt: Codeunit "Barcode Mgt.";
        CodeBarreEan13: Text[250];
        txtEan13: Text[13];
        NoSalesShptLineCaptionLbl: Label 'Réf.';
        LineNoSalesShptLineCaptionLbl: Label 'N°';
        CodeBarreEan13Compo: array[5] of Text[250];
        txtEan13Compo: array[5] of Text[13];
        ItemNo: Code[20];
        RecCustomer: Record Customer;
        NoSerieSpecialCaptionLbl: Label 'SERIE';
        TextBio: Label '*Bio : Produits issus de l''agriculture biologique certifiés par FR-BIO-01 (Ecocert SAS F-32600 L''ISLE JOURDAIN)';
        "DateLivrDemandée": Text[30];
        ESK001: Label 'DELAI STANDARD';
        PackagingName: Text[50];
        PxNetSalesShptLineCaption: Label 'Prix UVC';
        ListeColisage: Text[200];
        NbColisTheoligne: Integer;
        Conditionnement: Integer;
        GSMLbl: Label 'Portable :';

    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Shpt. Note") <> '';
    end;

    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; NewShowCorrectionLines: Boolean; NewShowLotSN: Boolean; DisplayAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        ShowCorrectionLines := NewShowCorrectionLines;
        ShowLotSN := NewShowLotSN;
        DisplayAssemblyInformation := DisplayAsmInfo;
    end;

    procedure GetUnitOfMeasureDescr(UOMCode: Code[10]): Text[10]
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        IF NOT UnitOfMeasure.GET(UOMCode) THEN
            EXIT(UOMCode);
        EXIT(UnitOfMeasure.Description);
    end;

    procedure BlanksForIndent(): Text[10]
    begin
        EXIT(PADSTR('', 2, ' '));
    end;

    local procedure DocumentCaption() _Result: Text[250]
    var
        Text50001: Label 'BON DE LIVRAISON N° %1';
        Text50002: Label 'DUPLICATA BON DE LIVRAISON  N° %1';
    begin
        IF "Sales Shipment Header"."No. Printed" = 0 THEN
            _Result := STRSUBSTNO(Text50001, "Sales Shipment Header"."No.")
        ELSE
            _Result := STRSUBSTNO(Text50001, "Sales Shipment Header"."No.");


        EXIT(_Result);

        /*
        IF "Sales Invoice Header"."Prepayment Invoice" THEN
          EXIT(Text010);
        EXIT(Text004);
         */

    end;

    local procedure GenerateBarcode(TextToEncode: Text): Text
    var
        BarcodeString: Text;
        BarcodeSymbology: Enum "Barcode Symbology";
        BarcodeFontProvider: Interface "Barcode Font Provider";
    begin
        // Declare the barcode provider using the barcode provider interface and enum
        BarcodeFontProvider := Enum::"Barcode Font Provider"::IDAutomation1D;

        // Declare the font using the barcode symbology enum
        BarcodeSymbology := Enum::"Barcode Symbology"::"EAN-13";

        // Set data string source
        BarcodeString := TextToEncode;

        // Validate the input. This method is not available for 2D provider
        BarcodeFontProvider.ValidateInput(BarcodeString, BarcodeSymbology);

        // Encode the data string to the barcode font
        exit(BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeSymbology));

    end;
}

