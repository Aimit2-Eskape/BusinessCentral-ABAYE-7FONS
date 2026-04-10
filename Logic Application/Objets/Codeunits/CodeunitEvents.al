codeunit 50001 "Codeunit Events"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Cust-Check Cr. Limit", OnBeforeSalesHeaderCheck, '', false, false)]
    local procedure CU312_OnBeforeSalesHeaderCheck(var SalesHeader: Record "Sales Header"; var CreditLimitExceeded: Boolean; var IsHandled: Boolean)
    begin
        IF SalesHeader."Nature Commande" = SalesHeader."Nature Commande"::"V.P.C." THEN IsHandled := true; // AD Le 06-06-2016

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Bank Acc. Entry Set Recon.-No.", OnBeforeModifyBankAccReconLine, '', false, false)]
    local procedure CU375_OnBeforeModifyBankAccReconLine(var BankAccReconciliationLine: Record "Bank Acc. Reconciliation Line")
    begin
        //ESK0.1
        BankAccReconciliationLine.Select := FALSE;
        //ESK0.1
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Extended Text", OnSalesCheckIfAnyExtTextAutoText, '', false, false)]
    local procedure CU378_OnSalesCheckIfAnyExtTextAutoText(var SalesHeader: Record "Sales Header"; Unconditionally: Boolean; var ExtendedTextHeader: Record "Extended Text Header"; var MakeUpdateRequired: Boolean; var SalesLine: Record "Sales Line")
    begin
        ExtendedTextHeader.SETRANGE("Nature Commande", SalesHeader."Nature Commande");// AD Le 21-12-2015 => 7FONS

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Shipment Header - Edit", OnBeforeSalesShptHeaderModify, '', false, false)]
    local procedure CU391_OnBeforeSalesShptHeaderModify(var SalesShptHeader: Record "Sales Shipment Header"; FromSalesShptHeader: Record "Sales Shipment Header")
    begin

        // AD Le 12-07-2016 =>
        SalesShptHeader."Shipping Instructions" := FromSalesShptHeader."Shipping Instructions";
        SalesShptHeader."True Weight" := FromSalesShptHeader."True Weight";
        // FIN AD Le 12-07-2016
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeModifySalesDoc, '', false, false)]
    local procedure CU414_OnBeforeModifySalesDoc(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean; var IsHandled: Boolean)
    var
        LSalesLine: Record "Sales Line";
        // LGestionVariante: Codeunit 50000;
        SalesSetup: Record "Sales & Receivables Setup";
        ESK001: Label 'N° de document externe obligatoire !';
        ESK002: Label 'Adresse de facturation non remplie !';
    begin
        SalesSetup.GET();
        // ESKVN 1.0 => Contr“les ESKAPE
        IF SalesHeader."Document Type" <> SalesHeader."Document Type"::Invoice THEN
            IF (SalesSetup."Ext. Doc. No. Mandatory") AND (SalesHeader."External Document No." = '') THEN
                ERROR(ESK001);

        IF (SalesHeader."Bill-to Name" = '') AND (SalesHeader."Bill-to Address" = '') AND (SalesHeader."Bill-to Address 2" = '')
           AND (SalesHeader."Bill-to City" = '') THEN
            ERROR(ESK002);

        // TESTFIELD ("Salesperson Code"); AD Le 28-06-2015 => Pas utile chez SAVEBAG
        LSalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
        LSalesLine.SETRANGE("Document No.", SalesHeader."No.");
        LSalesLine.SETRANGE(Type, LSalesLine.Type::Item);
        IF LSalesLine.FINDFIRST() THEN
            REPEAT
                LSalesLine.TESTFIELD("No.");
                // AD Le 03-11-2014 => SAVEBAG -> Gestion des variantes
                // LGestionVariante.VarianteObligatoire(LSalesLine."No.", LSalesLine."Variant Code", 0);
                // ESKVN1.0 => Gestion des variantes sur les assemblages
                // rec_AssemblyLine.RESET();
                // IF LSalesLine.GetAssemblyLine(rec_AssemblyLine, TRUE) THEN BEGIN // ParamŠtre TRUE ne renvoit que les lignes de type article
                //     rec_AssemblyLine.FINDSET();
                //     REPEAT
                //         LGestionVariante.VarianteObligatoire(rec_AssemblyLine."No.", rec_AssemblyLine."Variant Code", 0);
                //     UNTIL rec_AssemblyLine.NEXT() = 0;
                // END;
                // ESKVN1.0 => Gestion des variantes sur les assemblages
                LSalesLine.TESTFIELD(Quantity);
            UNTIL LSalesLine.NEXT() = 0;
        // FIN ESKVN 1.0


    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustCont-Update", OnInsertNewContactOnBeforeAssignNo, '', false, false)]
    local procedure CU5056_OnInsertNewContactOnBeforeAssignNo(var Contact: Record Contact; Customer: Record Customer; var IsHandled: Boolean)
    begin
        IsHandled := true;
        Contact."No." := Customer."No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Posting Management", OnBeforeTestPostedWhseShipmentLine, '', false, false)]
    local procedure CU5817_OnBeforeTestPostedWhseShipmentLine(SourceID: Code[20]; SourceRefNo: Integer; SourceSubtype: Integer; SourceType: Integer; UndoID: Code[20]; UndoLineNo: Integer; UndoType: Integer; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Where-Used Management", OnBeforeWhereUsedListInsert, '', false, false)]
    local procedure CU99000770_OnBeforeWhereUsedListInsert(var WhereUsedLine: Record "Where-Used Line"; var CalcDate: Date; var ItemAssembly: Record Item; var Quantity: Decimal)
    begin
        WhereUsedLine."Description 2" := ItemAssembly."Description 2"; // AD Le 23-03-2015
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", OnTransferBOMProcessItemOnBeforeGetPlanningParameters, '', false, false)]
    local procedure CU99000773_OnTransferBOMProcessItemOnBeforeGetPlanningParameters(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line"; StockkeepingUnit: Record "Stockkeeping Unit")
    begin
        // AD Le 17-11-2014
        ProdOrderComponent."Code edition" := ProductionBOMLine."Code edition";
        ProdOrderComponent."Emporte piece" := ProductionBOMLine."Emporte piece";
        ProdOrderComponent."Nombre CC" := ProductionBOMLine."Nombre CC";
        ProdOrderComponent."Nombre SM" := ProductionBOMLine."Nombre SM";
        ProdOrderComponent.Nombre := ProductionBOMLine.Nombre;
        ProdOrderComponent.Dimension := ProductionBOMLine.Dimension;
        ProdOrderComponent."Description 2" := ProductionBOMLine."Description 2";
        // FIN AD Le 17-11-2014
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Line Management", OnAfterSetLinkToBOM, '', false, false)]
    local procedure CU905_OnAfterSetLinkToBOM(var BOMComponent: Record "BOM Component"; var AssemblyHeader: Record "Assembly Header")
    begin
        BOMComponent.SETFILTER("Parent Variant Code", '%1|%2', '', AssemblyHeader."Variant Code"); // AD Le 29-01-2015 => Pour Faire des kits a la variante
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Line Management", OnBeforeShowDueDateBeforeWorkDateMsg, '', false, false)]
    local procedure CU905_OnBeforeShowDueDateBeforeWorkDateMsg(var IsHandled: Boolean)
    begin
        IsHandled := true;// AD Le 17-12-2014 => Pas d'alerte sur ce pb
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesDoc, '', false, false)]
    local procedure CU80_OnBeforePostSalesDoc(var SalesHeader: Record "Sales Header"; sender: Codeunit "Sales-Post"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var CalledBy: Integer; var HideProgressWindow: Boolean; var IsHandled: Boolean)
    var
    begin
        // AD Le 22-07-2015 => 7FONS
        IF SalesHeader."On Hold" <> '' THEN EXIT;
        // ANI Le 20-04-2016 Ticket 9739 test lot validation VPC que pour les factures
        IF (SalesHeader."Nature Commande" = SalesHeader."Nature Commande"::"V.P.C.") AND (SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice) THEN
            SalesHeader.TESTFIELD("Lot Validation VPC");
        // FIN AD Le 22-07-2015
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeCheckPostRestrictions, '', false, false)]
    local procedure CU80_OnBeforeCheckPostRestrictions(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        _Cust: Record Customer;
        LGestionExpedition: Codeunit "Gestion Expeditions";
    begin
        //Fbrun le 01/07/2015 -> recuperer le solde comptable avant facturation
        _Cust.GET(SalesHeader."Bill-to Customer No.");
        _Cust.CALCFIELDS(Balance);
        SalesHeader."Solde Précédent" := _Cust.Balance;
        //Fbrun
        SalesHeader."Rang Impression" := LGestionExpedition.GetRangEditionVPC(SalesHeader);// AD Le 21-10-2015

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterSalesInvHeaderInsert', '', false, false)]
    local procedure CU80_OnAfterSalesInvHeaderInsert(var SalesInvHeader: Record "Sales Invoice Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean)
    begin
        // ----------------------------------------------------------------------------------------------------------------------------------------
        // Récupération dans la facture du nø de téléphone du donneur d'ordre si l'adresse du client est celle du donneur d'ordre (PMA le 23-08-18)
        // ----------------------------------------------------------------------------------------------------------------------------------------
        IF SalesInvHeader."Ship-to Code" = '' THEN BEGIN
            //Fbrun Le 23/06/20  ticket 51974
            IF SalesInvHeader."Ship-To Phone No." = '' THEN
                SalesInvHeader."Ship-To Phone No." := SalesHeader."Phone No.";
            //Fbrun Le 23/06/20  ticket 51974
            IF SalesInvHeader."Ship-to GSM No." = '' THEN
                SalesInvHeader."Ship-to GSM No." := SalesHeader."GSM No.";
        END;

        SalesInvHeader.TESTFIELD("Rang Impression"); // abbaye
        SalesInvHeader."Shipping Agent Service" := SalesHeader."Shipping Agent Service Code"; // AD Le 30-06-2016
        SalesInvHeader.Modify();
        // ANI Le 19-04-2016 Ticket 9911 mise … jour du nø de campagne origine de la fiche client
        CduGFunctions.UpdateCustCampaignNo(SalesInvHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostItemChargeOnBeforePostItemJnlLine, '', false, false)]
    local procedure CU80_OnPostItemChargeOnBeforePostItemJnlLine(var SalesLineToPost: Record "Sales Line"; var SalesLine: Record "Sales Line"; QtyToAssign: Decimal; var TempItemChargeAssgntSales: Record "Item Charge Assignment (Sales)" temporary)
    begin
        // ESKVN1.0 => Suivi de la variante pour les frais annexes
        SalesLineToPost."Variant Code" := TempItemChargeAssgntSales."Variant Code";
        // ESKVN1.0 => Suivi de la variante pour les frais annexes
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnRunOnBeforeFinalizePosting, '', false, false)]
    local procedure CU80_OnRunOnBeforeFinalizePosting(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean; GenJnlLineExtDocNo: Code[35]; var EverythingInvoiced: Boolean; GenJnlLineDocNo: Code[20]; SrcCode: Code[10]; PreviewMode: Boolean)
    var
        Collisage: Codeunit "Creation Colisage";
    begin
        //FBRUN le 05/07/2017 -> FE20170320
        IF SalesShipmentHeader."No." <> '' THEN
            Collisage.RUN(SalesShipmentHeader);
        // FIN FBRUN le 05/07/2017
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnFinalizePostingOnAfterUpdateItemChargeAssgnt, '', false, false)]
    local procedure CU80_OnFinalizePostingOnAfterUpdateItemChargeAssgnt(var SalesHeader: Record "Sales Header"; var TempDropShptPostBuffer: Record "Drop Shpt. Post. Buffer" temporary; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        // AD Le 19-12-2013 => -> Gestion de l'‚tat de livraison de la commande.
        CduGFunctions.UpdateOrderShipmentStatus(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostItemJnlLineOnBeforeCopyTrackingFromSpec, '', false, false)]
    local procedure CU80_OnPostItemJnlLineOnBeforeCopyTrackingFromSpec(TrackingSpecification: Record "Tracking Specification"; var ItemJnlLine: Record "Item Journal Line"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; IsATO: Boolean)
    begin
        //FBR Le 30-09-2013 => Suivi des champs dans les tables articles
        CduGFunctions.SuiviEcritureArticle(ItemJnlLine, SalesHeader, SalesLine);
        //FIN FBR Le 30-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post (Yes/No)", OnAfterPost, '', false, false)]
    local procedure CU91_OnAfterPost(var PurchaseHeader: Record "Purchase Header")
    begin
        //FBRUN le 10/03/2013 -> Ajout du numero de facture cr‚‚
        IF PurchaseHeader."Last Posting No." <> '' THEN
            MESSAGE('Facture %1 créé', PurchaseHeader."Last Posting No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", OnAfterPost, '', false, false)]
    local procedure CU92_OnAfterPost(var PurchaseHeader: Record "Purchase Header")
    begin
        //FBRUN le 10/03/2013 -> Ajout du numero de facture cr‚‚
        IF PurchaseHeader."Last Posting No." <> '' THEN
            MESSAGE('Facture %1 créé', PurchaseHeader."Last Posting No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterPostedWhseRcptLineInsert, '', false, false)]
    local procedure CU90_OnAfterPostedWhseRcptLineInsert(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        SingleInstance: codeunit "Single Instance";
    begin
        SingleInstance.SetPostedWhseReceiptLineValues(PostedWhseReceiptLine."Whse. Receipt No.", PostedWhseReceiptLine."No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchRcptLineInsert, '', false, false)]
    local procedure CU90_OnBeforePurchRcptLineInsert(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine: Record "Purchase Line"; CommitIsSupressed: Boolean; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean; ItemLedgShptEntryNo: Integer)
    var
        SingleInstance: codeunit "Single Instance";
        lWhseReceiptNo: Code[20];
        lNo: Code[20];
    begin
        lWhseReceiptNo := SingleInstance.GetPostedWhseReceiptLineWhseReceiptNo();
        lNo := SingleInstance.GetPostedWhseReceiptLineNo();
        // ESKVN 1.0 => Suivi du no dans les ligne de r‚ception pour l'extraction des ligne des commande
        if (lWhseReceiptNo <> '') or (lNo <> '') then begin
            PurchRcptLine."Whse. Receipt No." := lWhseReceiptNo;
            PurchRcptLine."Posted Whse. Receipt No." := lNo;
            SingleInstance.SetPostedWhseReceiptLineValues('', '');
        end;
        // FIN ESKVN 1.0
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Charge Assgnt. (Purch.)", OnBeforeCreateDocChargeAssgn, '', false, false)]
    local procedure CU5805_OnBeforeCreateDocChargeAssgn(var LastItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)"; ReceiptNo: Code[20]; var FromPurchLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
        CduLItemChargeAssgnt: Codeunit "Item Charge Assgnt. (Purch.)";
        NextLineNo: Integer;
    begin
        IsHandled := true;
        FromPurchLine.SetRange("Document Type", LastItemChargeAssgntPurch."Document Type");
        FromPurchLine.SetRange("Document No.", LastItemChargeAssgntPurch."Document No.");
        FromPurchLine.SetRange(Type, FromPurchLine.Type::Item);
        if FromPurchLine.Find('-') then begin
            NextLineNo := LastItemChargeAssgntPurch."Line No.";
            ItemChargeAssgntPurch.Reset();
            ItemChargeAssgntPurch.SetRange("Document Type", LastItemChargeAssgntPurch."Document Type");
            ItemChargeAssgntPurch.SetRange("Document No.", LastItemChargeAssgntPurch."Document No.");
            ItemChargeAssgntPurch.SetRange("Document Line No.", LastItemChargeAssgntPurch."Document Line No.");
            ItemChargeAssgntPurch.SetRange("Applies-to Doc. No.", LastItemChargeAssgntPurch."Document No.");
            repeat
                if (FromPurchLine.Quantity <> 0) and
                   (FromPurchLine.Quantity <> FromPurchLine."Quantity Invoiced") and
                   (not FromPurchLine.IsWorkCenter()) and
                   ((ReceiptNo = '') or (FromPurchLine."Receipt No." = ReceiptNo)) and
                   FromPurchLine."Allow Item Charge Assignment"
                then begin
                    ItemChargeAssgntPurch.SetRange("Applies-to Doc. Line No.", FromPurchLine."Line No.");
                    if not ItemChargeAssgntPurch.FindFirst() then
                        // ESKVN1.0 => Suivi du code variante
                      CduGSingleInstance.SetVariantCode(FromPurchLine."Variant Code");
                    // FIN ESKVN1.0 => Suivi du code variante
                    CduLItemChargeAssgnt.InsertItemChargeAssignment(
                           LastItemChargeAssgntPurch, FromPurchLine."Document Type",
                           FromPurchLine."Document No.", FromPurchLine."Line No.",
                           FromPurchLine."No.", FromPurchLine.Description, NextLineNo);
                end;
            until FromPurchLine.Next() = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Charge Assgnt. (Purch.)", OnBeforeInsertItemChargeAssgntWithAssignValues, '', false, false)]
    local procedure CU5805_OnBeforeInsertItemChargeAssgntWithAssignValues(var ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)"; FromItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)")
    begin
        if CduGSingleInstance.GetVariantCode() <> '' then begin
            ItemChargeAssgntPurch."Variant Code" := CduGSingleInstance.GetVariantCode();
            CduGSingleInstance.SetVariantCode('');
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Trailing Sales Orders Mgt.", OnGetSalesOrderCountOnAfterSetFilters, '', false, false)]
    local procedure CU760_OnGetSalesOrderCountOnAfterSetFilters(var SalesHeader: Record "Sales Header")
    var
        TrailingSalesOrdersSetup: Record "Trailing Sales Orders Setup";
    begin
        SalesHeader.SetRange("Shipment Date");
        IF TrailingSalesOrdersSetup."Show Orders" = TrailingSalesOrdersSetup."Show Orders"::"Delayed Orders" THEN
            // AD Le 30-03-2015 => Sur la date de livraison demand‚e
            //SalesHeader.SETFILTER("Shipment Date",'<%1',TrailingSalesOrdersSetup.GetStartDate)
            SalesHeader.SETFILTER("Requested Delivery Date", '<%1', TrailingSalesOrdersSetup.GetStartDate())
        // FIN AD Le 30-03-2015
        ELSE
            // AD Le 30-03-2015 => Sur la date de livraison demand‚e
            //SalesHeader.SETRANGE("Shipment Date");
            SalesHeader.SETRANGE("Requested Delivery Date");
        // FIN AD Le 30-03-2015
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify, '', false, false)]
    local procedure CU5760_OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify(var WhseRcptLineBuf: Record "Warehouse Receipt Line" temporary; var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
        // FBO le 27-07-2017 => Suppression de la ligne r‚ception entrep“t lorsque la ligne est sold‚e
        IF WarehouseReceiptLine."Close Line" THEN BEGIN
            WarehouseReceiptLine.DELETE();
            CduGFunctions.AbandonReceipt(WarehouseReceiptLine);
        END
        ELSE
            // FIN FBO le 27-07-2017
            WarehouseReceiptLine.MODIFY();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnInitSourceDocumentLinesOnAfterSourceSalesLineFound, '', false, false)]
    local procedure CU5760_OnInitSourceDocumentLinesOnAfterSourceSalesLineFound(WhseRcptLine: Record "Warehouse Receipt Line"; OldWhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; var SalesLine: Record "Sales Line"; WhseRcptHeader: Record "Warehouse Receipt Header")
    begin
        if WhseRcptLine."Source Document" <> WhseRcptLine."Source Document"::"Sales Order" then
            // ESKVN1.0 => Possibilit‚ de solder la ligne d'origine
            IF WhseRcptLine."Close Line" THEN BEGIN
                SalesLine.ShortCloseReceive();
                ModifyLine := TRUE;
            END;
        // ESKVN1.0 => Possibilit‚ de solder la ligne d'origine
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePurchLineModify, '', false, false)]
    local procedure CU5760_OnBeforePurchLineModify(WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; var PurchaseLine: Record "Purchase Line")
    var
        Expence: Codeunit "VN Assigned Fee Mgmt";
    begin
        ModifyLine := false;
        //fin code initial

        //Nouveau Code

        IF (PurchaseLine."Internal Line Type" = PurchaseLine."Internal Line Type"::Fee) AND
           (PurchaseLine.Type = PurchaseLine.Type::"G/L Account")
          THEN BEGIN
            //ne sertout rien faire
            //sera initialis‚ par la fonction UpdateQtyReceivePurchLink
            ;
            ;
        END
        ELSE BEGIN
            PurchaseLine.MODIFY();
            Expence.UpdateQtyReceivePurchLink(PurchaseLine);
        END;

        //Fin nouveau code
        //FIN FBR Le 06-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnInitSourceDocumentLinesOnAfterSourcePurchLineFound, '', false, false)]
    local procedure CU5760_OnInitSourceDocumentLinesOnAfterSourcePurchLineFound(WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; var PurchaseLine: Record "Purchase Line"; WhseRcptHeader: Record "Warehouse Receipt Header")
    begin
        if WhseRcptLine."Source Document" = WhseRcptLine."Source Document"::"Purchase Order" then
            // ESKVN1.0 => Possibilit‚ de solder la ligne d'origine
            IF WhseRcptLine."Close Line" THEN BEGIN
                PurchaseLine.ShortClose();
                ModifyLine := TRUE;
            END;
        // FIN ESKVN1.0 => Possibilit‚ de solder la ligne d'origine

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterCode, '', false, false)]
    local procedure CU5760_OnAfterCode(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; CounterSourceDocOK: Integer; CounterSourceDocTotal: Integer; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        ReceiptManagement: Codeunit "VN Warehouse Receipt Mgmt";
    begin
        // AD Le 12-12-2013 => Suppresion de l'entete pour retour dans le cycle normal
        ReceiptManagement.DeleteWarehouseDocument(WarehouseReceiptLine);
        // FIN AD Le 12-12-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Posting Selection Management", OnBeforeGetSalesOrderPostingSelection, '', false, false)]
    local procedure CU99_OnBeforeGetSalesOrderPostingSelection(var SalesHeader: Record "Sales Header"; DefaultOption: Integer; var IsHandled: Boolean; var Selection: Integer)
    begin
        // AD Le 17-12-2014 => Option facturer par defaut
        DefaultOption := 2
        // FIN AD Le 17-12-2014
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Format Address", OnBeforeSetLineNos, '', false, false)]
    local procedure CU365_OnBeforeSetLineNos(Country: Record "Country/Region"; var NameLineNo: Integer; var Name2LineNo: Integer; var AddrLineNo: Integer; var Addr2LineNo: Integer; var ContLineNo: Integer; var PostCodeCityLineNo: Integer; var CountyLineNo: Integer; var CountryLineNo: Integer; var IsHandled: Boolean)
    begin
        IsHandled := true;
        // AD Le 06-07-2015 => 7FON -> L'abbaye utilise 3 adresses. Pour pas tout casser, on utilise la r‚gion comme adresse 3
        CASE Country."Contact Address Format" OF
            Country."Contact Address Format"::First:
                BEGIN
                    NameLineNo := 2;
                    Name2LineNo := 3;
                    ContLineNo := 1;
                    AddrLineNo := 4;
                    Addr2LineNo := 5;
                    CountyLineNo := 6;
                    PostCodeCityLineNo := 7;
                    CountryLineNo := 8;
                END;
            Country."Contact Address Format"::"After Company Name":
                BEGIN
                    NameLineNo := 1;
                    Name2LineNo := 2;
                    ContLineNo := 3;
                    AddrLineNo := 4;
                    Addr2LineNo := 5;
                    CountyLineNo := 6;
                    PostCodeCityLineNo := 7;
                    CountryLineNo := 8;
                END;
            Country."Contact Address Format"::Last:
                BEGIN
                    NameLineNo := 1;
                    Name2LineNo := 2;
                    ContLineNo := 8;
                    AddrLineNo := 3;
                    Addr2LineNo := 4;
                    CountyLineNo := 5;
                    PostCodeCityLineNo := 6;
                    CountryLineNo := 7;
                END;
        END;
        // FIN AD Le 06-07-2015
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", OnAfterWhseShptLineInsert, '', false, false)]
    local procedure CU5750_OnAfterWhseShptLineInsert(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        LGestionPrepa: Codeunit "Gestion Expeditions";
    begin
        // AD Le 02-05-2016 =>
        LGestionPrepa.AffecterNoLotDefaut(WarehouseShipmentLine);
        // FIN AD Le 02-05-2016
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt (Yes/No)", OnAfterConfirmPost, '', false, false)]
    local procedure CU5761_OnAfterConfirmPost(WhseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var

        WhsePostReceiptLine: Record "Posted Whse. Receipt Line";
        LrecPurchReceiptLine: Record "Purch. Rcpt. Line";
        PostedWhseRcptHeader: Record "Posted Whse. Receipt Header";
        WhsePostReceipt: Codeunit "Whse.-Post Receipt";
        tmpDocNo: Code[20];
        Text002: Label 'A4,A5';
    begin
        IsHandled := true;
        WhsePostReceipt.Run(WhseReceiptLine);
        WhsePostReceipt.GetResultMessage();

        // FBO le 09-11-2017
        COMMIT();
        PostedWhseRcptHeader.SETRANGE("Whse. Receipt No.", WhseReceiptLine."No.");
        PostedWhseRcptHeader.SETRANGE("Location Code", WhseReceiptLine."Location Code");
        PostedWhseRcptHeader.FINDLAST();

        WhsePostReceiptLine.SETRANGE("No.", PostedWhseRcptHeader."No.");
        WhsePostReceiptLine.FINDSET();
        REPEAT
            LrecPurchReceiptLine.SETRANGE(LrecPurchReceiptLine."Document No.", WhsePostReceiptLine."Posted Source No.");
            LrecPurchReceiptLine.SETFILTER(LrecPurchReceiptLine.Quantity, '<>0');
            LrecPurchReceiptLine.FINDFIRST();
            IF LrecPurchReceiptLine."Document No." <> tmpDocNo THEN BEGIN
                tmpDocNo := LrecPurchReceiptLine."Document No.";
                CASE DIALOG.STRMENU(Text002, 1) OF
                    1:
                        REPORT.RUN(50026, TRUE, FALSE, LrecPurchReceiptLine);
                    2:
                        REPORT.RUN(50027, TRUE, FALSE, LrecPurchReceiptLine);
                    0:
                        EXIT;
                END;
            END;
        UNTIL WhseReceiptLine.NEXT() = 0;
        // FIN FBO le 09-11-17

        Clear(WhsePostReceipt);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt + Pr. Pos.", OnAfterCode, '', false, false)]
    local procedure CU5766_OnAfterCode(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        LrecPurchReceiptLine: Record "Purch. Rcpt. Line";
        PostedWhseRcptHeader: Record "Posted Whse. Receipt Header";
        WhsePostReceiptLine: Record "Posted Whse. Receipt Line";

        tmpDocNo: Code[20];
        Text002: Label 'A4,A5';
    begin

        PostedWhseRcptHeader.SetRange("Whse. Receipt No.", WarehouseReceiptLine."No.");
        PostedWhseRcptHeader.SetRange("Location Code", WarehouseReceiptLine."Location Code");
        PostedWhseRcptHeader.FindLast();

        // FBO le 09-11-2017
        WhsePostReceiptLine.SETRANGE("No.", PostedWhseRcptHeader."No.");
        WhsePostReceiptLine.FINDSET();
        REPEAT
            LrecPurchReceiptLine.SETRANGE(LrecPurchReceiptLine."Document No.", WhsePostReceiptLine."Posted Source No.");
            IF LrecPurchReceiptLine."Document No." <> tmpDocNo THEN BEGIN
                tmpDocNo := LrecPurchReceiptLine."Document No.";
                CASE DIALOG.STRMENU(Text002, 1) OF
                    1:
                        REPORT.RUN(Report::"Fiche Palette A4", TRUE, FALSE, LrecPurchReceiptLine);
                    2:
                        REPORT.RUN(Report::"Fiche Palette A5", TRUE, FALSE, LrecPurchReceiptLine);
                    0:
                        EXIT;
                END;
            END;
        UNTIL WarehouseReceiptLine.NEXT() = 0;
        // FIN FBO le 09-11-17
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Charge Assgnt. (Sales)", OnBeforeInsertItemChargeAssignmentWithValuesTo, '', false, false)]
    local procedure CU5807_OnBeforeInsertItemChargeAssignmentWithValuesTo(var FromItemChargeAssgntSales: Record "Item Charge Assignment (Sales)"; var ItemChargeAssgntSales: Record "Item Charge Assignment (Sales)"; var ApplToDocType: Enum "Sales Applies-to Document Type"; var FromApplToDocNo: Code[20]; var FromApplToDocLineNo: Integer; var FromItemNo: Code[20]; var FromDescription: Text[100]; var NextLineNo: Integer; var qtytoAssign: Decimal; var AmounttoAssign: Decimal; var IsHandled: Boolean)
    var
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesLine: Record "Sales Line";
    begin
        IsHandled := true;

        case ApplToDocType of
            ApplToDocType::"Return Receipt":
                begin
                    ReturnReceiptLine.SetRange("Document No.", FromApplToDocNo);
                    ReturnReceiptLine.SetRange("Line No.", FromApplToDocLineNo);
                    if ReturnReceiptLine.FindFirst() then
                        // ESKVN1.0 => Suivi du code variante
                        CU5807_SetVariantCode(ReturnReceiptLine."Variant Code");
                    // FIN ESKVN1.0 => Suivi du code variante
                end;
            ApplToDocType::Shipment:
                begin
                    SalesShipmentLine.SetRange("Document No.", FromApplToDocNo);
                    SalesShipmentLine.SetRange("Line No.", FromApplToDocLineNo);
                    if SalesShipmentLine.FindFirst() then
                        // ESKVN1.0 => Suivi du code variante
                        CU5807_SetVariantCode(SalesShipmentLine."Variant Code");
                    // FIN ESKVN1.0 => Suivi du code variante
                end
            else begin
                SalesLine.SetRange("Document Type", ApplToDocType);
                SalesLine.SetRange("Document No.", FromApplToDocNo);
                SalesLine.SetRange("Line No.", FromApplToDocLineNo);
                if SalesLine.FindFirst() then
                    // ESKVN1.0 => Suivi du code variante
                    CU5807_SetVariantCode(SalesLine."Variant Code");
                // FIN ESKVN1.0 => Suivi du code variante
            end;

        end;

        NextLineNo := NextLineNo + 10000;

        ItemChargeAssgntSales."Document No." := FromItemChargeAssgntSales."Document No.";
        ItemChargeAssgntSales."Document Type" := FromItemChargeAssgntSales."Document Type";
        ItemChargeAssgntSales."Document Line No." := FromItemChargeAssgntSales."Document Line No.";
        ItemChargeAssgntSales."Item Charge No." := FromItemChargeAssgntSales."Item Charge No.";
        ItemChargeAssgntSales."Line No." := NextLineNo;
        ItemChargeAssgntSales."Applies-to Doc. No." := FromApplToDocNo;
        ItemChargeAssgntSales."Applies-to Doc. Type" := ApplToDocType;
        ItemChargeAssgntSales."Applies-to Doc. Line No." := FromApplToDocLineNo;
        ItemChargeAssgntSales."Item No." := FromItemNo;

        // ESKVN1.0 => Suivi du code variante
        ItemChargeAssgntSales."Variant Code" := CU5807_txtG_VariantCode;
        // FIN ESKVN1.0 => Suivi du code variante

        ItemChargeAssgntSales.Description := FromDescription;
        ItemChargeAssgntSales."Unit Cost" := FromItemChargeAssgntSales."Unit Cost";
        if QtyToAssign <> 0 then begin
            ItemChargeAssgntSales."Amount to Assign" := AmountToAssign;
            ItemChargeAssgntSales.Validate("Qty. to Assign", QtyToAssign);
        end;

        ItemChargeAssgntSales.Insert();
    end;

    PROCEDURE CU5807_SetVariantCode(_pVariantCode: Code[20]);
    BEGIN
        // ESKVN1.0 => Suivi du code variante
        CU5807_txtG_VariantCode := _pVariantCode;
    END;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Payment Management", OnAfterGetDescriptionForInvPostingBuffer, '', false, false)]
    local procedure CU10860_OnAfterGetDescriptionForInvPostingBuffer(var StepLedger: Record "Payment Step Ledger"; var PaymentLine: Record "Payment Line"; var Description: Text[98])
    begin
        Description := STRSUBSTNO(StepLedger.Description, PaymentLine."Due Date", PaymentLine."Account No.", PaymentLine."Document No.", PaymentLine.Description);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckPostingDateInFiscalYear, '', false, false)]
    local procedure CU11_OnBeforeCheckPostingDateInFiscalYear(GenJournalLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    var
        AccountingPeriod: Record "Accounting Period";

    begin
        IsHandled := true;
        //Skip
        if AccountingPeriod.IsEmpty() then
            exit;
        //RETIRER pour migration
        // AccountingPeriod.Get(NormalDate(PostingDate) + 1);
        // AccountingPeriod.TestField("New Fiscal Year", true);
        // AccountingPeriod.TestField("Date Locked", true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckICPartner, '', false, false)]
    local procedure CU11_OnBeforeCheckICPartner(AccountType: Enum "Gen. Journal Account Type"; AccountNo: Code[20];
                                                                 DocumentType: Option; var CheckDone: Boolean; GenJnlLine: Record "Gen. Journal Line")
    var
        GenJnlTemplate: Record "Gen. Journal Template";

        Customer: Record Customer;
        Vendor: Record Vendor;
        ICPartner: Record "IC Partner";
        Employee: Record Employee;

        LrecSourceCodeSetup: Record "Source Code Setup";
    begin
        // FBO le 11-05-2017 => FE20170405
        LrecSourceCodeSetup.GET();
        IF LrecSourceCodeSetup."Sales Entry Application" <> GenJnlLine."Source Code" THEN
            // FIN FBO le 11-05-2017
            if GenJnlTemplate.Get(GenJnlLine."Journal Template Name") then begin
                CheckDone := true;

                case AccountType of
                    AccountType::Customer:
                        if Customer.Get(AccountNo) then begin
                            Customer.CheckBlockedCustOnJnls(Customer, Enum::"Gen. Journal Document Type".FromInteger(DocumentType), true);
                            if (Customer."IC Partner Code" <> '') and (GenJnlTemplate.Type = GenJnlTemplate.Type::Intercompany) and
                               ICPartner.Get(Customer."IC Partner Code")
                            then
                                ICPartner.CheckICPartnerIndirect(Format(AccountType), AccountNo);
                        end;
                    AccountType::Vendor:
                        if Vendor.Get(AccountNo) then begin
                            Vendor.CheckBlockedVendOnJnls(Vendor, Enum::"Gen. Journal Document Type".FromInteger(DocumentType), true);
                            if (Vendor."IC Partner Code" <> '') and (GenJnlTemplate.Type = GenJnlTemplate.Type::Intercompany) and
                               ICPartner.Get(Vendor."IC Partner Code")
                            then
                                ICPartner.CheckICPartnerIndirect(Format(AccountType), AccountNo);
                        end;
                    AccountType::Employee:
                        if Employee.Get(AccountNo) then
                            Employee.CheckBlockedEmployeeOnJnls(true)
                end;
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckSalesDocNoIsNotUsed, '', false, false)]
    local procedure CU11_OnBeforeCheckSalesDocNoIsNotUsed(DocType: Option; DocNo: Code[20]; var IsHandled: Boolean; GenJournalLine: Record "Gen. Journal Line"; var OldCustLedgerEntry: Record "Cust. Ledger Entry")
    begin
        IsHandled := true;
        OldCustLedgerEntry.SetRange("Document No.", GenJournalLine."Document No.");
        OldCustLedgerEntry.SetRange("Document Type", GenJournalLine."Document Type");
        if not OldCustLedgerEntry.IsEmpty() then;
        // Error(
        //     ErrorInfo.Create(
        //         StrSubstNo(SalesDocAlreadyExistsErr, GenJournalLine."Document Type", GenJournalLine."Document No."),
        //         true,
        //         GenJournalLine));
    end;
    //<<Mig CU7000
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt. ESK", OnAfterFindSalesLineItemPrice, '', false, false)]
    local procedure CU7000_OnAfterFindSalesLineItemPrice(CalledByFieldNo: Integer; var FoundSalesPrice: Boolean; var SalesLine: Record "Sales Line"; var TempSalesPrice: Record "Sales Price ESK" temporary)
    begin
        // AD Le 15-09-2015 => 7 FONS
        IF (CalledByFieldNo = SalesLine.FIELDNO(Quantity)) OR (CalledByFieldNo = SalesLine.FIELDNO("No.")) THEN
            CduGSingleInstance.SetCallByFieldNo(CalledByFieldNo);
        // ESKVN 1,0 => Remises suppl‚mentaires
        IF NOT SalesLine."Allow Line Disc." THEN BEGIN
            SalesLine."Line Discount 1 %" := 0;
            SalesLine."Line Discount 2 %" := 0;
            SalesLine."Line Discount 3 %" := 0;
        END;
        // FIN ESKVN 1,0     
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt. ESK", OnBeforeCopySalesPriceToSalesPrice, '', false, false)]
    local procedure CU7000_OnBeforeCopySalesPriceToSalesPrice(var FromSalesPrice: Record "Sales Price ESK"; var ToSalesPrice: Record "Sales Price ESK"; var IsHandled: Boolean)
    var
        ESK001: Label 'ATTENTION ! L''article %1 n''est pas au tarif %2.';
    begin
        if FromSalesPrice.GetFilter("Sales Type") = format(FromSalesPrice."Sales Type"::"Customer Price Group") then begin
            // AD Le 15-09-2015 => 7FONS -> Fr Alexi ->
            IF (CduGSingleInstance.GetCallByFieldNo() <> 0) AND FromSalesPrice.ISEMPTY() THEN
                MESSAGE(ESK001, FromSalesPrice."Item No.", FromSalesPrice."Sales Type");
            CduGSingleInstance.SetCallByFieldNo(0);
            // AD Le 15-09-2015
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt. ESK", OnAfterFindSalesLineLineDisc, '', false, false)]
    local procedure CU7000_OnAfterFindSalesLineLineDisc(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesLineDiscount: Record "Sales Line Discount ESK")
    begin
        // ESKVN 1,0 => Remises suppl‚mentaires
        SalesLine."Line Discount 1 %" := SalesLineDiscount."Line Discount 1 % ESK";
        SalesLine."Line Discount 2 %" := SalesLineDiscount."Line Discount 2 % ESK";
        SalesLine."Line Discount 3 %" := SalesLineDiscount."Line Discount 3 % ESK";
        // FIN ESKVN 1,0
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt. ESK", OnBeforeSalesLineLineDiscExists, '', false, false)]
    local procedure CU7000_OnBeforeSalesLineLineDiscExists(Qty: Decimal; QtyPerUOM: Decimal; ShowAll: Boolean; StartingDate: Date; var IsHandled: Boolean; var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var TempSalesLineDisc: Record "Sales Line Discount ESK" temporary)
    var
        Item: Record Item;
        "Sales Price Calc. Mgt.": Codeunit "Sales Price Calc. Mgt. ESK";
        DateCaption: Text[30];
    begin
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Invoice, SalesHeader."Document Type"::"Credit Memo"] then
            DateCaption := SalesHeader.FieldCaption("Posting Date")
        else
            DateCaption := SalesHeader.FieldCaption("Order Date");

        if Item.Get(SalesLine."No.") then begin
            "Sales Price Calc. Mgt.".FindSalesLineDisc(
                        TempSalesLineDisc, SalesLine."Sell-to Customer No.", SalesHeader."Bill-to Contact No.",
                        SalesLine."Customer Disc. Group", '', SalesLine."No.", Item."Item Disc. Group", SalesLine."Variant Code", SalesLine."Unit of Measure Code",
                        SalesHeader."Currency Code", "Sales Price Calc. Mgt.".SalesHeaderStartDate(SalesHeader, DateCaption), ShowAll);
            IsHandled := true;
        end;

    end;


    //>>Mig CU7000
    //<<Mig CU5815
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Sales Shipment Line", OnBeforePostItemJnlLine, '', false, false)]
    local procedure CU5815_OnBeforePostItemJnlLine(var DocLineNo: Integer; var IsHandled: Boolean; var ItemLedgEntryNo: Integer; var NextLineNo: Integer; var SalesShipmentLine: Record "Sales Shipment Line"; var TempGlobalItemEntryRelation: Record "Item Entry Relation" temporary; var TempGlobalItemLedgEntry: Record "Item Ledger Entry" temporary; var TempWhseJnlLine: Record "Warehouse Journal Line" temporary)
    begin
        // ESKVN 1,0 -> on veut annuler des comptes gen‚raux
        IF (SalesShipmentLine.Type = SalesShipmentLine.Type::"G/L Account") OR (SalesShipmentLine.Type = SalesShipmentLine.Type::Resource) THEN       // AD Le 26-10-2012 => Pour les ressources
            ItemLedgEntryNo := 0;
        IsHandled := true;
        // FIN ESKVN 1,0
    end;
    //>>Mig CU5815
    //<<Mig CU5765
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment + Print", OnBeforeCode, '', false, false)]
    local procedure CU5765_OnBeforeCode(var HideDialog: Boolean; var Invoice: Boolean; var IsPosted: Boolean; var Selection: Integer; var WhseShptLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
    begin

        if WhseShptLine.Find() then
            if not HideDialog then begin
                // AD Le 03-01-2014 =>
                // Selection := STRMENU(Text000,2);
                Selection := 1;
                // FIN AD Le 03-01-2014
                Invoice := (Selection = 2);
            end;

        WhsePostShipment.SetPostingSettings(Invoice);
        WhsePostShipment.SetPrint(true);
        WhsePostShipment.Run(WhseShptLine);
        WhsePostShipment.GetResultMessage();
        Clear(WhsePostShipment);
        IsPosted := true
    end;
    //>>Mig CU5765  


    //<< Mig CU12
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPostGLAccOnBeforeInsertGLEntry, '', false, false)]
    local procedure CU12_OnPostGLAccOnBeforeInsertGLEntry(var GenJournalLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry"; var IsHandled: Boolean; Balancing: Boolean)
    begin
        //FBR Le 30-09-2013 => Suivi des champs dans les ecritures comptables
        //FIN FBR Le 30-09-2013
        GLEntry."Due Date" := GenJournalLine."Due Date";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitCustLedgEntry, '', false, false)]
    local procedure CU12_OnAfterInitCustLedgEntry(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; var GLRegister: Record "G/L Register")
    begin
        //FBR Le 30-09-2013 => Suivi champs ecritures clients
        CU12_SuiviEcritureClient(CustLedgerEntry, GenJournalLine);
        //FIN FBR Le 30-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitVendLedgEntry, '', false, false)]
    local procedure CU12_OnAfterInitVendLedgEntry(var VendorLedgerEntry: Record "Vendor Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; var GLRegister: Record "G/L Register")
    begin
        //FBR Le 30-09-2013 => Suivi champs ecritures Fournisseur
        CU12_SuiviEcritureFournisseur(VendorLedgerEntry, GenJournalLine);
        //FIN FBR Le 30-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeInsertDtldVendLedgEntry, '', false, false)]
    local procedure CU12_OnBeforeInsertDtldVendLedgEntry(var DtldVendLedgEntry: Record "Detailed Vendor Ledg. Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; GLRegister: Record "G/L Register")
    begin
        //FBR Le 19-10-2013 => suivi ecritures fournisseur d‚taill‚
        DtldVendLedgEntry."Vendor MArked" := GenJournalLine."Vendor MArked";
        //FIN FBR Le 19-10-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPrepareTempCustLedgEntryOnBeforeTestPositive, '', false, false)]
    local procedure CU12_OnPrepareTempCustLedgEntryOnBeforeTestPositive(var GenJournalLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterCopyGenJnlLineFromPurchHeaderPayment, '', false, false)]
    local procedure T81_OnAfterCopyGenJnlLineFromPurchHeaderPayment(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        //FBR Le 19-10-2013 => Gestion Fournisseur senssible
        GenJournalLine."Vendor MArked" := PurchaseHeader."Vendor Marked";
        //FIN FBR Le 19-10-2013
    end;

    PROCEDURE CU12_SuiviEcritureClient(VAR "Ecriture Client": Record "Cust. Ledger Entry"; GenJnlLine: Record "Gen. Journal Line");
    VAR
        _Cust: Record 18;
    BEGIN
        //FBR Le 30-09-2013 => Suivi champs ecritures clients
        "Ecriture Client"."Invoice Customer No." := GenJnlLine."Invoice Customer No.";

        IF "Ecriture Client"."Sell-to Customer No." <> '' THEN
            _Cust.GET("Ecriture Client"."Sell-to Customer No.")
        ELSE
            _Cust.GET("Ecriture Client"."Customer No.");
    END;

    PROCEDURE CU12_SuiviEcritureFournisseur(VAR "Ecriture Four": Record "Vendor Ledger Entry"; GenJnlLine: Record "Gen. Journal Line");
    BEGIN
        //FBR Le 30-09-2013 => Suivi champs ecritures clients
        "Ecriture Four"."Vendor MArked" := GenJnlLine."Vendor MArked";
    END;

    //>> Mig CU12


    //<< Mig CU22
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeGetSourceNo, '', false, false)]
    local procedure CU22_OnBeforeGetSourceNo(ItemJournalLine: Record "Item Journal Line"; var Result: Code[20]; var IsHandled: Boolean)
    begin
        IsHandled := true;
        // AD Le 14-10-2017 => Pour avoir le client donneur d'ordre dans l'‚criture de valeur
        //IF ItemJnlLine."Invoice-to Source No." <> '' THEN
        //  EXIT(ItemJnlLine."Invoice-to Source No.");
        // AD Le 14-10-2017
        Result := ItemJournalLine."Source No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInitValueEntry, '', false, false)]
    local procedure CU22_OnAfterInitValueEntry(var ValueEntry: Record "Value Entry"; var ItemJournalLine: Record "Item Journal Line"; var ValueEntryNo: Integer; var ItemLedgEntry: Record "Item Ledger Entry")
    begin
        //FBR Le 30-09-2013 => Suivi champs ecritures valeurs
        CU22_SuiviChampEcritureValeur(ValueEntry, ItemJournalLine);
        //FIN FBR Le 30-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInitItemLedgEntry, '', false, false)]
    local procedure CU22_OnAfterInitItemLedgEntry(var NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer)
    begin
        //FBR Le 30-09-2013 => Suivi champs ecritures valeurs
        CU22_SuiviChampArticle(NewItemLedgEntry, ItemJournalLine);
        //FIN FBR Le 30-09-2013
    end;


    PROCEDURE CU22_SuiviChampArticle(VAR "Ecriture article": Record "Item Ledger Entry"; ItemJnlLine: Record "Item Journal Line");
    BEGIN
        //FBR Le 30-09-2013 => suivi champs articles
        "Ecriture article"."Invoice Customer No." := ItemJnlLine."Invoice Customer No.";

        // AD Le 18-12-2014 => SAVEBAG
        "Ecriture article"."N° Série Spécial" := ItemJnlLine."N° Série Spécial";


        // AD Le 19-05-2016
        "Ecriture article"."Specifique Expiration Date" := ItemJnlLine."Item Expiration Date";
        IF (ItemJnlLine."Item Expiration Date" = 0D) AND (ItemJnlLine."New Item Expiration Date" <> 0D) THEN
            "Ecriture article"."Specifique Expiration Date" := ItemJnlLine."New Item Expiration Date";
    END;

    PROCEDURE CU22_SuiviChampEcritureValeur(VAR "Ecriture valeur": Record "Value Entry"; ItemJnlLine: Record "Item Journal Line");
    VAR
        _Item: Record Item;
        _Cust: Record Customer;
        _Vendor: Record Vendor;
    BEGIN
        //FBR Le 30-09-2013 => Suivi champs ecritures valeurs
        "Ecriture valeur"."Invoice Customer No." := ItemJnlLine."Invoice Customer No.";
        "Ecriture valeur"."Campaign No." := ItemJnlLine."Campaign No.";
        "Ecriture valeur"."Genre Article" := ItemJnlLine."Genre Article";
        "Ecriture valeur"."Sales Commission" := ItemJnlLine."Sales Commission";


        "Ecriture valeur"."Produit Catalogue" := ItemJnlLine."Produit Catalogue";
        "Ecriture valeur".Defectueux := ItemJnlLine.Defectueux;
        "Ecriture valeur"."Nature Commande" := ItemJnlLine."Nature Commande"; // AD Le 14-09-2015 => 7FONS


        CASE "Ecriture valeur"."Source Type" OF
            "Ecriture valeur"."Source Type"::Customer:

                IF _Cust.GET("Ecriture valeur"."Source No.") THEN BEGIN
                    "Ecriture valeur"."Stat Cust 1" := _Cust."Stat Cust 1";
                    "Ecriture valeur"."Stat Cust 2" := _Cust."Stat Cust 2";
                    "Ecriture valeur"."Stat Cust 3" := _Cust."Stat Cust 3";
                    "Ecriture valeur"."Stat Cust 4" := _Cust."Stat Cust 4";
                    "Ecriture valeur"."Stat Cust 5" := _Cust."Stat Cust 5";
                    "Ecriture valeur"."Centrale Code" := _Cust."Centrale Code";

                END;


            "Ecriture valeur"."Source Type"::Vendor:

                IF _Cust.GET("Ecriture valeur"."Source No.") THEN BEGIN
                    "Ecriture valeur"."Stat Vend 1" := _Vendor."Stat Vend 1";
                    "Ecriture valeur"."Stat Vend 2" := _Vendor."Stat Vend 2";
                    "Ecriture valeur"."Stat Vend 3" := _Vendor."Stat Vend 3";
                    "Ecriture valeur"."Stat Vend 4" := _Vendor."Stat Vend 4";
                    "Ecriture valeur"."Stat Vend 5" := _Vendor."Stat Vend 5";
                END;

        END;

        IF _Item.GET("Ecriture valeur"."Item No.") THEN BEGIN
            "Ecriture valeur"."Stat Item 1" := _Item."Stat Item 1";
            "Ecriture valeur"."Stat Item 2" := _Item."Stat Item 2";
            "Ecriture valeur"."Stat Item 3" := _Item."Stat Item 3";
            "Ecriture valeur"."Stat Item 4" := _Item."Stat Item 4";
            "Ecriture valeur"."Stat Item 5" := _Item."Stat Item 5";
            // "Ecriture valeur"."Manufacturer Code" := _Item."Manufacturer Code";
            "Ecriture valeur"."Item Category Code" := _Item."Item Category Code";
            // "Ecriture valeur"."Product Group Code" := _Item."Product Group Code";
            "Ecriture valeur"."Net Weight" := _Item."Net Weight";// AD Le 12-07-2016
            "Ecriture valeur"."Cout Unitaire Marge Commercial" := _Item."Cout Unitaire Marge Commercial"; // AD Le 12-07-2016
        END;
    END;
    //>> Mig CU22

    //<< Mig CU5763
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterCheckWhseShptLines, '', false, false)]
    local procedure CU5763_OnAfterCheckWhseShptLines(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line"; Invoice: Boolean; var SuppressCommit: Boolean)

    var
        LSelection: Integer;
        ESK001: Label 'Date de jour,%1,Autre';
        ESK002: Label 'Il faut modifier la date de comptabilisation dans l''entête du B.P. !';
        ESK003: Label 'Erreur Pour respecter l''alerte !';
    begin
        // ESKVN 1.0 -> Permet de forcer la date de validation du BP … la date de travail
        // AD Le 18-12-2014
        // WhseShptHeader.VALIDATE("Posting Date", WORKDATE()); => Pas chez SAVEBAG

        LSelection := STRMENU(STRSUBSTNO(ESK001, WhseShptHeader."Posting Date"), 0);
        CASE LSelection OF
            1:
                WhseShptHeader.VALIDATE("Posting Date", WORKDATE());
            2:
                ;
            3:
                ERROR(ESK002);
            0:
                ERROR(ESK003);
        END;
        // FIN ESKVN 1.0
    end;
    //>> Mig CU5763

    //<< Mig CU5760
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeUpdateWhseRcptLine, '', false, false)]
    local procedure CU5760_OnBeforeUpdateWhseRcptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var WarehouseReceiptLineBuf: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
        IsHandled := true;

        WarehouseReceiptLine.Validate("Qty. Received", WarehouseReceiptLineBuf."Qty. Received" + WarehouseReceiptLineBuf."Qty. to Receive");
        WarehouseReceiptLine.Validate("Qty. Outstanding", WarehouseReceiptLineBuf."Qty. Outstanding" - WarehouseReceiptLineBuf."Qty. to Receive");
        WarehouseReceiptLine."Qty. to Cross-Dock" := 0;
        WarehouseReceiptLine."Qty. to Cross-Dock (Base)" := 0;
        WarehouseReceiptLine.Status := WarehouseReceiptLine.GetLineStatus();
        // FBO le 27-07-2017 => Suppression de la ligne r‚ception entrep“t lorsque la ligne est sold‚e
        IF WarehouseReceiptLine."Close Line" THEN BEGIN
            WarehouseReceiptLine.DELETE();
            AbandonReceipt(WarehouseReceiptLine);
        END
        ELSE
            // FIN FBO le 27-07-2017
            WarehouseReceiptLine.Modify();
    end;

    PROCEDURE AbandonReceipt(VAR WhReceptLine: Record "Warehouse Receipt Line");
    VAR
        PurchLine: Record "Purchase Line";
        PurchHeader: Record "Purchase Header";
        ReleaseDoc: Codeunit "Release Purchase Document";
    BEGIN
        WhReceptLine.SETRANGE("Close Line", TRUE);
        PurchHeader.GET(PurchLine."Document Type"::Order, WhReceptLine."Source No.");
        IF PurchHeader.Status = PurchHeader.Status::Released THEN
            ReleaseDoc.Reopen(PurchHeader);

        PurchLine.GET(PurchLine."Document Type"::Order, WhReceptLine."Source No.", WhReceptLine."Source Line No.");
        PurchLine.VALIDATE(Quantity, PurchLine."Quantity Received");

        PurchLine.MODIFY();
        IF PurchHeader.Status = PurchHeader.Status::Open THEN
            ReleaseDoc.RUN(PurchHeader);
    END;
    //>> Mig CU5760

    //<< Mig CU80   
    //<< Mig CU90
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnPostItemChargeOnBeforePostItemJnlLine, '', false, false)]
    local procedure CU90_OnPostItemChargeOnBeforePostItemJnlLine(var PurchaseLineToPost: Record "Purchase Line"; var PurchaseLine: Record "Purchase Line"; QtyToAssign: Decimal; var TempItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)" temporary; PurchInvHeader: Record "Purch. Inv. Header")
    begin
        // ESKVN1.0 => Suivi de la variante pour les frais annexes
        PurchaseLineToPost."Variant Code" := TempItemChargeAssgntPurch."Variant Code";
        // ESKVN1.0 => Suivi de la variante pour les frais annexes
    end;
    //>> Mig CU90
    //<< Mig CU6520
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracing Mgt.", OnFirstLevelOnBeforeInsertFirstLevelEntry, '', false, false)]
    local procedure CU_6520_OnFirstLevelOnBeforeInsertFirstLevelEntry(var ItemTracingBuffer: Record "Item Tracing Buffer"; ItemLedgerEntry: Record "Item Ledger Entry")
    begin
        ItemTracingBuffer."Date DLC" := ItemLedgerEntry."Expiration Date";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracing Mgt.", OnAfterTransferData, '', false, false)]
    local procedure CU6520_OnAfterTransferData(var ItemLedgerEntry: Record "Item Ledger Entry"; var TempItemTracingBuffer: Record "Item Tracing Buffer" temporary)
    begin
        TempItemTracingBuffer."Date DLC" := ItemLedgerEntry."Expiration Date";
    end;
    //>> Mig CU6520

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Post Invoice Events", OnPostBalancingEntryOnBeforeGenJnlPostLine, '', false, false)]
    local procedure CU825_OnPostBalancingEntryOnBeforeGenJnlPostLine(var GenJnlLine: Record "Gen. Journal Line"; var SalesHeader: Record "Sales Header"; var TotalSalesLine: Record "Sales Line"; var TotalSalesLineLCY: Record "Sales Line"; PreviewMode: Boolean; SuppressCommit: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        GenJnlLine.Amount := -SalesHeader."Montant paiement";
        GenJnlLine."Amount (LCY)" := -SalesHeader."Montant paiement";
        //FBR Le 30-09-2013 => Suivi des champs dans les tables compta
        CduGFunctions.SuiviEcitureCompta(GenJnlLine, SalesHeader);
        //FIN FBR Le 30-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Post Invoice Events", OnAfterPrepareGenJnlLine, '', false, false)]
    local procedure CU825_OnAfterPrepareGenJnlLine(var GenJnlLine: Record "Gen. Journal Line"; SalesHeader: Record "Sales Header"; InvoicePostingBuffer: Record "Invoice Posting Buffer")
    begin
        //FBR Le 30-09-2013 => Suivi des champs dans les tables compta
        CduGFunctions.SuiviEcitureCompta(GenJnlLine, SalesHeader);
        //FIN FBR Le 30-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Bank Acc. Entry Set Recon.-No.", OnAfterSetReconNo, '', false, false)]
    local procedure CU375_OnAfterSetReconNo(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry")
    begin
        BankAccountLedgerEntry.Select := FALSE;
        BankAccountLedgerEntry.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Bank Acc. Entry Set Recon.-No.", OnAfterRemoveReconNo, '', false, false)]
    local procedure CU375_OnAfterRemoveReconNo(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; Test: Boolean)
    begin
        BankAccountLedgerEntry.Select := FALSE;
        BankAccountLedgerEntry.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Trailing Sales Orders Mgt.", OnDrillDownOnBeforeRunPage, '', false, false)]
    local procedure CU760_OnDrillDownOnBeforeRunPage(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        TrailingSalesOrdersSetup: Record "Trailing Sales Orders Setup";
    begin
        TrailingSalesOrdersSetup.Get(UserId);
        SalesHeader.SetRange("Shipment Date");
        // AD Le 30-03-2015 => Sur la date de livraison demand‚e       
        SalesHeader.SETFILTER("Requested Delivery Date", '<%1', TrailingSalesOrdersSetup.GetStartDate());
        // FIN AD Le 30-03-2015
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnInitSourceDocumentLinesOnAfterPurchLineModify, '', false, false)]
    local procedure CU5760_OnInitSourceDocumentLinesOnAfterPurchLineModify(var PurchaseLine: Record "Purchase Line"; ModifyLine: Boolean)
    var
        Expence: Codeunit "VN Assigned Fee Mgmt";
    begin

        IF (PurchaseLine."Internal Line Type" = PurchaseLine."Internal Line Type"::Fee) AND
           (PurchaseLine.Type = PurchaseLine.Type::"G/L Account")
          THEN BEGIN
            //ne sertout rien faire
            //sera initialis‚ par la fonction UpdateQtyReceivePurchLink
            ;
            ;
        END
        ELSE BEGIN
            PurchaseLine.MODIFY();
            Expence.UpdateQtyReceivePurchLink(PurchaseLine);
        END;

        //Fin nouveau code
        //FIN FBR Le 06-09-2013
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Whse. Post Shipment", OnInitSourceDocumentHeaderOnBeforeValidatePostingDate, '', false, false)]
    local procedure CU5746_OnInitSourceDocumentHeaderOnBeforeValidatePostingDate(var SalesHeader: Record "Sales Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ValidatePostingDate: Boolean; var IsHandled: Boolean; var ModifyHeader: Boolean; var WhseShptHeader: Record "Warehouse Shipment Header");
    var
        SalesRelease: Codeunit "Release Sales Document";
        NewCalledFromWhseDoc: Boolean;
    begin
        IsHandled := true;
        IF SalesHeader."Posting Date" <> WhseShptHeader."Posting Date" THEN begin
            NewCalledFromWhseDoc := true;

            SalesRelease.SetSkipWhseRequestOperations(true);
            SalesRelease.Reopen(SalesHeader);
            SalesRelease.SetSkipCheckReleaseRestrictions();
            SalesHeader.SetHideValidationDialog(true);
            SalesHeader.SetCalledFromWhseDoc(NewCalledFromWhseDoc);
            SalesHeader.Validate("Posting Date", WhseShptHeader."Posting Date");

            SalesRelease.Run(SalesHeader);
            ModifyHeader := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Charge Assgnt. (Purch.)", OnBeforeInsertItemChargeAssignmentWithValuesTo, '', false, false)]
    local procedure CU5805_OnBeforeInsertItemChargeAssignmentWithValuesTo(var FromItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)"; var ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)"; var ApplToDocType: Enum "Purchase Applies-to Document Type"; var FromApplToDocNo: Code[20]; var FromApplToDocLineNo: Integer; var FromItemNo: Code[20]; var FromDescription: Text[100]; var NextLineNo: Integer; var QtyToAssign: Decimal; var AmountToAssign: Decimal; var IsHandled: Boolean)
    var
        PurchaseLine: record "Purchase Line";
    begin
        if PurchaseLine.get(ApplToDocType, FromApplToDocNo, FromApplToDocLineNo) then
            ItemChargeAssgntPurch."Variant Code" := PurchaseLine."Variant Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Sales Shipment Line", OnBeforeCheckSalesShptLine, '', false, false)]
    local procedure CU5815_OnBeforeCheckSalesShptLine(var SalesShipmentLine: Record "Sales Shipment Line"; var IsHandled: Boolean; var SkipTestFields: Boolean; var SkipUndoPosting: Boolean; var SkipUndoInitPostATO: Boolean)
    begin
        IF (SalesShipmentLine.Type = SalesShipmentLine.Type::"G/L Account") OR (SalesShipmentLine.Type = SalesShipmentLine.Type::Resource) THEN
            IsHandled := true;
        SalesShipmentLine.TestField(Type, SalesShipmentLine.Type::Item);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Mfg. Item Jnl.-Post Line", OnBeforeReservationExists, '', false, false)]
    local procedure CU6500_OnBeforeReservationExists(ItemJnlLine: Record "Item Journal Line"; var Result: Boolean; var IsHandled: Boolean)
    var
        ReservEntry: Record "Reservation Entry";
        ProductionOrder: Record "Production Order";
    begin
        IsHandled := true;
        ReservEntry.SetRange("Source ID", ItemJnlLine."Order No.");
        if ItemJnlLine."Prod. Order Comp. Line No." <> 0 then
            ReservEntry.SetRange("Source Ref. No.", ItemJnlLine."Prod. Order Comp. Line No.");
        ReservEntry.SetRange("Source Type", DATABASE::"Prod. Order Component");
        ReservEntry.SetRange("Source Subtype", ProductionOrder.Status::Released);
        ReservEntry.SetRange("Source Batch Name", '');
        ReservEntry.SetRange("Source Prod. Order Line", ItemJnlLine."Order Line No.");
        ReservEntry.SetFilter("Qty. to Handle (Base)", '<>0');
        ReservEntry.SETRANGE("Serial No.", ItemJnlLine."Serial No.");
        ReservEntry.SETRANGE("Lot No.", ItemJnlLine."Lot No.");
        Result := not ReservEntry.IsEmpty;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracking Management", OnBeforeFindLastItemLedgerEntry, '', false, false)]
    local procedure CU6500_OnBeforeFindLastItemLedgerEntry(ItemNo: Code[20]; VariantCode: Code[20]; ItemTrackingSetup: Record "Item Tracking Setup"; var ItemLedgEntry: Record "Item Ledger Entry"; var EntryFound: Boolean; var IsHandled: Boolean)
    begin
        IsHandled := true;
        EntryFound := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt. ESK", OnAfterCopySalesDiscToSalesDisc, '', false, false)]
    local procedure CU7000_OnAfterCopySalesDiscToSalesDisc(var FromSalesLineDisc: Record "Sales Line Discount ESK"; var ToSalesLineDisc: Record "Sales Line Discount ESK")
    begin
        // ESKVN1.0 => Gestion de tous les articles
        FromSalesLineDisc.SETRANGE(Type, FromSalesLineDisc.Type::"All Items");
        FromSalesLineDisc.SETRANGE(Code);
        CduGFunctions.CopySalesDiscToSalesDisc(FromSalesLineDisc, ToSalesLineDisc);
        // FIN ESKVN1.0 => Gestion de tous les articles      
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt. ESK", OnBeforeConvertPriceToVATFindSalesLinePrice, '', false, false)]
    local procedure CU7000_OnBeforeConvertPriceToVATFindSalesLinePrice(var ResPrice: Record "Resource Price"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    var
        CduGSingleInstance: Codeunit "Single Instance";
        CduGFunctions: Codeunit "Codeunit Functions";
        CU5807_txtG_VariantCode: Code[20];
}