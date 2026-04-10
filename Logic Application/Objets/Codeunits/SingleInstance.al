codeunit 50009 "Single Instance"
{
    SingleInstance = true;

    //>> Mig T111
    var
        gSalesOrderLine: Record "Sales Line";
        gSalesInvHeader: Record "Sales Header";
        gSalesOrderHeader: Record "Sales Header";
        gCurrency: Record Currency;
        gRemoveApplication: Boolean;
        CallByFieldNoGlb: Integer;
        r: codeunit "No. Series";
        gWhseReceiptNo: Code[20];
        gNo: Code[20];


    procedure T111_SetParameters(pSalesOrderLine: Record "Sales Line"; pSalesInvHeader: Record "Sales Header"; pCurrency: Record Currency; pSalesOrderHeader: Record "Sales Header")
    begin
        gSalesOrderLine.Copy(pSalesOrderLine);
        gSalesInvHeader.Copy(pSalesInvHeader);
        gSalesOrderHeader.Copy(pSalesOrderHeader);
        gCurrency.Copy(pCurrency);
    end;

    procedure T111_GetParameters(var pSalesOrderLine: Record "Sales Line"; var pSalesInvHeader: Record "Sales Header"; var pCurrency: Record Currency; var pSalesOrderHeader: Record "Sales Header")
    begin
        pSalesOrderLine.Copy(gSalesOrderLine);
        pSalesInvHeader.Copy(gSalesInvHeader);
        pSalesOrderHeader.Copy(gSalesOrderHeader);
        pCurrency.Copy(gCurrency);
    end;
    //<< Mig T111
    //>> Mig T121
    var
        gPurchaseLine: Record "Purchase Line";


    procedure T121_SetPurchLine(pPurchaseLine: Record "Purchase Line")
    begin
        gPurchaseLine.Copy(pPurchaseLine);
    end;

    procedure T121_GetPurchLine(var pPurchaseLine: Record "Purchase Line")
    begin
        pPurchaseLine.Copy(gPurchaseLine);
    end;
    //<< Mig T121
    //>> Mig T10865
    var
        T10865_gSourceCode: Code[10];

    procedure T10865_SetSourceCode(pSourceCode: Code[10])
    begin
        T10865_gSourceCode := pSourceCode;
    end;

    procedure T10865_GetSourceCode(): Code[10]
    begin
        exit(T10865_gSourceCode);
    end;
    //<< Mig T10865

    PROCEDURE SetVariantCode(_pVariantCode: Code[20]);
    BEGIN
        // ESKVN1.0 => Suivi du code variante
        txtG_VariantCode := _pVariantCode;
    END;

    procedure GetVariantCode(): Code[20]
    begin
        exit(txtG_VariantCode);
    end;

    var
        txtG_VariantCode: Code[20];
    //<< Mig CU5805
    //>> Mig CU7000
    PROCEDURE SetCallByFieldNo(_pCallByFieldNo: Integer);
    BEGIN
        CallByFieldNoGlb := _pCallByFieldNo;
    END;

    procedure GetCallByFieldNo(): Integer
    begin
        exit(CallByFieldNoGlb);
    end;

    //<< Mig CU70000
    //>>Mig CU90
    procedure SetPostedWhseReceiptLineValues(pWhseReceiptNo: Code[20]; pNo: Code[20])
    begin
        gWhseReceiptNo := pWhseReceiptNo;
        gNo := pNo;
    end;

    procedure GetPostedWhseReceiptLineWhseReceiptNo(): Code[20]
    begin
        exit(gWhseReceiptNo);
    end;

    procedure GetPostedWhseReceiptLineNo(): Code[20]
    begin
        exit(gNo);
    end;

    procedure ClearPostedWhseReceiptLine()
    begin
        gWhseReceiptNo := '';
        gNo := '';
    end;
    //<<Mig CU90

}