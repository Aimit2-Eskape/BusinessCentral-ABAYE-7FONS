report 50033 "Whse. - Shipment ESK"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Whse. - Shipment.rdlc';
    Caption = 'Whse. - Shipment';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Warehouse Shipment Header"; "Warehouse Shipment Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            column(HeaderNo_WhseShptHeader; "No.")
            {
            }
            column(ShipToAddr1_WhseShptHeader; ShipToAddr[1])
            {
            }
            column(ShipToAddr2_WhseShptHeader; ShipToAddr[2])
            {
            }
            column(ShipToAddr3_WhseShptHeader; ShipToAddr[3])
            {
            }
            column(ShipToAddr4_WhseShptHeader; ShipToAddr[4])
            {
            }
            column(ShipToAddr5_WhseShptHeader; ShipToAddr[5])
            {
            }
            column(ShipToAddr6_WhseShptHeader; ShipToAddr[6])
            {
            }
            column(ShipToAddr7_WhseShptHeader; ShipToAddr[7])
            {
            }
            column(ShipToAddr8_WhseShptHeader; ShipToAddr[8])
            {
            }
            column(SellToCustomerNo_SaleHeader; RecSaleHeader."Sell-to Customer No.")
            {
                IncludeCaption = true;
            }
            /*  column(CodeBarrePicture;CodeBarre.Blob)
             {
             } */
            dataitem(Integer; Integer)
            {
                DataItemTableView = SORTING(Number)
                                    WHERE(Number = CONST(1));
                column(CompanyName; COMPANYNAME)
                {
                }
                column(TodayFormatted; FORMAT(TODAY, 0, 4))
                {
                }
                column(AssUid__WhseShptHeader; "Warehouse Shipment Header"."Assigned User ID")
                {
                    IncludeCaption = true;
                }
                column(HrdLocCode_WhseShptHeader; "Warehouse Shipment Header"."Location Code")
                {
                    IncludeCaption = true;
                }
                column(HeaderNo1_WhseShptHeader; "Warehouse Shipment Header"."No.")
                {
                    IncludeCaption = true;
                }
                column(DocNo_WhseShptHeader; "Warehouse Shipment Header"."External Document No.")
                {
                    IncludeCaption = true;
                }
                column(Show1; NOT Location."Bin Mandatory")
                {
                }
                column(Show2; Location."Bin Mandatory")
                {
                }
                column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
                {
                }
                column(WarehouseShipmentCaption; STRSUBSTNO(WarehouseShipmentCaptionLbl, "Warehouse Shipment Header"."No."))
                {
                }
                column(ShipmentMethodCaption; ShipmentMethodCaptionLbl)
                {
                }
                column(ShipmentMethodCode_WhseShptHeader; "Warehouse Shipment Header"."Shipment Method Code")
                {
                }
                column(ShptMethodDesc; ShptMethodDesc)
                {
                }
                column(ItemNoCaption_WhseShptLine; "Warehouse Shipment Line".FIELDCAPTION("Item No."))
                {
                }
                column(NoRecepisseCaption; NoRecepisseCaptionLbl)
                {
                }
                column(NoSerieSpecialCaption; NoSerieSpecialCaptionLbl)
                {
                }
                dataitem("Warehouse Shipment Line"; "Warehouse Shipment Line")
                {
                    DataItemLink = "No." = FIELD("No.");
                    DataItemLinkReference = "Warehouse Shipment Header";
                    DataItemTableView = SORTING("No.", "Sorting Sequence No.");
                    column(ShelfNo_WhseShptLine; "Shelf No.")
                    {
                        IncludeCaption = true;
                    }
                    column(ItemNo_WhseShptLine; ItemNo)
                    {
                    }
                    column(Variant_WhseShptLine; "Variant Code")
                    {
                        IncludeCaption = true;
                    }
                    column(Desc_WhseShptLine; Description)
                    {
                        IncludeCaption = true;
                    }
                    column(Desc2_WhseShptLine; "Description 2")
                    {
                        IncludeCaption = true;
                    }
                    column(UomCode_WhseShptLine; "Unit of Measure Code")
                    {
                        IncludeCaption = true;
                    }
                    column(LocCode_WhseShptLine; "Location Code")
                    {
                        IncludeCaption = true;
                    }
                    column(RefFrn; RefFrn)
                    {
                        Description = 'Ref Fournisseur';
                    }
                    column(Qty_WhseShptLine; "Qty. Outstanding")
                    {
                        IncludeCaption = true;
                    }
                    column(QtyToShip_WhseShptLine; "Qty. to Ship")
                    {
                        IncludeCaption = true;
                    }
                    column(SourceNo_WhseShptLine; "Source No.")
                    {
                        IncludeCaption = true;
                    }
                    column(SourceDoc_WhseShptLine; "Source Document")
                    {
                        IncludeCaption = true;
                    }
                    column(LineNo_WhseShptLine; "Line No.")
                    {
                        IncludeCaption = true;
                    }
                    column(ZoneCode_WhseShptLine; "Zone Code")
                    {
                        IncludeCaption = true;
                    }
                    column(BinCode_WhseShptLine; "Bin Code")
                    {
                        IncludeCaption = true;
                    }
                    column(Weight_WhseShptLine; Weight)
                    {
                        IncludeCaption = true;
                    }
                    column(NomExpedition; NomExpédition)
                    {
                    }
                    column(SrcNo_WhseShptLine; "Source No.")
                    {
                        IncludeCaption = true;
                    }
                    column(LineNumber; LineNumber)
                    {
                    }
                    column(DateDepart; FORMAT(DateDepart, 0, 4))
                    {
                    }
                    column(NoSerieSpecial; "N° Série Spécial")
                    {
                    }
                    column("DateLivraisonDemandée"; FORMAT(DateLivraisonDemandée, 0, 4))
                    {
                    }
                    column(ExternalDocNo; ExternalDocNo)
                    {
                    }
                    column(Gencod; Gencod)
                    {
                    }
                    column(NoLotPrev; NoLotPrev)
                    {
                    }
                    column(DluoPrev; FORMAT(DLUOPrev))
                    {
                    }
                    column(NbColisTheoligne; NbColisTheoligne)
                    {
                    }
                    dataitem("Assembly Line"; "Assembly Line")
                    {
                        column(No_AssemblyLine; "No.")
                        {
                        }
                        column(Desc_AssemblyLine; Description)
                        {
                        }
                        column(Desc2_AssemblyLine; "Description 2")
                        {
                        }
                        column(QtyPerUnit_AssemblyLine; "Quantity per")
                        {
                        }
                        column(QtyExp_AssemblyLine; QtyExpAssLine)
                        {
                            DecimalPlaces = 0 : 0;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            QtyExpAssLine := "Quantity per" * "Warehouse Shipment Line"."Qty. to Ship";
                        end;

                        trigger OnPreDataItem()
                        begin
                            IF "Warehouse Shipment Line"."Source Type" <> 37 THEN CurrReport.BREAK();

                            AssToOrdLink.RESET();
                            AssToOrdLink.SETRANGE("Document Type", AssToOrdLink."Document Type"::Order);
                            AssToOrdLink.SETRANGE("Document No.", "Warehouse Shipment Line"."Source No.");
                            AssToOrdLink.SETRANGE("Document Line No.", "Warehouse Shipment Line"."Source Line No.");

                            IF AssToOrdLink.FINDFIRST() THEN BEGIN
                                "Assembly Line".RESET();
                                "Assembly Line".SETRANGE("Document Type", AssToOrdLink."Assembly Document Type");
                                "Assembly Line".SETRANGE("Document No.", AssToOrdLink."Assembly Document No.");
                            END ELSE
                                CurrReport.BREAK();

                        end;
                    }
                    dataitem(SalesCommentLine; "Sales Comment Line")
                    {
                        DataItemLink = "No." = FIELD("Source No."),
                                       "Document Line No." = FIELD("Source Line No.");
                        DataItemLinkReference = "Warehouse Shipment Line";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                            WHERE("Document Type" = CONST(Order),
                                                  "Print Wharehouse Shipment" = CONST(true),
                                                  "Document Line No." = FILTER(<> 0));
                        column(CommentLine_SalesCommentLine; Comment)
                        {
                        }
                    }
                    dataitem("Sales Comment Line"; "Sales Comment Line")
                    {
                        DataItemLink = "No." = FIELD("Source No.");
                        DataItemLinkReference = "Warehouse Shipment Line";
                        DataItemTableView = SORTING("Document Type", "No.", "Document Line No.", "Line No.")
                                            WHERE("Document Type" = CONST(Order),
                                                  "Print Wharehouse Shipment" = CONST(true),
                                                  "Document Line No." = CONST(0));
                        column(SourceNo_SalesCommentLine; "Warehouse Shipment Header"."No.")
                        {
                        }
                        column(Comment_SalesCommentLine; "Sales Comment Line".Comment)
                        {
                        }
                    }

                    trigger OnAfterGetRecord()
                    var
                        LItem: Record Item;
                        RecSale: Record "Sales Header";
                        LsalesLine: Record "Sales Line";
                    begin
                        GetLocation("Location Code");

                        ItemNo := "Item No.";
                        IF (STRLEN(ItemNo) = 7) THEN
                            ItemNo := COPYSTR(ItemNo, 3, STRLEN(ItemNo) - 2);

                        // AD Le 06-01-2014
                        LItem.GET("Warehouse Shipment Line"."Item No.");
                        RefFrn := LItem.GetRefFournisseur('', "Warehouse Shipment Line"."Variant Code");
                        // FIN AD Le 06-01-2014

                        Gencod := '';
                        NomExpédition := '';
                        CLEAR(LsalesLine);
                        CASE "Warehouse Shipment Line"."Source Document" OF
                            "Warehouse Shipment Line"."Source Document"::"Sales Order":
                                BEGIN
                                    IF RecSale.GET(RecSale."Document Type"::Order, "Warehouse Shipment Line"."Source No.") THEN;
                                    NomExpédition := RecSale."Ship-to Name";
                                    DateDepart := RecSale."Date départ";
                                    DateLivraisonDemandée := RecSale."Requested Delivery Date";
                                    ExternalDocNo := RecSale."External Document No.";
                                    LsalesLine.GET("Warehouse Shipment Line"."Source Subtype", "Warehouse Shipment Line"."Source No.", "Warehouse Shipment Line"."Source Line No.");
                                    Gencod := LsalesLine.Gencod;
                                END;
                        END;

                        NoLotPrev := LItem."No Lot Spécifique par défaut";
                        DLUOPrev := LItem."DLUO par défaut";

                        // ANI: 13-06-2014
                        // Poids estimé
                        PoidsTotalTheorique += ROUND("Warehouse Shipment Line"."Qty. to Ship" * "Warehouse Shipment Line".Weight, 0.01);
                        // Fin ANI: 13-06-2014
                        IF LItem."Sales multiple" = 0 THEN LItem."Sales multiple" := 1;
                        NbColisTheoligne := ROUND("Warehouse Shipment Line"."Qty. to Ship" / LItem."Sales multiple", 1, '>');
                        NbColisTheorique += NbColisTheoligne;

                        LineNumber += 1;
                        NbLigne += 1;
                    end;

                    trigger OnPostDataItem()
                    begin

                    end;

                    trigger OnPreDataItem()
                    begin
                    end;
                }
                dataitem(PoidsTotal; Integer)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(HeaderNo_Total; "Warehouse Shipment Header"."No.")
                    {
                    }
                    column(NbColisTheorique; NbColisTheorique)
                    {
                    }
                    column(PoidsTotalTheorique; PoidsTotalTheorique)
                    {
                    }
                    column(NbLigneTheorique; NbLigne)
                    {
                    }
                    column(ShippingAgentCode_SaleHeader; RecSaleHeader."Shipping Agent Code")
                    {
                        IncludeCaption = true;
                    }
                    column(ShippingAgentServiceCode_SaleHeader; RecSaleHeader."Shipping Agent Service Code")
                    {
                        IncludeCaption = true;
                    }
                }
            }

            trigger OnAfterGetRecord()
            var
                VSourceType: Integer;
                VSourceNo: Code[20];
                LShptMethod: Record "Shipment Method";
                CUExp: Codeunit "Gestion Expeditions";
            begin
                GetLocation("Location Code");

                // ANI: 13-06-2014
                VSourceType := 0;
                VSourceNo := '';
                CLEAR(DateDepart);

                "Warehouse Shipment Header".GetSourceDoc("Warehouse Shipment Header", VSourceType, VSourceNo);

                // Récupération de l'adresse de livraison

                IF VSourceNo <> '' THEN BEGIN
                    RecSaleHeader.RESET();
                    RecSaleHeader.SETRANGE("No.", VSourceNo);
                    IF RecSaleHeader.FINDFIRST() THEN BEGIN
                        FormatAddr.SalesHeaderShipTo(ShipToAddr, ShipToAddr, RecSaleHeader);
                        /*  // PAS CHEZ 7FONS
                        IF RecSaleHeader."Format Etiquette Expédition" <> '' THEN
                          EtqPrdts := CONFIRM('Edition des étiquettes produits ?');
                        */
                    END;
                END;

                // Fin ANI: 13-06-2014

                ShptMethodDesc := '';
                IF LShptMethod.GET("Warehouse Shipment Header"."Shipment Method Code") THEN BEGIN
                    ShptMethodDesc := LShptMethod.Description;
                END;

                //  cduBarcodeMgt.EncodeCode128("No.", 1, FALSE,CodeBarre);
                /*  // PAS CHEZ 7FONS
                // AD Le 09-12-2014
                IF NOT CurrReport.PREVIEW THEN
                  IF CONFIRM('Edition des étiquettes Expédition ?') THEN
                    CUExp.EditerEtqBP("Warehouse Shipment Header", 0);
                */


                LineNumber := 0;
                NbLigne := 0;

            end;
        }
    }

    requestpage
    {
        Caption = 'Whse. - Posted Shipment';

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        QtePrepareeCaption = 'Qté préparée';
        NbCartonCaption = 'Nb carton';
        RefFrnCaption = 'Réf.Fou';
        CodeVarCaption = 'Code var.';
        EmplCaption = 'Empl.';
        QteOuverteCaption = 'Qté';
        QteExpCaption = 'Qté exp.';
        QtéPrépCaption = 'Qté prépa.';
        TransortCaption = 'Transport';
        PreparateurCaption = 'Préparateur';
        NbColisCaption = 'Nb colis réel';
        PoidsEstimeCaption = 'Poids estimé';
        PoidsReelCaption = 'Poids réel';
        NbColisTheoriqueCaption = 'Nb colis théorique';
        DateDepartCaption = 'Date de départ';
        DateLivrDemandéeCaption = 'Date livraison demandée';
        ExternalDocNoCaption = 'No Cde Client';
    }

    var
        Location: Record Location;
        CurrReportPageNoCaptionLbl: Label 'Page';
        WarehouseShipmentCaptionLbl: Label 'Warehouse Shipment';
        RefFrn: Code[20];
        "NomExpédition": Text[60];
        FormatAddr: Codeunit "Format Address";
        ShipToAddr: array[8] of Text[50];
        NbColisTheorique: Integer;
        NbColisTheoligne: Integer;
        PoidsTotalTheorique: Decimal;
        RecSaleHeader: Record "Sales Header";
        //   cduBarcodeMgt: Codeunit 60056;
        CodeBarre: Codeunit "Temp Blob";

        ShipmentMethodCaptionLbl: Label 'Conditions de livraison';
        ShptMethodDesc: Text[50];
        ItemNo: Code[20];
        LineNumber: Integer;
        NoRecepisseCaptionLbl: Label 'N° récépissé';
        DateDepart: Date;
        AssToOrdLink: Record "Assemble-to-Order Link";
        QtyExpAssLine: Decimal;
        NoSerieSpecialCaptionLbl: Label 'SERIE';
        "DateLivraisonDemandée": Date;
        ExternalDocNo: Text[25];
        EtqPrdts: Boolean;
        FichierEtqPrdts: File;
        NomFichierEtqPrdts: Text[250];
        Gencod: Text[20];
        NoLotPrev: Text[20];
        DLUOPrev: Date;
        NbLigne: Integer;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        IF LocationCode = '' THEN
            Location.INIT()
        ELSE
            IF Location.Code <> LocationCode THEN
                Location.GET(LocationCode);
    end;
}

