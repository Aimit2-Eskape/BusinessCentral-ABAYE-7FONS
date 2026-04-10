report 50006 "Sales - Invoice VPC"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Sales - Invoice VPC.rdlc';

    Caption = 'Sales - Invoice';
    Permissions = TableData "Sales Shipment Buffer" = rimd;
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(LOGOtest; Integer)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = CONST(1));
            column(CompanyInfo1Picture; CompanyInfo1.PictureNotVPC)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CLEAR(CompanyInfo1.Picture);
                CLEAR(CompanyInfo2.Picture);
                CLEAR(CompanyInfo3.Picture);
                // CLEAR(RecSocNavi.Picture);

                CompanyInfo1.GET();
                CompanyInfo1.CALCFIELDS(PictureNotVPC);

                /*   IF managementCompany.CodeSociétéEnCours <> '' THEN BEGIN
                      RecSocNavi.GET(managementCompany.CodeSociétéEnCours);
                      IF "Imprimer logo sociétè" THEN
                          RecSocNavi.CALCFIELDS(Picture);
                  END; */
            end;
        }
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = SORTING("Rang Impression")
                                ORDER(Ascending)
                                WHERE("Nature Commande" = CONST("V.P.C."));
            RequestFilterFields = "Lot Validation VPC", "No.", "Posting Date", "Salesperson Code", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Posted Sales Invoice';
            column(TextBio; TextBio)
            {
            }
            column(No_SalesInvHdr; "No.")
            {
            }
            column(PmtTermsDescCaption; ModerRgltCpt)
            {
            }
            column(ShpMethodDescCaption; ShpMethodDescCaptionLbl)
            {
            }
            column(HomePageCaption; HomePageCaptionCap)
            {
            }
            column(EMailCaption; EMailCaptionLbl)
            {
            }
            column(DocDateCaption; DocDateCaptionLbl)
            {
            }
            column(AfficherTexteCentrale; "Afficher Texte Centrale")
            {
            }
            column(TextRglt; STRSUBSTNO(TxtPiedRglt, "Sell-to Customer No.", "No."))
            {
            }
            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; Integer)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(DocumentCaption; DocumentCaption())
                    {
                    }
                    column(LogoClient; '')
                    {
                    }
                    column(CodeLogo; '')
                    {
                    }
                    column(DocCaptCopyText; DocumentCaption())
                    {
                    }
                    column(CustAddr1; CustAddr[1])
                    {
                    }
                    column(CompanyAddr1; CompanyAddr[1])
                    {
                    }
                    column(CustAddr2; CustAddr[2])
                    {
                    }
                    column(CompanyAddr2; CompanyAddr[2])
                    {
                    }
                    column(CustAddr3; CustAddr[3])
                    {
                    }
                    column(CompanyAddr3; CompanyAddr[3])
                    {
                    }
                    column(CustAddr4; CustAddr[4])
                    {
                    }
                    column(CompanyAddr4; CompanyAddr[4])
                    {
                    }
                    column(CustAddr5; CustAddr[5])
                    {
                    }
                    column(CompanyInfoPhoneNo; CompanyInfo."Phone No.")
                    {
                    }
                    column(CustAddr6; CustAddr[6])
                    {
                    }
                    column(CompanyInfoVATRegistrationNo; CompanyInfo."VAT Registration No.")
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
                    column(CompanyInfoHomePage; CompanyInfo."Home Page")
                    {
                    }
                    column(CompanyInfoEMail; CompanyInfo."E-Mail")
                    {
                    }
                    column(BilltoCustNo_SalesInvHdr; "Sales Invoice Header"."Bill-to Customer No.")
                    {
                    }
                    column(PostingDate_SalesInvHdr; FORMAT("Sales Invoice Header"."Posting Date", 0, 4))
                    {
                    }
                    column(VATNoText; VATNoText)
                    {
                    }
                    column(VATRegNo_SalesInvHdr; "Sales Invoice Header"."VAT Registration No.")
                    {
                    }
                    column(DueDate_SalesInvHdr; FORMAT("Sales Invoice Header"."Due Date", 0, 4))
                    {
                    }
                    column(SalesPersonText; SalesPersonText)
                    {
                    }
                    column(SalesPurchPersonName; SalesPurchPerson.Code + '-' + SalesPurchPerson.Name)
                    {
                    }
                    column(No1_SalesInvHdr; "Sales Invoice Header"."No.")
                    {
                    }
                    column(ReferenceText; ReferenceText)
                    {
                    }
                    column(YourRef_SalesInvHdr; "Sales Invoice Header"."Your Reference")
                    {
                    }
                    column(OrderNoText; OrderNoText)
                    {
                    }
                    column(OrderNo_SalesInvHdr; "Sales Invoice Header"."Order No.")
                    {
                    }
                    column(CustAddr7; CustAddr[7])
                    {
                    }
                    column(CustAddr8; CustAddr[8])
                    {
                    }
                    column(CompanyAddr5; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr6; CompanyAddr[6])
                    {
                    }
                    column(DocDate_SalesInvHdr; FORMAT("Sales Invoice Header"."Document Date", 0, 4))
                    {
                    }
                    column(PricesInclVAT_SalesInvHdr; "Sales Invoice Header"."Prices Including VAT")
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(PricesInclVAT1_SalesInvHdr; FORMAT("Sales Invoice Header"."Prices Including VAT"))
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
                    column(ShipToAddr8; ShipToAddr[8])
                    {
                    }
                    column(ShipToAddr7; ShipToAddr[7])
                    {
                    }
                    column(ShipToAddr6; ShipToAddr[6])
                    {
                    }
                    column(ShipToAddr5; ShipToAddr[5])
                    {
                    }
                    column(ShipToAddr4; ShipToAddr[4])
                    {
                    }
                    column(ShipToAddr3; ShipToAddr[3])
                    {
                    }
                    column(ShipToAddr2; ShipToAddr[2])
                    {
                    }
                    column(ShipToAddr1; ShipToAddr[1])
                    {
                    }
                    column(ShiptoAddrCaption; ShiptoAddrCaptionLbl)
                    {
                    }
                    column(PageCaption; PageCaptionCap)
                    {
                    }
                    column(PaymentTermsDescription; PaymentTerms.Description)
                    {
                    }
                    column(ShipmentMethodDescription; ShipmentMethod.Description)
                    {
                    }
                    column(PhoneNoCaption; PhoneNoCaptionLbl)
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
                    column(DueDateCaption; DueDateCaptionLbl)
                    {
                    }
                    column(InvoiceNoCaption; InvoiceNoCaptionLbl)
                    {
                    }
                    column(PostingDateCaption; PostingDateCaptionLbl)
                    {
                    }
                    column(BilltoCustNo_SalesInvHdrCaption; "Sales Invoice Header".FIELDCAPTION("Bill-to Customer No."))
                    {
                    }
                    column(PricesInclVAT_SalesInvHdrCaption; "Sales Invoice Header".FIELDCAPTION("Prices Including VAT"))
                    {
                    }
                    column("CoordonnéesBancaires"; CoordonnéesBancaires)
                    {
                    }
                    column(OrderNos; "Sales Invoice Header"."Order No." + ' / ' + "Sales Invoice Header"."External Document No.")
                    {
                    }
                    column(OrderNoLbl; OrderNoLbl)
                    {
                    }
                    column(BaseLivraison; BaseLivraison)
                    {
                    }
                    column(PaiementTermsMethod; PaiementTermsMethod)
                    {
                    }
                    column(SelltoAddrCaption; SelltoAddrCaptionLbl)
                    {
                    }
                    column(NoSerieSpecialCaption; NoSerieSpecialCaptionLbl)
                    {
                    }
                    column(SellToCustNo; "Sales Invoice Header"."Sell-to Customer No.")
                    {
                    }
                    column(SellToCustNoCaption; CustomerNoLbl)
                    {
                    }
                    column(ShippingAgentName; LibTransporteur)
                    {
                    }
                    column(ShippingAgentNameCaption; ShippingAgentNameCaptionLbl)
                    {
                    }
                    column(MontantComm; MontantComm)
                    {
                    }
                    column(MontantCommCaption; MontantCommCaptionLbl)
                    {
                    }
                    column(TauxCommFilter; TauxCommFilter)
                    {
                    }
                    column(SalespersonCode; "Sales Invoice Header"."Salesperson Code")
                    {
                    }
                    column(PoidsNet; TextPoidsNet)
                    {
                    }
                    column(PoidsBrut; TextPoidsBrut)
                    {
                    }
                    column(NbArticle; TextNbArticle)
                    {
                    }
                    column(NoLotLAD; TxtNoLotLAD)
                    {
                    }
                    dataitem(DimensionLoop1; Integer)
                    {
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING(Number)
                                            WHERE(Number = FILTER(1 ..));
                        column(DimText; DimText)
                        {
                        }
                        column(Number_DimensionLoop1; DimensionLoop1.Number)
                        {
                        }
                        column(HdrDimsCaption; HdrDimsCaptionLbl)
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
                                    DimText := STRSUBSTNO('%1 %2', DimSetEntry1."Dimension Code", DimSetEntry1."Dimension Value Code")
                                ELSE
                                    DimText :=
                                      STRSUBSTNO(
                                        '%1, %2 %3', DimText,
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
                    dataitem("Sales Invoice Line"; "Sales Invoice Line")
                    {
                        DataItemLink = "Document No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document No.", "Line No.");
                        column(LineAmt_SalesInvLine; "Line Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(Desc_SalesInvLine; Desc_SalesInvLine)
                        {
                        }
                        column(Desc2_SalesInvLine; "Description 2")
                        {
                        }
                        column(No_SalesInvLine; ItemNo)
                        {
                        }
                        column(Quantity_SalesInvLine; Quantity)
                        {
                        }
                        column(UnitofMeasure_SalesInvLine; "Unit of Measure")
                        {
                        }
                        column(UnitPrice_SalesInvLine; "Unit Price")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                            AutoFormatType = 2;
                        }
                        column(LineDisc_SalesInvLine; FormatRemise)
                        {
                        }
                        column(VATIdentifier_SalesInvLine; "VAT Identifier")
                        {
                        }
                        column(PostedShipmentDate; FORMAT(PostedShipmentDate))
                        {
                        }
                        column(Type_SalesInvLine; FORMAT("Sales Invoice Line".Type))
                        {
                        }
                        column(GetTotalLineAmt; GetTotalLineAmount)
                        {
                        }
                        column(GetTotalAmtIncVAT; GetTotalAmountIncVAT)
                        {
                        }
                        column(GetTotalAmtIncVATtexte; FORMAT(GetTotalAmountIncVAT, 0, '<Precision,2:2>'))
                        {
                        }
                        column(InvDiscAmt; -"Inv. Discount Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(TotalSubTotal; TotalSubTotal)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalInvoiceDiscAmt; TotalInvoiceDiscountAmount)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalText; TotalText)
                        {
                        }
                        column(Amt_SalesInvLine; Amount)
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(TotalAmt; TotalAmount)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmtTexte; FORMAT(TotalAmount, 0, '<Precision,2:2><Standard Format,2>'))
                        {
                        }
                        column(AmtIncludingVATAmt_SalesInvLine; "Amount Including VAT" - Amount)
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(AmtInclVAT_SalesInvLine; "Amount Including VAT")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(VATAmtText_SalesInvLine; VATAmountLine.VATAmountText())
                        {
                        }
                        column(TotalExclVATText; TotalExclVATText)
                        {
                        }
                        column(TotalInclVATText; TotalInclVATText)
                        {
                        }
                        column(TotalAmtInclVAT; TotalAmountInclVAT)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(TotalAmtInclVATTexte; FORMAT(TotalAmountInclVAT, 0, '<Precision,2:2><Standard Format,2>'))
                        {
                        }
                        column(TotalAmtVAT; TotalAmountVAT)
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(SoldePrecedent; FORMAT("Sales Invoice Header"."Solde Précédent", 0, '<Precision,2:2><Standard Format,2>'))
                        {
                        }
                        column(MontantPaiement; FORMAT("Sales Invoice Header"."Montant paiement", 0, '<Precision,2:2><Standard Format,2>'))
                        {
                        }
                        column(VATBaseDisc_SalesInvHdr; "Sales Invoice Header"."VAT Base Discount %")
                        {
                            AutoFormatType = 1;
                        }
                        column(restedut; FORMAT(ABS("Sales Invoice Header"."Solde Précédent" + "Sales Invoice Header"."Amount Including VAT" - "Sales Invoice Header"."Montant paiement"), 0, '<Precision,2:2><Standard Format,2>'))
                        {
                        }
                        column(SoldeDuLbl; SoldeDuLbl)
                        {
                        }
                        column(AfficheRecapPaiement; AfficheRecapPaiement)
                        {
                        }
                        column(TotalPaymentDiscOnVAT; TotalPaymentDiscountOnVAT)
                        {
                            AutoFormatType = 1;
                        }
                        column(LineNo_SalesInvLine; "Line No.")
                        {
                        }
                        column(UnitPriceCaption; UnitPriceCaptionLbl)
                        {
                        }
                        column(DiscPercentCaption; textremise)
                        {
                        }
                        column(AmtCaption; AmtCaptionLbl)
                        {
                        }
                        column(PostedShpDateCaption; PostedShpDateCaptionLbl)
                        {
                        }
                        column(InvDiscAmtCaption; InvDiscAmtCaptionLbl)
                        {
                        }
                        column(SubtotalCaption; SubtotalCaptionLbl)
                        {
                        }
                        column(PmtDiscVATCaption; PmtDiscVATCaptionLbl)
                        {
                        }
                        column(Desc_SalesInvLineCaption; FIELDCAPTION(Description))
                        {
                        }
                        column(No_SalesInvLineCaption; FIELDCAPTION("No."))
                        {
                        }
                        column(Quantity_SalesInvLineCaption; FIELDCAPTION(Quantity))
                        {
                        }
                        column(UnitofMeasure_SalesInvLineCaption; FIELDCAPTION("Unit of Measure"))
                        {
                        }
                        column(VATIdentifier_SalesInvLineCaption; FIELDCAPTION("VAT Identifier"))
                        {
                        }
                        column(CodeBarreEan13; Gencod)
                        {
                        }
                        column(GencodCaption; FIELDCAPTION(Gencod))
                        {
                        }
                        column(TauxComm; TauxComm)
                        {
                        }
                        column(TauxCommCaption; TauxCommCaption)
                        {
                        }
                        column(TariffNo; TariffNo)
                        {
                        }
                        /*  column(GligneTVAIntraVisibility; GligneTVAIntra)
                         {
                         } */
                        dataitem("Sales Shipment Buffer"; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            column(SalesShipmentBufferPostingDate; FORMAT(SalesShipmentBuffer."Posting Date"))
                            {
                            }
                            column(SalesShipmentBufferQty; SalesShipmentBuffer.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(ShpCaption; ShpCaptionLbl)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN
                                    SalesShipmentBuffer.FIND('-')
                                ELSE
                                    SalesShipmentBuffer.NEXT();
                            end;

                            trigger OnPreDataItem()
                            begin
                                SalesShipmentBuffer.SETRANGE("Document No.", "Sales Invoice Line"."Document No.");
                                SalesShipmentBuffer.SETRANGE("Line No.", "Sales Invoice Line"."Line No.");

                                SETRANGE(Number, 1, SalesShipmentBuffer.COUNT);
                            end;
                        }
                        dataitem(DimensionLoop2; Integer)
                        {
                            DataItemTableView = SORTING(Number)
                                                WHERE(Number = FILTER(1 ..));
                            column(DimText1; DimText)
                            {
                            }
                            column(LineDimsCaption; LineDimsCaptionLbl)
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
                                        DimText := STRSUBSTNO('%1 %2', DimSetEntry2."Dimension Code", DimSetEntry2."Dimension Value Code")
                                    ELSE
                                        DimText :=
                                          STRSUBSTNO(
                                            '%1, %2 %3', DimText,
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

                                DimSetEntry2.SETRANGE("Dimension Set ID", "Sales Invoice Line"."Dimension Set ID");
                            end;
                        }
                        dataitem(AsmLoop; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            column(TempPostedAsmLineUOMCode; GetUOMText(TempPostedAsmLine."Unit of Measure Code"))
                            {
                                // DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineQty; TempPostedAsmLine.Quantity)
                            {
                                DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineVariantCode; BlanksForIndent() + TempPostedAsmLine."Variant Code")
                            {
                                //  DecimalPlaces = 0 : 5;
                            }
                            column(TempPostedAsmLineDesc; BlanksForIndent() + TempPostedAsmLine.Description)
                            {
                            }
                            column(TempPostedAsmLineNo; BlanksForIndent() + TempPostedAsmLine."No.")
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                IF Number = 1 THEN
                                    TempPostedAsmLine.FINDSET
                                ELSE
                                    TempPostedAsmLine.NEXT();
                            end;

                            trigger OnPreDataItem()
                            begin
                                CLEAR(TempPostedAsmLine);
                                IF NOT DisplayAssemblyInformation THEN
                                    CurrReport.BREAK();
                                CollectAsmInformation;
                                CLEAR(TempPostedAsmLine);
                                SETRANGE(Number, 1, TempPostedAsmLine.COUNT);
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
                            column(TrackingSpecBufferQty; TrackingSpecBuffer.Quantity)
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin

                                IF Number = 1 THEN
                                    TrackingSpecBuffer.FINDSET
                                ELSE
                                    TrackingSpecBuffer.NEXT();
                                /*
                                IF UPPERCASE(USERID)=UPPERCASE('CapAlliance\eskape') THEN
                                 MESSAGE(TrackingSpecBuffer."Serial No.");
                                */

                                /*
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
                                */

                            end;

                            trigger OnPreDataItem()
                            begin
                                TrackingSpecCount := TrackingSpecBuffer.COUNT;

                                IF TrackingSpecCount = 0 THEN
                                    CurrReport.BREAK();

                                SETRANGE(Number, 1, TrackingSpecCount);
                            end;
                        }
                        dataitem(ShipmentDatas; Integer)
                        {
                            DataItemTableView = SORTING(Number);
                            column(NoShipmentText; NoShipmentText)
                            {
                            }
                            column(NoShipmentDatas1; NoShipmentDatas[1])
                            {
                            }
                            column(NoShipmentDatas2; NoShipmentDatas[2])
                            {
                            }
                            column(NoShipmentDatas3; NoShipmentDatas[3])
                            {
                            }

                            trigger OnAfterGetRecord()
                            begin
                                CLEAR(NoShipmentDatas);
                                NoShipmentNumLoop := 0;
                                IF ShipmentDatas.Number = 1 THEN BEGIN
                                    ShipmentInvoiced.FIND('-');
                                    NoShipmentText := Text10800;
                                    REPEAT
                                        NoShipmentNumLoop := NoShipmentNumLoop + 1;
                                        NoShipmentDatas[NoShipmentNumLoop] := ShipmentInvoiced."Shipment No.";
                                    UNTIL (ShipmentInvoiced.NEXT() = 0) OR (NoShipmentNumLoop = 3);
                                END ELSE BEGIN
                                    NoShipmentText := '';
                                    REPEAT
                                        NoShipmentNumLoop := NoShipmentNumLoop + 1;
                                        NoShipmentDatas[NoShipmentNumLoop] := ShipmentInvoiced."Shipment No.";
                                    UNTIL (ShipmentInvoiced.NEXT() = 0) OR (NoShipmentNumLoop = 3);
                                END;
                            end;

                            trigger OnPreDataItem()
                            begin
                                IF NOT IncludeShptNo THEN
                                    CurrReport.BREAK();

                                IF ShipmentInvoiced.COUNT < 1 THEN
                                    CurrReport.BREAK();
                                ShipmentDatas.SETRANGE(Number, 1, ROUND(ShipmentInvoiced.COUNT / 3, 1, '>'));
                            end;
                        }
                        dataitem(SalesCommentLine; "Sales Comment Line")
                        {
                            DataItemLink = "No." = FIELD("Document No."),
                                           "Document Line No." = FIELD("Line No.");
                            DataItemLinkReference = "Sales Invoice Line";
                            DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                                WHERE("Document Type" = CONST("Posted Invoice"),
                                                      "Print Invoice" = CONST(true),
                                                      "Document Line No." = FILTER(<> 0));
                            column(CommentLine_SalesCommentLine; Comment)
                            {
                            }
                        }

                        trigger OnAfterGetRecord()
                        var
                            LItem: Record Item;
                            LLigneAttach: Record "Sales Invoice Line";
                        begin
                            PostedShipmentDate := 0D;
                            IF Quantity <> 0 THEN
                                PostedShipmentDate := FindPostedShipmentDate;

                            IF (Type = Type::"G/L Account") AND (NOT ShowInternalInfo) THEN
                                "No." := '';

                            // ESKVN1.0 => Gestion de l'impression des commentaires
                            IF "Sales Invoice Line".Type = "Sales Invoice Line".Type::" " THEN BEGIN
                                IF NOT "Sales Invoice Line"."Print Invoice" THEN
                                    CurrReport.SKIP();
                            END;
                            // FIN ESKVN1.0

                            // AD Le 08-01-2015 => Demande de Mme DEPONT
                            IF ("Sales Invoice Line".Type = "Sales Invoice Line".Type::Item) AND ("Sales Invoice Line".Quantity = 0) THEN
                                CurrReport.SKIP();

                            // AD Le 19-01-2015
                            IF ("Sales Invoice Line".Type = "Sales Invoice Line".Type::" ") AND ("Sales Invoice Line"."Attached to Line No." <> 0) THEN BEGIN
                                LLigneAttach.GET("Sales Invoice Line"."Document No.", "Sales Invoice Line"."Attached to Line No.");
                                IF LLigneAttach.Quantity = 0 THEN
                                    CurrReport.SKIP();
                            END;

                            // JSA
                            /*     IF ("Sales Invoice Line".Type = "Sales Invoice Line".Type::"G/L Account") AND ("Sales Invoice Line".TVAIntra <> 0) AND ("Sales Invoice Line".CodePaysCustomer <> '') THEN BEGIN
                                    GligneTVAIntra := TRUE;
                                    TVAIntraAmount += "Sales Invoice Line"."Unit Price";
                                    Amount -= "Sales Invoice Line"."Unit Price";
                                    //CurrReport.SKIP();
                                END; */

                            Desc_SalesInvLine := Description;

                            ItemNo := "No.";
                            IF "Item Reference No." <> '' THEN
                                ItemNo := "Item Reference No."; // AD Le 22-10-2015 => 7FON

                            // IF NOT GligneTVAIntra THEN BEGIN
                            VATAmountLine.INIT();
                            VATAmountLine."VAT Identifier" := "VAT Identifier";
                            VATAmountLine."VAT Calculation Type" := "VAT Calculation Type";
                            VATAmountLine."Tax Group Code" := "Tax Group Code";
                            VATAmountLine."VAT %" := "VAT %";
                            VATAmountLine."VAT Base" := Amount;
                            VATAmountLine."Amount Including VAT" := "Amount Including VAT";
                            VATAmountLine."Line Amount" := "Line Amount";
                            IF "Allow Invoice Disc." THEN
                                VATAmountLine."Inv. Disc. Base Amount" := "Line Amount";
                            VATAmountLine."Invoice Discount Amount" := "Inv. Discount Amount";
                            VATAmountLine."VAT Clause Code" := "VAT Clause Code";
                            VATAmountLine.InsertLine;

                            TotalSubTotal += "Line Amount";
                            TotalInvoiceDiscountAmount -= "Inv. Discount Amount";
                            TotalAmount += Amount;
                            TotalAmountVAT += "Amount Including VAT" - Amount;
                            TotalAmountInclVAT += "Amount Including VAT";
                            TotalPaymentDiscountOnVAT += -("Line Amount" - "Inv. Discount Amount" - "Amount Including VAT");
                            // END;

                            IF IncludeShptNo THEN BEGIN
                                ShipmentInvoiced.RESET();
                                ShipmentInvoiced.SETRANGE("Invoice No.", "Sales Invoice Line"."Document No.");
                                ShipmentInvoiced.SETRANGE("Invoice Line No.", "Sales Invoice Line"."Line No.");
                            END;

                            TrackingSpecBuffer.DELETEALL();
                            GetItemTrackingLines(TrackingSpecBuffer);

                            TauxComm := "VAT Identifier";
                            TauxCommCaption := TvaCaptionLbl;
                            IF TauxCommFilter THEN BEGIN
                                TauxComm := FORMAT("Sales Invoice Line"."Sales Commission");
                                TauxCommCaption := '';
                                MontantComm += "Sales Invoice Line".Amount * ("Sales Invoice Line"."Sales Commission" / 100);
                            END;


                            // nomenclature douanière
                            TariffNo := '';
                            IF Type = Type::Item THEN
                                IF LItem.GET("No.") THEN
                                    IF IsExport THEN
                                        TariffNo := LItem."Tariff No."
                        end;

                        trigger OnPreDataItem()
                        begin
                            VATAmountLine.DELETEALL();
                            SalesShipmentBuffer.RESET();
                            SalesShipmentBuffer.DELETEALL();
                            FirstValueEntryNo := 0;
                            MoreLines := FIND('+');
                            WHILE MoreLines AND (Description = '') AND ("No." = '') AND (Quantity = 0) AND (Amount = 0) DO
                                MoreLines := NEXT(-1) <> 0;
                            IF NOT MoreLines THEN
                                CurrReport.BREAK();
                            SETRANGE("Line No.", 0, "Line No.");

                            GetTotalLineAmount := 0;
                            GetTotalInvDiscAmount := 0;
                            GetTotalAmount := 0;
                            GetTotalAmountIncVAT := 0;


                            "Sales Invoice Header".CALCFIELDS("Amount Including VAT");
                        end;
                    }
                    dataitem(LigneTotal; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            ORDER(Ascending);
                        column(LigneTotalNum; FORMAT(LigneTotal.Number))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            LigneTotal.SETRANGE(Number, 1, 1)
                        end;
                    }
                    dataitem(Commentaire; "Sales Comment Line")
                    {
                        DataItemLink = "No." = FIELD("No.");
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                            WHERE("Document Type" = CONST("Posted Invoice"),
                                                  "Print Invoice" = CONST(true),
                                                  "Document Line No." = CONST(0));
                        column(Comment_Commentaire; Commentaire.Comment)
                        {
                        }
                    }
                    dataitem(CommentairePied; "Sales Comment Line")
                    {
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                            WHERE("Document Type" = CONST("Pied de page"),
                                                  "Print Invoice" = CONST(true),
                                                  "Document Line No." = CONST(0),
                                                  "V.P.C." = CONST(true));
                        column(Comment_CommentairePied; CommentairePied.Comment)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // ANI Le 29-01-2016 => ajout du DataItem "CommentairePied"
                            SETFILTER("Date début", '<=%1|%2', WORKDATE, 0D);
                            SETFILTER("Date fin", '>=%1|%2', WORKDATE, 0D);
                        end;
                    }
                    dataitem(VATCounter; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATAmtLineVATBase; VATAmountLine."VAT Base")
                        {
                            AutoFormatExpression = "Sales Invoice Line".GetCurrencyCode;
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVATAmt; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineLineAmt; VATAmountLine."Line Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvDiscBaseAmt; VATAmountLine."Inv. Disc. Base Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineInvoiceDiscAmt; VATAmountLine."Invoice Discount Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVAT; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmtLineVATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATPercentCaption; VATPercentCaptionLbl)
                        {
                        }
                        column(VATBaseCaption; VATBaseCaptionLbl)
                        {
                        }
                        column(VATAmtCaption; VATAmtCaptionLbl)
                        {
                        }
                        column(VATAmtSpecCaption; VATAmtSpecCaptionLbl)
                        {
                        }
                        column(VATIdentCaption; VATIdentCaptionLbl)
                        {
                        }
                        column(InvDiscBaseAmtCaption; InvDiscBaseAmtCaptionLbl)
                        {
                        }
                        column(LineAmtCaption; LineAmtCaptionLbl)
                        {
                        }
                        column(InvDiscAmtCaption1; InvDiscAmtCaption1Lbl)
                        {
                        }
                        column(TotalCaption; TotalCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                        end;

                        trigger OnPreDataItem()
                        begin
                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                        end;
                    }
                    dataitem(PaiementMultiEch; Integer)
                    {
                        DataItemTableView = SORTING(Number)
                                            ORDER(Ascending);
                        column(PaiementDateEch; FORMAT(BufferPaiment."Due Date"))
                        {
                        }
                        column(PaiementPaiement; BufferPaiment.Amount)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            BufferPaiment.GetLine(Number);
                        end;

                        trigger OnPreDataItem()
                        begin
                            SETRANGE(Number, 1, BufferPaiment.COUNT);
                        end;
                    }
                    dataitem(VATClauseEntryCounter; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VATClauseVATIdentifier; VATAmountLine."VAT Identifier")
                        {
                        }
                        column(VATClauseCode; VATAmountLine."VAT Clause Code")
                        {
                        }
                        column(VATClauseDescription; VATClause.Description)
                        {
                        }
                        column(VATClauseDescription2; VATClause."Description 2")
                        {
                        }
                        column(VATClauseAmount; VATAmountLine."VAT Amount")
                        {
                            AutoFormatExpression = "Sales Invoice Header"."Currency Code";
                            AutoFormatType = 1;
                        }
                        column(VATClausesCaption; VATClausesCap)
                        {
                        }
                        column(VATClauseVATIdentifierCaption; VATIdentCaptionLbl)
                        {
                        }
                        column(VATClauseVATAmtCaption; VATAmtCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            IF NOT VATClause.GET(VATAmountLine."VAT Clause Code") THEN
                                CurrReport.SKIP();
                            VATClause.TranslateDescription("Sales Invoice Header"."Language Code");
                        end;

                        trigger OnPreDataItem()
                        begin
                            CLEAR(VATClause);
                            SETRANGE(Number, 1, VATAmountLine.COUNT);
                        end;
                    }
                    dataitem(VatCounterLCY; Integer)
                    {
                        DataItemTableView = SORTING(Number);
                        column(VALSpecLCYHeader; VALSpecLCYHeader)
                        {
                        }
                        column(VALExchRate; VALExchRate)
                        {
                        }
                        column(VALVATBaseLCY; VALVATBaseLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VALVATAmtLCY; VALVATAmountLCY)
                        {
                            AutoFormatType = 1;
                        }
                        column(VATAmtLineVAT1; VATAmountLine."VAT %")
                        {
                            DecimalPlaces = 0 : 5;
                        }
                        column(VATAmtLineVATIdentifier1; VATAmountLine."VAT Identifier")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            VATAmountLine.GetLine(Number);
                            VALVATBaseLCY :=
                              VATAmountLine.GetBaseLCY(
                                "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                                "Sales Invoice Header"."Currency Factor");
                            VALVATAmountLCY :=
                              VATAmountLine.GetAmountLCY(
                                "Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code",
                                "Sales Invoice Header"."Currency Factor");
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF (NOT GLSetup."Print VAT specification in LCY") OR
                               ("Sales Invoice Header"."Currency Code" = '')
                            THEN
                                CurrReport.BREAK();

                            SETRANGE(Number, 1, VATAmountLine.COUNT);

                            IF GLSetup."LCY Code" = '' THEN
                                VALSpecLCYHeader := Text007 + Text008
                            ELSE
                                VALSpecLCYHeader := Text007 + FORMAT(GLSetup."LCY Code");

                            CurrExchRate.FindCurrency("Sales Invoice Header"."Posting Date", "Sales Invoice Header"."Currency Code", 1);
                            CalculatedExchRate := ROUND(1 / "Sales Invoice Header"."Currency Factor" * CurrExchRate."Exchange Rate Amount", 0.000001);
                            VALExchRate := STRSUBSTNO(Text009, CalculatedExchRate, CurrExchRate."Exchange Rate Amount");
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
                        column(SelltoCustNo_SalesInvHdr; "Sales Invoice Header"."Sell-to Customer No.")
                        {
                        }
                        column(SelltoCustNo_SalesInvHdrCaption; "Sales Invoice Header".FIELDCAPTION("Sell-to Customer No."))
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            IF NOT ShowShippingAddr THEN
                                CurrReport.BREAK();
                        end;
                    }
                    dataitem(TexteCentrale; "Comment Line")
                    {
                        DataItemLinkReference = "Sales Invoice Header";
                        DataItemTableView = SORTING("Table Name", "No.", "Line No.")
                                            WHERE("Table Name" = CONST(Centrale),
                                                  "Print Invoice" = CONST(true));
                        column(CentraCode_TexteCentrale; 'A')
                        {
                        }
                        column(Comment_TexteCentrale; Comment)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    begin
                        NombredeNoseerie := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := Text003;
                        OutputNo += 1;
                    END;
                    NombreDeLigneImprimer := 0;

                    TotalSubTotal := 0;
                    TotalInvoiceDiscountAmount := 0;
                    TotalAmount := 0;
                    TotalAmountVAT := 0;
                    TotalAmountInclVAT := 0;
                    TotalPaymentDiscountOnVAT := 0;
                    //   TVAIntraAmount := 0;
                    //  GligneTVAIntra := FALSE;

                    MontantComm := 0;
                end;

                trigger OnPostDataItem()
                begin
                    IF NOT CurrReport.PREVIEW THEN
                        SalesInvCountPrinted.RUN("Sales Invoice Header");
                end;

                trigger OnPreDataItem()
                begin
                    // NoOfLoops := ABS(NoOfCopies) + Cust."Invoice Copies" + 1;
                    NoOfLoops := ABS(NoOfCopies) + 1;
                    IF NoOfLoops <= 0 THEN
                        NoOfLoops := 1;
                    CopyText := '';
                    SETRANGE(Number, 1, NoOfLoops);
                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            var
                LBanque: Record "Bank Account";
                LPaymentMethod: Record "Payment Method";
                LUser: Record User;
                _Ligne: Record "Sales Invoice Line";
                LPoidsNet: Decimal;
                LpoidsBrut: Decimal;
                LFac: Record "Sales Invoice Header";
                LLigFac: Record "Sales Invoice Line";
                nbFro: Integer;
                LPrestation: Record "Shipping Agent Services";
            begin
                //pour la memoire


                CurrReport.LANGUAGE := GLanguage.GetLanguageID("Language Code");


                IF RespCenter.GET("Responsibility Center") THEN BEGIN
                    FormatAddr.RespCenter(CompanyAddr, RespCenter);
                    CompanyInfo."Phone No." := RespCenter."Phone No.";
                    CompanyInfo."Fax No." := RespCenter."Fax No.";
                    IssueCity := RespCenter.City;
                END ELSE BEGIN
                    FormatAddr.Company(CompanyAddr, CompanyInfo);
                    IssueCity := CompanyInfo.City;
                END;

                textremise := DiscPercentCaptionLbl;
                _Ligne.SETRANGE("Document No.", "No.");
                _Ligne.SETFILTER("Line Discount %", '<>0&<>100');
                IF _Ligne.ISEMPTY THEN textremise := '';

                IF "Sales Invoice Header"."Nature Commande" = "Sales Invoice Header"."Nature Commande"::"V.P.C." THEN
                    AfficheRecapPaiement := 'O'
                ELSE
                    AfficheRecapPaiement := '';

                _Ligne.RESET();
                _Ligne.SETRANGE("Document No.", "Sales Invoice Header"."No.");
                _Ligne.SETRANGE(Type, _Ligne.Type::Item);
                _Ligne.SETFILTER("Type Produit", '%1|%2', _Ligne."Type Produit"::Normal, _Ligne."Type Produit"::Fromage);
                _Ligne.CALCSUMS(Quantity);
                /* AD Le 23-10-2015
                _Ligne.CALCSUMS("Gross Weight","Net Weight");
                */
                // MCO Le 09-11-2015 => Ticket 5982 -> Si c'est fait après le repeat ce ne marche pas. tmtc
                TextNbArticle := FORMAT(_Ligne.Quantity, 0, '<Precision,0:0><Standard Format,2>');
                // MCO Le 09-11-2015 => Ticket 5982 -> Si c'est fait après le repeat ce ne marche pas. tmtc

                LPoidsNet := 0;
                LpoidsBrut := 0;
                _Ligne.SETRANGE("Type Produit"); // AD Le 29-12-2015 => Il faut le poids des catalogues
                IF _Ligne.FINDFIRST() THEN
                    REPEAT
                        LPoidsNet += _Ligne.Quantity * _Ligne."Net Weight";
                        LpoidsBrut += _Ligne.Quantity * _Ligne."Gross Weight";

                    UNTIL _Ligne.NEXT() = 0;

                TextPoidsBrut := FORMAT(ROUND(LpoidsBrut, 0.01), 0, '<Precision,2:2><Standard Format,2>');
                TextPoidsNet := FORMAT(ROUND(LPoidsNet, 0.01), 0, '<Precision,2:2><Standard Format,2>');
                //ERROR('%1 - %2', TextPoidsBrut, LpoidsBrut);

                // MCO Le 09-11-2015 => Ticket 5982 -> Si c'est fait après le repeat ce ne marche pas. tmtc
                // TextNbArticle := FORMAT(_Ligne.Quantity,0,'<Precision,0:0><Standard Format,2>');
                // MCO Le 09-11-2015 => Ticket 5982 -> Si c'est fait après le repeat ce ne marche pas. tmtc


                DimSetEntry1.SETRANGE("Dimension Set ID", "Dimension Set ID");

                IF "Order No." = '' THEN
                    OrderNoText := ''
                ELSE
                    OrderNoText := FIELDCAPTION("Order No.");
                IF "Salesperson Code" = '' THEN BEGIN
                    SalesPurchPerson.INIT();
                    SalesPersonText := '';
                END ELSE BEGIN
                    IF SalesPurchPerson.GET("Salesperson Code") THEN;
                    SalesPersonText := Text000;
                END;

                IF "Your Reference" = '' THEN
                    ReferenceText := ''
                ELSE
                    ReferenceText := FIELDCAPTION("Your Reference");
                IF "VAT Registration No." = '' THEN
                    VATNoText := ''
                ELSE
                    VATNoText := FIELDCAPTION("VAT Registration No.");
                IF "Currency Code" = '' THEN BEGIN
                    GLSetup.TESTFIELD("LCY Code");
                    TotalText := STRSUBSTNO(Text001, GLSetup."LCY Code");
                    TotalInclVATText := STRSUBSTNO(Text002, GLSetup."LCY Code");
                    TotalExclVATText := STRSUBSTNO(Text006, GLSetup."LCY Code");
                END ELSE BEGIN
                    TotalText := STRSUBSTNO(Text001, "Currency Code");
                    TotalInclVATText := STRSUBSTNO(Text002, "Currency Code");
                    TotalExclVATText := STRSUBSTNO(Text006, "Currency Code");
                END;

                FormatAddr.SalesInvBillTo(CustAddr, "Sales Invoice Header");
                FormatAddr.SalesInvSellTo(SellToAddr, "Sales Invoice Header");
                IF NOT Cust.GET("Bill-to Customer No.") THEN
                    CLEAR(Cust);

                IF "Payment Terms Code" = '' THEN
                    PaymentTerms.INIT()
                ELSE BEGIN
                    IF PaymentTerms.GET("Payment Terms Code") THEN;
                    PaymentTerms.TranslateDescription(PaymentTerms, "Language Code");
                END;
                IF "Shipment Method Code" = '' THEN
                    ShipmentMethod.INIT()
                ELSE BEGIN
                    IF ShipmentMethod.GET("Shipment Method Code") THEN;
                    ShipmentMethod.TranslateDescription(ShipmentMethod, "Language Code");
                END;
                FormatAddr.SalesInvShipTo(ShipToAddr, ShipToAddr, "Sales Invoice Header");
                ShowShippingAddr := "Sell-to Customer No." <> "Bill-to Customer No.";
                FOR i := 1 TO ARRAYLEN(ShipToAddr) DO
                    IF ShipToAddr[i] <> CustAddr[i] THEN
                        ShowShippingAddr := TRUE;

                IF LogInteraction THEN
                    IF NOT CurrReport.PREVIEW THEN BEGIN
                        IF "Bill-to Contact No." <> '' THEN
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, DATABASE::Contact, "Bill-to Contact No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '')
                        ELSE
                            SegManagement.LogDocument(
                              4, "No.", 0, 0, DATABASE::Customer, "Bill-to Customer No.", "Salesperson Code",
                              "Campaign No.", "Posting Description", '');
                    END;



                BaseLivraison := STRSUBSTNO(ESK002, "Sales Invoice Header"."Ship-to Name", "Sales Invoice Header"."Ship-to City");

                // AD Le 13-07-2016 => 7FON -> VPC
                CLEAR(LPaymentMethod);
                IF NOT LPaymentMethod.GET("Sales Invoice Header"."Payment Method Code") THEN
                    LPaymentMethod.Description := "Sales Invoice Header"."Payment Method Code";
                PaiementTermsMethod := LPaymentMethod.Description;
                "Sales Invoice Header".CALCFIELDS("Amount Including VAT");
                IF ("Sales Invoice Header"."Solde Précédent" + "Sales Invoice Header"."Amount Including VAT" - "Sales Invoice Header"."Montant paiement") >= 0 THEN
                    SoldeDuLbl := SoldeDu
                ELSE
                    SoldeDuLbl := SoldeTrop;
                IF ("Sales Invoice Header"."Solde Précédent" + "Sales Invoice Header"."Amount Including VAT" - "Sales Invoice Header"."Montant paiement") = 0 THEN
                    SoldeDuLbl := SoldeOk;

                // FIN AD Le 14-01-2014

                IF "Currency Code" = '' THEN
                    AmountText := Text011 + ' €'
                ELSE
                    AmountText := Text011 + ' ' + "Currency Code";

                PostingDate := "Sales Invoice Header"."Posting Date";
                IssueDate := "Sales Invoice Header"."Posting Date";

                IF NOT CustomerBankAccount.GET(Cust."No.", Cust."Preferred Bank Account Code") THEN BEGIN
                    CLEAR(CustomerBankAccount);
                END;

                DisplayRib := CustomerBankAccount."LCR NA" AND NOT TauxCommFilter;
                DisplayRib := LPaymentMethod."LCR NA" AND NOT TauxCommFilter;


                IF "Sales Invoice Header"."Shipping Agent Code" = '' THEN
                    RecTransporteur.INIT()
                ELSE
                    RecTransporteur.GET("Sales Invoice Header"."Shipping Agent Code");

                // AD Le 26-01-2017 => FE20170109
                LibTransporteur := RecTransporteur.Name;
                IF LPrestation.GET(RecTransporteur.Code, "Sales Invoice Header"."Shipping Agent Service") THEN
                    LibTransporteur += ' / ' + "Sales Invoice Header"."Shipping Agent Service";



                IsExport := (CompanyInfo."Country/Region Code" <> "Sales Invoice Header"."Bill-to Country/Region Code") AND
                            ("Sales Invoice Header"."Bill-to Country/Region Code" <> '');

                // AD Le 06-01-2016 => 7FONS
                CLEAR(TxtNoLotLAD);
                TxtNoLotLAD := "Sales Invoice Header"."Lot Validation VPC";
                LFac.SETFILTER("Lot Validation VPC", "Sales Invoice Header"."Lot Validation VPC");
                TxtNoLotLAD += '-' + FORMAT(LFac.COUNT);
                nbFro := 0;
                LFac.FINDFIRST();
                REPEAT
                    LLigFac.SETRANGE("Document No.", LFac."No.");
                    LLigFac.SETRANGE(Type, LLigFac.Type::Item);
                    LLigFac.SETRANGE("Type Produit", LLigFac."Type Produit"::Fromage);
                    LLigFac.CALCSUMS(Quantity);
                    nbFro += LLigFac.Quantity;
                UNTIL LFac.NEXT() = 0;
                TxtNoLotLAD += '-' + FORMAT(nbFro);

            end;

            // trigger OnPreDataItem()
            // begin
            //     // AD Le 14-01-2014
            //     FILTERGROUP(1);
            //     SETRANGE("company code",managementCompany.CodeSociétéEnCours);
            //     FILTERGROUP(0);
            //     // FIN AD Le 14-01-2014

            //     //"Sales Invoice Header".SETCURRENTKEY("Salesperson Code");
            // end;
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
                    field(IncludeShipmentNo; IncludeShptNo)
                    {
                        Caption = 'Include Shipment No.';
                        ApplicationArea = All;
                    }
                    field(DisplayAsmInformation; DisplayAssemblyInformation)
                    {
                        Caption = 'Show Assembly Components';
                        ApplicationArea = All;
                    }
                    field("Imprimer logo sociétè"; "Imprimer logo sociétè")
                    {
                        Caption = 'Imprimer logo sociétè';
                        ApplicationArea = All;
                    }
                    field("Forcer Affichage à 'Facture'"; "Forcer Affichage à 'Facture'")
                    {
                        Caption = 'Forcer Affichage à ''Facture''';
                        ApplicationArea = All;
                    }
                    field(TauxCommFilter; TauxCommFilter)
                    {
                        Caption = 'Taux de comm.';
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
        end;
    }

    labels
    {
        Datefacture = 'Date de facture';
        Dateéchéance = 'Date d''échéance';
        phraseMultiPaiment = 'Attention les traites suivantes ne seront pas rapellées dans les relevés.';
        PhraseReglementaire = 'Pas d’escompte pour paiement anticipé. Tva  acquittée sur les débits. Toute somme non payée à l’échéance entraine l’application de pénalités d’un montant égal à 1.5 fois le taux de l’intérêt légal, et s’y ajoute le versement d’une indemnité de frais de recouvrement de 40€ht.';
        NoCommande = 'Commande';
        Interlocuteur = 'Votre interlocuteur';
        Against_this_BILL_noted_as_NO_CHARGES_please_pay_the_indicated_sum_below_for_order_ofCaption = 'Against this BILL noted as NO CHARGES Please pay the indicated sum below for order of :';
        PrixTailleCaption = 'Prix taille';
        TariffNoCaption = 'Nomenclature douanière';
    }

    trigger OnInitReport()
    var
        LLotLad: Record "Lot VPC";
    begin
        GLSetup.GET();
        CompanyInfo.GET();
        SalesSetup.GET();
        CompanyInfo1.GET();
        CompanyInfo1.CALCFIELDS(Picture);

        NombredelignepossibleparPage := 25;
        NombredelignepossibleparPagePleine := 39;

        //CompanyInfo.VerifyAndSetPaymentInfo;
        CASE SalesSetup."Logo Position on Documents" OF
            SalesSetup."Logo Position on Documents"::Left:
                BEGIN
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

        "Imprimer logo sociétè" := TRUE;
    end;

    trigger OnPreReport()
    begin

        IF NOT CurrReport.USEREQUESTPAGE THEN
            InitLogInteraction;
    end;

    var
        Text000: Label 'Salesperson';
        Text001: Label 'Total %1';
        Text002: Label 'Total %1 Incl. VAT';
        Text003: Label 'COPY';
        Text004: Label 'Sales - Invoice %1';
        PageCaptionCap: Label 'Page %1 of %2';
        Text006: Label 'Total %1 Excl. VAT';
        GLSetup: Record "General Ledger Setup";
        ShipmentMethod: Record "Shipment Method";
        PaymentTerms: Record "Payment Terms";
        SalesPurchPerson: Record "Salesperson/Purchaser";
        CompanyInfo: Record "Company Information";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        CompanyInfo3: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        TrackingSpecBuffer: Record "Item Ledger Entry" temporary;
        Cust: Record Customer;
        VATAmountLine: Record "VAT Amount Line" temporary;
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        RespCenter: Record "Responsibility Center";
        GLanguage: Codeunit Language;
        CurrExchRate: Record "Currency Exchange Rate";
        TempPostedAsmLine: Record "Posted Assembly Line" temporary;
        VATClause: Record "VAT Clause";
        SalesInvCountPrinted: Codeunit "Sales Inv.-Printed";
        FormatAddr: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        SalesShipmentBuffer: Record "Sales Shipment Buffer" temporary;
        PostedShipmentDate: Date;
        CustAddr: array[8] of Text[50];
        ShipToAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        OrderNoText: Text[80];
        SalesPersonText: Text[30];
        VATNoText: Text[80];
        ReferenceText: Text[80];
        TotalText: Text[50];
        TotalExclVATText: Text[50];
        TotalInclVATText: Text[50];
        MoreLines: Boolean;
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        CopyText: Text[30];
        ShowShippingAddr: Boolean;
        i: Integer;
        NextEntryNo: Integer;
        FirstValueEntryNo: Integer;
        DimText: Text[120];
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        Continue: Boolean;
        LogInteraction: Boolean;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VALSpecLCYHeader: Text[80];
        Text007: Label 'VAT Amount Specification in ';
        Text008: Label 'Local Currency';
        VALExchRate: Text[50];
        Text009: Label 'Exchange rate: %1/%2';
        CalculatedExchRate: Decimal;
        Text010: Label 'Sales - Prepayment Invoice %1';
        OutputNo: Integer;
        TotalSubTotal: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalAmountVAT: Decimal;
        TotalInvoiceDiscountAmount: Decimal;
        TotalPaymentDiscountOnVAT: Decimal;
        Text10800: Label 'ShipmentNo';
        ShipmentInvoiced: Record "Shipment Invoiced";
        NoShipmentNumLoop: Integer;
        NoShipmentDatas: array[3] of Text[20];
        NoShipmentText: Text[30];
        IncludeShptNo: Boolean;
        GetTotalLineAmount: Decimal;
        GetTotalInvDiscAmount: Decimal;
        GetTotalAmount: Decimal;
        GetTotalAmountIncVAT: Decimal;
        LogInteractionEnable: Boolean;
        DisplayAssemblyInformation: Boolean;
        PhoneNoCaptionLbl: Label 'Phone No.';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        GiroNoCaptionLbl: Label 'Giro No.';
        BankNameCaptionLbl: Label 'Bank';
        BankAccNoCaptionLbl: Label 'Account No.';
        DueDateCaptionLbl: Label 'Due Date';
        InvoiceNoCaptionLbl: Label 'Invoice No.';
        PostingDateCaptionLbl: Label 'Posting Date';
        HdrDimsCaptionLbl: Label 'Header Dimensions';
        UnitPriceCaptionLbl: Label 'Unit Price';
        DiscPercentCaptionLbl: Label 'Discount %';
        AmtCaptionLbl: Label 'Amount';
        VATClausesCap: Label 'VAT Clause';
        PostedShpDateCaptionLbl: Label 'Posted Shipment Date';
        InvDiscAmtCaptionLbl: Label 'Inv. Discount Amount';
        SubtotalCaptionLbl: Label 'Subtotal';
        PmtDiscVATCaptionLbl: Label 'Payment Discount on VAT';
        ShpCaptionLbl: Label 'Shipment';
        LineDimsCaptionLbl: Label 'Line Dimensions';
        VATPercentCaptionLbl: Label 'VAT %';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATAmtCaptionLbl: Label 'VAT Amount';
        VATAmtSpecCaptionLbl: Label 'VAT Amount Specification';
        VATIdentCaptionLbl: Label 'VAT Identifier';
        InvDiscBaseAmtCaptionLbl: Label 'Invoice Discount Base Amount';
        LineAmtCaptionLbl: Label 'Line Amount';
        InvDiscAmtCaption1Lbl: Label 'Invoice Discount Amount';
        TotalCaptionLbl: Label 'Total';
        ShiptoAddrCaptionLbl: Label 'Ship-to Address';
        PmtTermsDescCaptionLbl: Label 'Payment Terms';
        ShpMethodDescCaptionLbl: Label 'Shipment Method';
        HomePageCaptionCap: Label 'Home Page';
        EMailCaptionLbl: Label 'E-Mail';
        DocDateCaptionLbl: Label 'Document Date';
        NombredelignepossibleparPage: Integer;
        NombreDeLigneImprimer: Integer;
        NombredelignepossibleparPagePleine: Integer;
        [SecurityFiltering(SecurityFilter::Ignored)]
        BufferPaiment: Record "Payment Post. Buffer" temporary;
        /*   managementCompany: Codeunit 60021;
          RecSocNavi: Record 60030; */
        "Imprimer logo sociétè": Boolean;
        ItemTrackingMgt: Codeunit "Item Tracking Doc. Management";
        TrackingSpecCount: Integer;
        ShowTotal: Boolean;
        ItemTrackingAppendix: Report "Item Tracking Appendix";
        ShowGroup: Boolean;
        NombredeNoseerie: Integer;
        "CoordonnéesBancaires": Text[1024];
        ESK001: Label 'Nos coordonnées bancaires : %2 -  IBAN : %1 - SWIFT : %3';
        OrderNoLbl: Label 'Commande';
        BaseLivraison: Text[250];
        ESK002: Label '*** Livraison à : %1 - %2 ***';
        PaiementTermsMethod: Text[1024];
        ESK003: Label 'Par %1 à %2';
        "Forcer Affichage à 'Facture'": Boolean;
        ESK004: Label 'Votre interlocuteur : %1';
        Desc_SalesInvLine: Text[150];
        ItemNo: Code[20];
        RecCustomer: Record Customer;
        SellToAddr: array[8] of Text[50];
        SelltoAddrCaptionLbl: Label 'Commandé par';
        Text011: Label 'Amount';
        ACCEPTANCE_or_ENDORSMENTCaptionLbl: Label 'ACCEPTANCE or ENDORSMENT';
        of_DRAWEECaptionLbl: Label 'of DRAWEE', Comment = 'NAME and ADDRESS of DRAWEE';
        Stamp_Allow_and_SignatureCaptionLbl: Label 'Stamp Allow and Signature';
        ADDRESSCaptionLbl: Label 'ADDRESS', Comment = 'Translate address and uppecase the result';
        NAME_andCaptionLbl: Label 'NAME and';
        Value_in__CaptionLbl: Label 'Value in :';
        DRAWEE_R_I_B_CaptionLbl: Label 'DRAWEE R.I.B.';
        DOMICILIATIONCaptionLbl: Label 'DOMICILIATION', Comment = 'Translate domiciliation and uppecase the result';
        TOCaptionLbl: Label 'TO';
        ONCaptionLbl: Label 'ON';
        AMOUNT_FOR_CONTROLCaptionLbl: Label 'AMOUNT FOR CONTROL';
        CREATION_DATECaptionLbl: Label 'CREATION DATE';
        DUE_DATECaptionLbl: Label 'DUE DATE';
        DRAWEE_REF_CaptionLbl: Label 'DRAWEE REF.';
        BILLCaptionLbl: Label 'BILL';
        IssueCity: Text[30];
        IssueDate: Date;
        AmountText: Text[30];
        Amount: Decimal;
        TVAIntraAmount: Decimal;
        PostingDate: Date;
        CODE_ETABLCaptionLbl: Label 'Code Etabl.';
        CODE_GUICHETCaptionLbl: Label 'Code guichet';
        NO_DE_COMPTECaptionLbl: Label 'N° de compte';
        CLE_R_I_B_CpationLbl: Label 'Clé RIB';
        CustomerBankAccount: Record "Customer Bank Account";
        NoSerieSpecialCaptionLbl: Label 'SERIE';
        RecTransporteur: Record "Shipping Agent";
        ShippingAgentNameCaptionLbl: Label 'Transporteur';
        TauxCommFilter: Boolean;
        TauxComm: Text[20];
        DisplayRib: Boolean;
        txtEan13Compo: array[5] of Text[13];
        PrixTaille: array[5] of Decimal;
        TotalTaille: Decimal;
        TariffNo: Code[20];
        IsExport: Boolean;
        TvaCaptionLbl: Label 'Tva';
        TauxCommCaption: Text[20];
        ProduitCatalogueLbl: Label 'CATALOG PRODUCT';
        MontantComm: Decimal;
        MontantCommCaptionLbl: Label 'Montant comm.';
        textremise: Text;
        AfficheRecapPaiement: Text;
        TextPoidsNet: Text;
        TextPoidsBrut: Text;
        CustomerNoLbl: Label 'N° Client';
        SoldeDu: Label 'SOLDE ACTUEL : Il vous reste à régler';
        SoldeTrop: Label 'SOLDE ACTUEL : Vous avez payé en trop';
        SoldeDuLbl: Text;
        TextNbArticle: Text;
        SoldeOk: Label 'SOLDE ACTUEL';
        TextBio: Label '*Bio : Produits issus de l''agriculture biologique certifiés par FR-BIO-01 (Ecocert SAS F-32600 L''ISLE JOURDAIN)';
        ModerRgltCpt: Label 'Mode de règlement';
        TxtPiedRglt: Label '** Si vous devez moins de 6,50 €, vous pouvez attendre votre prochaine commande pour régler votre solde. Si vous devez plus, merci d''inscrire au dos de votre chèque les références suivantes : %1 / %2.';
        TxtNoLotLAD: Text[50];
        LibTransporteur: Text[50];
    //    GligneTVAIntra: Boolean;

    procedure InitLogInteraction()
    begin
        LogInteraction := SegManagement.FindInteractionTemplateCode(Enum::"Interaction Log Entry Document Type"::"Sales Inv.") <> '';
    end;

    procedure FindPostedShipmentDate(): Date
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentBuffer2: Record "Sales Shipment Buffer" temporary;
    begin
        NextEntryNo := 1;
        IF "Sales Invoice Line"."Shipment No." <> '' THEN
            IF SalesShipmentHeader.GET("Sales Invoice Line"."Shipment No.") THEN
                EXIT(SalesShipmentHeader."Posting Date");

        IF "Sales Invoice Header"."Order No." = '' THEN
            EXIT("Sales Invoice Header"."Posting Date");

        CASE "Sales Invoice Line".Type OF
            "Sales Invoice Line".Type::Item:
                GenerateBufferFromValueEntry("Sales Invoice Line");
            "Sales Invoice Line".Type::"G/L Account", "Sales Invoice Line".Type::Resource,
          "Sales Invoice Line".Type::"Charge (Item)", "Sales Invoice Line".Type::"Fixed Asset":
                GenerateBufferFromShipment("Sales Invoice Line");
            "Sales Invoice Line".Type::" ":
                EXIT(0D);
        END;

        SalesShipmentBuffer.RESET();
        SalesShipmentBuffer.SETRANGE("Document No.", "Sales Invoice Line"."Document No.");
        SalesShipmentBuffer.SETRANGE("Line No.", "Sales Invoice Line"."Line No.");
        IF SalesShipmentBuffer.FIND('-') THEN BEGIN
            SalesShipmentBuffer2 := SalesShipmentBuffer;
            IF SalesShipmentBuffer.NEXT() = 0 THEN BEGIN
                SalesShipmentBuffer.GET(
                  SalesShipmentBuffer2."Document No.", SalesShipmentBuffer2."Line No.", SalesShipmentBuffer2."Entry No.");
                SalesShipmentBuffer.DELETE;
                EXIT(SalesShipmentBuffer2."Posting Date");
            END;
            SalesShipmentBuffer.CALCSUMS(Quantity);
            IF SalesShipmentBuffer.Quantity <> "Sales Invoice Line".Quantity THEN BEGIN
                SalesShipmentBuffer.DELETEALL();
                EXIT("Sales Invoice Header"."Posting Date");
            END;
        END ELSE
            EXIT("Sales Invoice Header"."Posting Date");
    end;

    procedure GenerateBufferFromValueEntry(SalesInvoiceLine2: Record "Sales Invoice Line")
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := SalesInvoiceLine2."Quantity (Base)";
        ValueEntry.SETCURRENTKEY("Document No.");
        ValueEntry.SETRANGE("Document No.", SalesInvoiceLine2."Document No.");
        ValueEntry.SETRANGE("Posting Date", "Sales Invoice Header"."Posting Date");
        ValueEntry.SETRANGE("Item Charge No.", '');
        ValueEntry.SETFILTER("Entry No.", '%1..', FirstValueEntryNo);
        IF ValueEntry.FIND('-') THEN
            REPEAT
                IF ItemLedgerEntry.GET(ValueEntry."Item Ledger Entry No.") THEN BEGIN
                    IF SalesInvoiceLine2."Qty. per Unit of Measure" <> 0 THEN
                        Quantity := ValueEntry."Invoiced Quantity" / SalesInvoiceLine2."Qty. per Unit of Measure"
                    ELSE
                        Quantity := ValueEntry."Invoiced Quantity";
                    AddBufferEntry(
                      SalesInvoiceLine2,
                      -Quantity,
                      ItemLedgerEntry."Posting Date");
                    TotalQuantity := TotalQuantity + ValueEntry."Invoiced Quantity";
                END;
                FirstValueEntryNo := ValueEntry."Entry No." + 1;
            UNTIL (ValueEntry.NEXT() = 0) OR (TotalQuantity = 0);
    end;

    procedure GenerateBufferFromShipment(SalesInvoiceLine: Record "Sales Invoice Line")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine2: Record "Sales Invoice Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        TotalQuantity: Decimal;
        Quantity: Decimal;
    begin
        TotalQuantity := 0;
        SalesInvoiceHeader.SETCURRENTKEY("Order No.");
        SalesInvoiceHeader.SETFILTER("No.", '..%1', "Sales Invoice Header"."No.");
        SalesInvoiceHeader.SETRANGE("Order No.", "Sales Invoice Header"."Order No.");
        IF SalesInvoiceHeader.FIND('-') THEN
            REPEAT
                SalesInvoiceLine2.SETRANGE("Document No.", SalesInvoiceHeader."No.");
                SalesInvoiceLine2.SETRANGE("Line No.", SalesInvoiceLine."Line No.");
                SalesInvoiceLine2.SETRANGE(Type, SalesInvoiceLine.Type);
                SalesInvoiceLine2.SETRANGE("No.", SalesInvoiceLine."No.");
                SalesInvoiceLine2.SETRANGE("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
                IF SalesInvoiceLine2.FIND('-') THEN
                    REPEAT
                        TotalQuantity := TotalQuantity + SalesInvoiceLine2.Quantity;
                    UNTIL SalesInvoiceLine2.NEXT() = 0;
            UNTIL SalesInvoiceHeader.NEXT() = 0;

        SalesShipmentLine.SETCURRENTKEY("Order No.", "Order Line No.");
        SalesShipmentLine.SETRANGE("Order No.", "Sales Invoice Header"."Order No.");
        SalesShipmentLine.SETRANGE("Order Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SETRANGE("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentLine.SETRANGE(Type, SalesInvoiceLine.Type);
        SalesShipmentLine.SETRANGE("No.", SalesInvoiceLine."No.");
        SalesShipmentLine.SETRANGE("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
        SalesShipmentLine.SETFILTER(Quantity, '<>%1', 0);

        IF SalesShipmentLine.FIND('-') THEN
            REPEAT
                IF "Sales Invoice Header"."Get Shipment Used" THEN
                    CorrectShipment(SalesShipmentLine);
                IF ABS(SalesShipmentLine.Quantity) <= ABS(TotalQuantity - SalesInvoiceLine.Quantity) THEN
                    TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity
                ELSE BEGIN
                    IF ABS(SalesShipmentLine.Quantity) > ABS(TotalQuantity) THEN
                        SalesShipmentLine.Quantity := TotalQuantity;
                    Quantity :=
                      SalesShipmentLine.Quantity - (TotalQuantity - SalesInvoiceLine.Quantity);

                    TotalQuantity := TotalQuantity - SalesShipmentLine.Quantity;
                    SalesInvoiceLine.Quantity := SalesInvoiceLine.Quantity - Quantity;

                    IF SalesShipmentHeader.GET(SalesShipmentLine."Document No.") THEN BEGIN
                        AddBufferEntry(
                          SalesInvoiceLine,
                          Quantity,
                          SalesShipmentHeader."Posting Date");
                    END;
                END;
            UNTIL (SalesShipmentLine.NEXT() = 0) OR (TotalQuantity = 0);
    end;

    procedure CorrectShipment(var SalesShipmentLine: Record 111)
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine.SETCURRENTKEY("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine.SETRANGE("Shipment No.", SalesShipmentLine."Document No.");
        SalesInvoiceLine.SETRANGE("Shipment Line No.", SalesShipmentLine."Line No.");
        IF SalesInvoiceLine.FIND('-') THEN
            REPEAT
                SalesShipmentLine.Quantity := SalesShipmentLine.Quantity - SalesInvoiceLine.Quantity;
            UNTIL SalesInvoiceLine.NEXT() = 0;
    end;

    procedure AddBufferEntry(SalesInvoiceLine: Record "Sales Invoice Line"; QtyOnShipment: Decimal; PostingDate: Date)
    begin
        SalesShipmentBuffer.SETRANGE("Document No.", SalesInvoiceLine."Document No.");
        SalesShipmentBuffer.SETRANGE("Line No.", SalesInvoiceLine."Line No.");
        SalesShipmentBuffer.SETRANGE("Posting Date", PostingDate);
        IF SalesShipmentBuffer.FIND('-') THEN BEGIN
            SalesShipmentBuffer.Quantity := SalesShipmentBuffer.Quantity + QtyOnShipment;
            SalesShipmentBuffer.MODIFY();
            EXIT;
        END;

        SalesShipmentBuffer."Document No." := SalesInvoiceLine."Document No.";
        SalesShipmentBuffer."Line No." := SalesInvoiceLine."Line No.";
        SalesShipmentBuffer."Entry No." := NextEntryNo;
        SalesShipmentBuffer.Type := SalesInvoiceLine.Type;
        SalesShipmentBuffer."No." := SalesInvoiceLine."No.";
        SalesShipmentBuffer.Quantity := QtyOnShipment;
        SalesShipmentBuffer."Posting Date" := PostingDate;
        SalesShipmentBuffer.INSERT;
        NextEntryNo := NextEntryNo + 1
    end;

    local procedure DocumentCaption() _Result: Text[250]
    var
        Text50001: Label 'Facture N° %1';
        Text50002: Label 'DUPLICATA FACTURE N° %1';
        tmp_SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        IF tmp_SalesInvoiceHeader.GET("Sales Invoice Header"."No.") THEN;

        //IF PageLoop.Number>1 THEN
        // tmp_SalesInvoiceHeader."No. Printed":=1;

        //if UPPERCASE(userID) =  UPPERCASE('capalliance\eskape')  then
        //message('%1',  PageLoop.Number);

        // AD Le 05-01-2014 => SAVEBAG -> Demande de Mme Bertrand
        "Forcer Affichage à 'Facture'" := TRUE;


        IF tmp_SalesInvoiceHeader."No. Printed" = 0 THEN
            _Result := STRSUBSTNO(Text50001, "Sales Invoice Header"."No.")
        ELSE
            _Result := STRSUBSTNO(Text50002, "Sales Invoice Header"."No.");

        IF "Forcer Affichage à 'Facture'" THEN
            _Result := STRSUBSTNO(Text50001, "Sales Invoice Header"."No.");

        EXIT(_Result);

        /*
        IF "Sales Invoice Header"."Prepayment Invoice" THEN
          EXIT(Text010);
        EXIT(Text004);
         */

    end;

    procedure InitializeRequest(NewNoOfCopies: Integer; NewShowInternalInfo: Boolean; NewLogInteraction: Boolean; IncludeShptNo: Boolean; DisplAsmInfo: Boolean)
    begin
        NoOfCopies := NewNoOfCopies;
        ShowInternalInfo := NewShowInternalInfo;
        LogInteraction := NewLogInteraction;
        IncludeShptNo := IncludeShptNo;
        DisplayAssemblyInformation := DisplAsmInfo;
    end;

    procedure CollectAsmInformation()
    var
        ValueEntry: Record "Value Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PostedAsmHeader: Record "Posted Assembly Header";
        PostedAsmLine: Record "Posted Assembly Line";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        TempPostedAsmLine.DELETEALL();
        IF "Sales Invoice Line".Type <> "Sales Invoice Line".Type::Item THEN
            EXIT;
        ValueEntry.SETCURRENTKEY("Document No.");
        ValueEntry.SETRANGE("Document No.", "Sales Invoice Line"."Document No.");
        ValueEntry.SETRANGE("Document Type", ValueEntry."Document Type"::"Sales Invoice");
        ValueEntry.SETRANGE("Document Line No.", "Sales Invoice Line"."Line No.");
        IF NOT ValueEntry.FINDSET() then
            EXIT;
        REPEAT
            IF ItemLedgerEntry.GET(ValueEntry."Item Ledger Entry No.") THEN BEGIN
                IF ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Sales Shipment" THEN BEGIN
                    SalesShipmentLine.GET(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
                    IF SalesShipmentLine.AsmToShipmentExists(PostedAsmHeader) THEN BEGIN
                        PostedAsmLine.SETRANGE("Document No.", PostedAsmHeader."No.");
                        IF PostedAsmLine.FINDSET() then
                            REPEAT
                                TreatAsmLineBuffer(PostedAsmLine);
                            UNTIL PostedAsmLine.NEXT() = 0;
                    END;
                END;
            END;
        UNTIL ValueEntry.NEXT() = 0;
    end;

    procedure TreatAsmLineBuffer(PostedAsmLine: Record "Posted Assembly Line")
    begin
        CLEAR(TempPostedAsmLine);
        TempPostedAsmLine.SETRANGE(Type, PostedAsmLine.Type);
        TempPostedAsmLine.SETRANGE("No.", PostedAsmLine."No.");
        TempPostedAsmLine.SETRANGE("Variant Code", PostedAsmLine."Variant Code");
        TempPostedAsmLine.SETRANGE(Description, PostedAsmLine.Description);
        TempPostedAsmLine.SETRANGE("Unit of Measure Code", PostedAsmLine."Unit of Measure Code");
        IF TempPostedAsmLine.FINDFIRST() THEN BEGIN
            TempPostedAsmLine.Quantity += PostedAsmLine.Quantity;
            TempPostedAsmLine.MODIFY();
        END ELSE BEGIN
            CLEAR(TempPostedAsmLine);
            TempPostedAsmLine := PostedAsmLine;
            TempPostedAsmLine.INSERT;
        END;
    end;

    procedure GetUOMText(UOMCode: Code[10]): Text[10]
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

    procedure ChargerMultiEcheance()
    var
        NbDAteEch: Integer;
        TabDateEch: array[5] of Date;
        TabMontantEch: array[5] of Decimal;
        Index: Integer;
        "MontantDerniereEchéance": Decimal;
    begin
        /*
        BufferPaiment.DELETEALL();
        IF NOT "Sales Invoice Header"."Multi Echéance" THEN
        EXIT;
        WITH "Sales Invoice Header" DO
        BEGIN
              NbDAteEch:=0;
              TabDateEch[1]:="Due Date";
              TabDateEch[2]:="Due date 2";
              TabDateEch[3]:="Due date 3";
              TabDateEch[4]:="Due date 4";
              TabDateEch[5]:="Due date 5";
        
              TabMontantEch[1] := ROUND("% Due 1" * ABS(TotalAmountInclVAT)/100,0.01);
              TabMontantEch[2] := ROUND("% Due 2" * ABS(TotalAmountInclVAT)/100,0.01);
              TabMontantEch[3] := ROUND("% Due 3" * ABS(TotalAmountInclVAT)/100,0.01);
              TabMontantEch[4] := ROUND("% Due 4" * ABS(TotalAmountInclVAT)/100,0.01);
              TabMontantEch[5] := ROUND("% Due 5" * ABS(TotalAmountInclVAT)/100,0.01);
        
             //Trouver le Nb D'echéance
              FOR Index:=1 TO 5 DO
               IF TabMontantEch[Index]<>0 THEN NbDAteEch:=Index;
        
        
            //faire en sorte que la sommes des échéances soit egal au TTC -> La différence doit ce faire a la derniere echéance
            MontantDerniereEchéance:=ABS(TotalAmountInclVAT);
        
            FOR Index:=1 TO (NbDAteEch-1) DO
               MontantDerniereEchéance:=MontantDerniereEchéance-TabMontantEch[Index];
        
           TabMontantEch[NbDAteEch] := MontantDerniereEchéance;
        
           //Création des lignes
           FOR  Index:=1 TO NbDAteEch DO
             BEGIN
              BufferPaiment."Due Date":=TabDateEch[Index];
              BufferPaiment.Amount:= TabMontantEch[Index];
              BufferPaiment.INSERT;
             END;
          END;
        */

    end;

    procedure FormatRemise() retour: Text[20]
    begin
        IF "Sales Invoice Line"."Line Discount %" = 0 THEN
            EXIT('');

        IF "Sales Invoice Line"."Line Discount %" = 100 THEN
            EXIT('Gratuit');


        IF "Sales Invoice Line"."Line Discount 1 %" <> 0 THEN
            retour := FORMAT("Sales Invoice Line"."Line Discount 1 %");

        IF "Sales Invoice Line"."Line Discount 2 %" <> 0 THEN BEGIN
            IF retour <> '' THEN
                retour += '+';
            retour += FORMAT("Sales Invoice Line"."Line Discount 2 %");
        END;

        IF "Sales Invoice Line"."Line Discount 3 %" <> 0 THEN BEGIN
            IF retour <> '' THEN
                retour += '+';
            retour += FORMAT("Sales Invoice Line"."Line Discount 3 %");
        END;

        // ANI Le 28-01-2015 => Remise ligne si remise 1/2/3 non utilisé
        IF (retour = '') AND ("Sales Invoice Line"."Line Discount %" <> 0) THEN
            retour := FORMAT("Sales Invoice Line"."Line Discount %");
    end;

    local procedure BillDocumentCaption() _Result: Text[250]
    var
        Text50001: Label 'Traite sur facture %1';
        tmp_SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        IF tmp_SalesInvoiceHeader.GET("Sales Invoice Header"."No.") THEN;

        _Result := STRSUBSTNO(Text50001, "Sales Invoice Header"."No.");

        EXIT(_Result);
    end;
}

