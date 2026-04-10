codeunit 50000 "Codeunit Functions"
{
    Permissions = TableData "Purch. Rcpt. Header" = rimd, tabledata "Purch. Rcpt. Line" = rimd;

    //>>Mig CU5400
    procedure CalcAvailableQty(var
                                   Item: Record Item;
                                   CalcAvailable: Boolean;
                                   PlannedOrderReceiptDate: Date) AvailableQty: Decimal
    var
        CopyOfItem: Record Item;
        JobPlanningLine: Record "Job Planning Line";
        ScheduledReceiptQty: Decimal;
        IsHandled: Boolean;
    begin

        CopyOfItem.Copy(Item);
        CopyOfItem.SetRange("Date Filter", 0D, CopyOfItem.GetRangeMax(CopyOfItem."Date Filter"));
        CopyOfItem.CalcFields("Qty. on Purch. Order", "Trans. Ord. Receipt (Qty.)", "Qty. on Sales Return");

        if CopyOfItem.GetFilter("Location Filter") <> '' then
            CopyOfItem.CalcFields("Qty. in Transit");

        if CalcAvailable then
            CopyOfItem.SetRange("Date Filter", 0D, PlannedOrderReceiptDate);
        CopyOfItem.CalcFields(
          "Qty. on Sales Order",
          "Trans. Ord. Shipment (Qty.)",
          "Qty. on Assembly Order",
          "Qty. on Purch. Return");

        if JobPlanningLine.ReadPermission then
            CopyOfItem.CalcFields("Qty. on Job Order");

        AvailableQty :=
          CopyOfItem.Inventory +
          CopyOfItem."Qty. on Purch. Order" -
          CopyOfItem."Qty. on Sales Order" -
          CopyOfItem.CalcQtyOnComponentLines() +
          CopyOfItem.CalcPlannedOrderReceiptQty() +
          ScheduledReceiptQty -
          CopyOfItem."Trans. Ord. Shipment (Qty.)" +
          CopyOfItem."Qty. in Transit" +
          CopyOfItem."Trans. Ord. Receipt (Qty.)" -
          CopyOfItem."Qty. on Job Order" -
          CopyOfItem."Qty. on Purch. Return" +
          CopyOfItem."Qty. on Assembly Order" +
          CopyOfItem."Qty. on Sales Return";

        exit(AvailableQty);
    end;
    //<<Mig CU5400
    //>>Mig CU229
    PROCEDURE PrintSalesHeaderID(SalesHeader: Record "Sales Header"): Integer;
    VAR
        ReportSelection: Record "Report Selections";
        SalesLine: Record "Sales Line";
    BEGIN
        SalesHeader.SETRANGE("No.", SalesHeader."No.");
        SalesSetup.GET();
        IF SalesSetup."Calc. Inv. Discount" THEN BEGIN
            // SalesLine.RESET();
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.FINDFIRST();
            SalesCalcDisc.RUN(SalesLine);
            SalesHeader.GET(SalesHeader."Document Type", SalesHeader."No.");
            COMMIT();
        END;
        CASE SalesHeader."Document Type" OF
            SalesHeader."Document Type"::Quote:
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Quote");
            SalesHeader."Document Type"::"Blanket Order":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Blanket");
            SalesHeader."Document Type"::Order:
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Order");
            SalesHeader."Document Type"::"Return Order":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Return");
            ELSE
                EXIT;
        END;
        ReportSelection.SETFILTER("Report ID", '<>0');
        ReportSelection.FIND('-');
        REPEAT
            EXIT(ReportSelection."Report ID");
        UNTIL ReportSelection.NEXT() = 0;
    END;

    PROCEDURE PrintPurchHeaderID(PurchHeader: Record 38): Integer;
    VAR
        ReportSelection: Record "Report Selections";
        PurchSetup: Record "Purchases & Payables Setup";
        PurchLine: Record "Purchase Line";
    BEGIN
        PurchHeader.SETRANGE("No.", PurchHeader."No.");
        PurchSetup.GET();
        IF PurchSetup."Calc. Inv. Discount" THEN BEGIN
            // PurchLine.RESET();
            PurchLine.SETRANGE("Document Type", PurchHeader."Document Type");
            PurchLine.SETRANGE("Document No.", PurchHeader."No.");
            PurchLine.FINDFIRST();
            PurchCalcDisc.RUN(PurchLine);
            PurchHeader.GET(PurchHeader."Document Type", PurchHeader."No.");
            COMMIT();
        END;
        CASE PurchHeader."Document Type" OF
            PurchHeader."Document Type"::Quote:
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Quote");
            PurchHeader."Document Type"::"Blanket Order":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Blanket");
            PurchHeader."Document Type"::Order:
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Order");
            PurchHeader."Document Type"::"Return Order":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Return");
            ELSE
                EXIT;
        END;
        ReportSelection.SETFILTER("Report ID", '<>0');
        ReportSelection.FIND('-');
        REPEAT
            EXIT(ReportSelection."Report ID");
        UNTIL ReportSelection.NEXT() = 0;
    END;

    PROCEDURE PrintSalesHeaderArchID(SalesHeaderArch: Record 5107): Integer;
    VAR
        ReportSelection: Record "Report Selections";
    BEGIN
        SalesHeaderArch.SETRANGE("No.", SalesHeaderArch."No.");
        SalesHeaderArch.SETRANGE("Doc. No. Occurrence", SalesHeaderArch."Doc. No. Occurrence");
        SalesHeaderArch.SETRANGE("Version No.", SalesHeaderArch."Version No.");
        CASE SalesHeaderArch."Document Type" OF
            SalesHeaderArch."Document Type"::Quote:
                BEGIN
                    ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Arch.Quote");
                    SalesHeaderArch.SETRANGE("Document Type", SalesHeaderArch."Document Type"::Quote);
                END;
            SalesHeaderArch."Document Type"::Order:
                BEGIN
                    ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Arch.Order");
                    SalesHeaderArch.SETRANGE("Document Type", SalesHeaderArch."Document Type"::Order);
                END;
            SalesHeaderArch."Document Type"::"Return Order":
                BEGIN
                    ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Arch.Return");
                    SalesHeaderArch.SETRANGE("Document Type", SalesHeaderArch."Document Type"::"Return Order");
                END;
            ELSE
                EXIT;
        END;
        ReportSelection.SETFILTER("Report ID", '<>0');
        ReportSelection.FIND('-');
        REPEAT
            EXIT(ReportSelection."Report ID");
        UNTIL ReportSelection.NEXT() = 0;
    END;

    PROCEDURE PrintPurchHeaderArchID(PurchHeaderArch: Record 5109): Integer;
    VAR
        ReportSelection: Record "Report Selections";
    BEGIN
        PurchHeaderArch.SETRANGE("No.", PurchHeaderArch."No.");
        PurchHeaderArch.SETRANGE("Doc. No. Occurrence", PurchHeaderArch."Doc. No. Occurrence");
        PurchHeaderArch.SETRANGE("Version No.", PurchHeaderArch."Version No.");

        CASE PurchHeaderArch."Document Type" OF
            PurchHeaderArch."Document Type"::Quote:
                BEGIN
                    ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Arch.Quote");
                    PurchHeaderArch.SETRANGE("Document Type", PurchHeaderArch."Document Type"::Quote);
                END;
            PurchHeaderArch."Document Type"::Order:
                BEGIN
                    ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Arch.Order");
                    PurchHeaderArch.SETRANGE("Document Type", PurchHeaderArch."Document Type"::Order);
                END;
            PurchHeaderArch."Document Type"::"Return Order":
                BEGIN
                    ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"P.Arch.Return");
                    PurchHeaderArch.SETRANGE("Document Type", PurchHeaderArch."Document Type"::"Return Order");
                END;
            ELSE
                EXIT;
        END;
        ReportSelection.SETFILTER("Report ID", '<>0');
        ReportSelection.FIND('-');
        REPEAT
            EXIT(ReportSelection."Report ID");
        UNTIL ReportSelection.NEXT() = 0;
    END;

    PROCEDURE PrintSalesOrderID(SalesHeader: Record "Sales Header"; Usage: option "Order Confirmation","Work Order","Pick Instruction"): Integer;
    VAR
        ReportSelection: Record "Report Selections";
        SalesLine: Record "Sales Line";
    BEGIN
        IF SalesHeader."Document Type" <> SalesHeader."Document Type"::Order THEN
            EXIT;

        SalesHeader.SETRANGE("No.", SalesHeader."No.");
        SalesSetup.GET();
        IF SalesSetup."Calc. Inv. Discount" THEN BEGIN
            SalesLine.RESET();
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.FINDFIRST();
            SalesCalcDisc.RUN(SalesLine);
            SalesHeader.GET(SalesHeader."Document Type", SalesHeader."No.");
            COMMIT();
        END;

        CASE Usage OF
            Usage::"Order Confirmation":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Order");
            Usage::"Work Order":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Work Order");
            Usage::"Pick Instruction":
                ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Order Pick Instruction");
            ELSE
                EXIT;
        END;

        ReportSelection.SETFILTER("Report ID", '<>0');
        ReportSelection.FIND('-');
        REPEAT
            EXIT(ReportSelection."Report ID");
        UNTIL ReportSelection.NEXT() = 0;
    END;

    var
        SalesSetup: Record "Sales & Receivables Setup";
        SalesCalcDisc: Codeunit 60;
        PurchCalcDisc: Codeunit 70;
    //<<Mig CU229
    PROCEDURE GetInventoryAvailable(VAR Item: Record Item): Decimal;
    VAR
        GrossRequirement: Decimal;
        ScheduledReceipt: Decimal;
        PeriodType: Enum "Analysis Period Type";
        LookaheadDateformula: DateFormula;
        CduLAvailableToPromise: Codeunit "Available to Promise";
    BEGIN
        // ESKVN1.0 R‚cup‚rer le stock dispo
        EXIT(
            CduLAvailableToPromise.CalcQtyAvailableToPromise(
                Item,
                GrossRequirement,
                ScheduledReceipt,
                WORKDATE,
                PeriodType,
                LookaheadDateformula));
    END;

    PROCEDURE AbandonReceipt(VAR WhReceptLine: Record 7317);
    VAR
        PurchLine: Record "Purchase Line";
        PurchHeader: Record 38;
        ReleaseDoc: Codeunit 415;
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

    procedure InitReportSelection(ReportUsage: Enum "Report Selection Usage")
    begin
        case ReportUsage of
            "Report Selection Usage"::"S.Quote":
                InsertRepSelectionAbaye("Report Selection Usage"::"S.Quote", '1', REPORT::"Sales Quote ESK");
            "Report Selection Usage"::"S.Invoice":
                InsertRepSelectionAbaye("Report Selection Usage"::"S.Invoice", '1', REPORT::"Sales - Invoice - Commercants");
            "Report Selection Usage"::"S.Cr.Memo":
                InsertRepSelectionAbaye("Report Selection Usage"::"S.Cr.Memo", '1', REPORT::"Sales - Credit Memo - Commer");
        end;
    end;

    procedure InsertRepSelectionAbaye(ReportUsage: Enum "Report Selection Usage"; Sequence: Code[10];
                                                       ReportID: Integer)
    var
        ReportSelections: Record "Report Selections";
    begin
        if not ReportSelections.Get(ReportUsage, Sequence) then begin
            ReportSelections.Init();
            ReportSelections.Usage := ReportUsage;
            ReportSelections.Sequence := Sequence;
            ReportSelections."Report ID" := ReportID;
            ReportSelections.Insert();
        end
        else begin
            ReportSelections."Report ID" := ReportID;
            ReportSelections.Modify();
        end;
    end;

    PROCEDURE SuiviEcitureCompta(VAR LigneFeuilleCompta: Record "Gen. Journal Line"; SalesHeader: Record "Sales Header");
    BEGIN
        //FBR Le 30-09-2013 => Suivi des champs dans les tables compta
        LigneFeuilleCompta."Invoice Customer No." := SalesHeader."Invoice Customer No.";
    END;

    PROCEDURE SuiviEcritureArticle(VAR LigneFeuilleArticle: Record 83; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line");
    BEGIN
        //FBR Le 30-09-2013 => Suivi des champs dans les tables articles

        LigneFeuilleArticle."Invoice Customer No." := SalesHeader."Invoice Customer No.";
        LigneFeuilleArticle."Campaign No." := SalesHeader."Campaign No.";
        LigneFeuilleArticle."Sales Commission" := SalesLine."Sales Commission";


        LigneFeuilleArticle."Nature Commande" := SalesHeader."Nature Commande"; // AD Le 14-09-2015 => 7FONS
    END;

    PROCEDURE UpdateOrderShipmentStatus(VAR SalesHeader: Record 36);
    VAR
        SalesLine: Record "Sales Line";
    BEGIN
        // AD Le 24-05-2007 => Gestion de l'‚tat de livraison de la commande.
        IF SalesHeader."Document Type" <> SalesHeader."Document Type"::Order THEN
            EXIT;

        SalesHeader.CALCFIELDS("Completely Shipped");
        IF SalesHeader."Completely Shipped" THEN BEGIN
            //    SalesHeader."Shipment Status" := SalesHeader."Shipment Status"::Livr‚e;
            SalesHeader.Status := SalesHeader.Status::Released;
        END
        ELSE BEGIN
            // SalesHeader."Shipment Status" := SalesHeader."Shipment Status"::"A Livrer";

            SalesLine.RESET();
            SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
            SalesLine.SETRANGE("Document No.", SalesHeader."No.");
            SalesLine.SETRANGE(Type, SalesLine.Type::Item);
            SalesLine.SETFILTER("Quantity Shipped", '<>0');
            IF SalesLine.FINDFIRST() THEN;
            //       SalesHeader."Shipment Status" := SalesHeader."Shipment Status"::Reliquat;

            // Si la commande n'est pas livr‚e entiŠrement, on la remet a pr‚parer
            //SalesHeader.Status := SalesHeader.Status::Preparate;
        END;


        SalesHeader.MODIFY();
        EXIT;
    END;

    PROCEDURE UpdateCustCampaignNo(pSalesInvHeader: Record 112);
    VAR
        lCustomer: Record 18;
        lSalesInvHeader: Record 112;
    BEGIN
        // ANI Le 19-04-2016 Ticket 9911 mise … jour du nø de campagne origine de la fiche client

        // la facture doit poss‚der un nø de campagne...
        IF pSalesInvHeader."Campaign No." = '' THEN EXIT;

        lCustomer.GET(pSalesInvHeader."Sell-to Customer No.");

        // ...un client dont le nø campagne origine n'a jamais ‚t‚ initialis‚
        IF lCustomer."Source Campaign No." <> '' THEN EXIT;

        // on recherche si d'autres factures existent...
        CLEAR(lSalesInvHeader);
        lSalesInvHeader.SETRANGE("Sell-to Customer No.", lCustomer."No.");
        // (excluant la facture nouvellement cr‚‚)
        lSalesInvHeader.SETFILTER("No.", '<>%1', pSalesInvHeader."No.");
        // ...et si aucune n'existe...
        IF lSalesInvHeader.ISEMPTY THEN BEGIN
            // ...on enregistre alors le nø de campagne sur la fiche client
            lCustomer."Source Campaign No." := pSalesInvHeader."Campaign No.";
            lCustomer.MODIFY();
        END;
    END;

    procedure CopySalesDiscToSalesDisc(var FromSalesLineDisc: Record "Sales Line Discount ESK"; var ToSalesLineDisc: Record "Sales Line Discount ESK")
    begin
        if FromSalesLineDisc.FindSet() then
            repeat
                ToSalesLineDisc := FromSalesLineDisc;
                ToSalesLineDisc.Insert();
            until FromSalesLineDisc.Next() = 0;
    end;
    //>> Mig CU80

    //<< Mig CU6500
    PROCEDURE CallPostedItemTrackingPrinter(InvoiceRowID: Text[100]; VAR TempItemLedgEntry: Record "Item Ledger Entry" TEMPORARY): Boolean;
    var
        ItemTrackingDocManagement: Codeunit "Item Tracking Doc. Management";
    BEGIN
        // Used when calling Item Tracking from invoiced documents:
        ItemTrackingDocManagement.RetrieveEntriesFromPostedInvoice(TempItemLedgEntry, InvoiceRowID);
        IF NOT TempItemLedgEntry.ISEMPTY THEN
            EXIT(TRUE);

        EXIT(FALSE);
    END;

    PROCEDURE CallPostedItemTracking(VAR TempItemLedgEntry: Record "Item Ledger Entry" TEMPORARY; Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer): Boolean;
    var
        ItemTrackingDocManagement: Codeunit "Item Tracking Doc. Management";
    BEGIN

        ItemTrackingDocManagement.RetrieveEntriesFromShptRcpt(TempItemLedgEntry, Type, Subtype, ID, BatchName, ProdOrderLine, RefNo);
        IF NOT TempItemLedgEntry.ISEMPTY THEN
            EXIT(TRUE);

        EXIT(FALSE);
    END;
    //>> Mig CU6500
    procedure SetClosed(PurchRcptHeader: Record "Purch. Rcpt. Header"; pbln_Closed: Boolean)
    var
        rec_ReceiptLine: Record "Purch. Rcpt. Line";
    begin
        // ESKVN1.0 => Clôture les lignes pour ne plus les prendre en compte dans l'affectation des frais anenxes
        PurchRcptHeader.Closed := not PurchRcptHeader.Closed;
        PurchRcptHeader.Modify();
        rec_ReceiptLine.Reset();
        rec_ReceiptLine.SetRange("Document No.", PurchRcptHeader."No.");
        rec_ReceiptLine.ModifyAll(Closed, PurchRcptHeader.Closed);
    end;
}

