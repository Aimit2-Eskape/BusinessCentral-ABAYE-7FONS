codeunit 50070 "ECommerce Functions Item"
{

    trigger OnRun()
    var
        pItemNo: Record Item;
        prix: Decimal;
        price: Decimal;
    begin
        /*price := 1;
        GetProductPrice('KKK','205479', price);
        MESSAGE(FORMAT(price));*/

    end;

    var
        Error_002: Label 'Article [%1] inconnu';
        Item: Record Item;
        TempSalesPrice: Record "Sales Price ESK" temporary;
        Qty: Decimal;
        "Sales Price Calc. Mgt.": Codeunit "Sales Price Calc. Mgt. ESK";
        QtyPerUOM: Decimal;
        FoundSalesPrice: Boolean;
        TempSalesLineDisc: Record "Sales Line Discount ESK" TEMPORARY;

    procedure GetProducts(var WsSalesPrice: XMLport WsItem; CustNo: Text[20])
    var
        Customer: Record Customer;
        SalesPrice: Record "Sales Price ESK";
    begin
        Customer.GET(CustNo);

        // filtrage par Groupe tarif client
        SalesPrice.SETRANGE(SalesPrice."Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
        // filtrage sur code vente
        SalesPrice.SETRANGE(SalesPrice."Sales Code", Customer."Customer Price Group");
        // filtrage sur la date
        SalesPrice.SETFILTER("Starting Date", '%1|<=%2', 0D, TODAY);
        SalesPrice.SETFILTER("Ending Date", '%1|>=%2', 0D, TODAY);
        WsSalesPrice.InitCodeClient(Customer."No."); // AD Le 16-10-2017
        WsSalesPrice.SETTABLEVIEW(SalesPrice);
    end;

    procedure GetProductPrice(itemNo: Text; custNo: Text[20]; var price: Decimal)

    begin
        price := GetUnitPriceSimple(custNo, itemNo);

        price := price * (1 - GetDiscountSimple(custNo, itemNo) / 100); // AD Le 16-10-2017
    end;
    //<<Mig CU7000
    PROCEDURE GetSalesDisc(VAR TempSalesLineDisc: Record "Sales Line Discount ESK"; CustNo: Code[20]; ContNo: Code[20]; CustDiscGrCode: Code[20]; CampaignNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; StartingDate: Date; ShowAll: Boolean; Qty: Decimal; TypeRemise: Integer): Decimal;
    VAR
        ItemUoM: Record 5404;
        "Discount %": Decimal;
    BEGIN
        // Cette fonction retoune la remise apllicable pour un article … un client.

        // Charge l'article
        IF NOT Item.GET(ItemNo) THEN
            EXIT(0);

        // Charge les qty
        IF UOM <> '' THEN BEGIN
            ItemUoM.GET(ItemNo, UOM);
            SetUoM(Qty, ItemUoM."Qty. per Unit of Measure");
        END
        ELSE
            SetUoM(Qty, 1);

        // Charge les remises
        "Sales Price Calc. Mgt.".FindSalesLineDisc(TempSalesLineDisc, CustNo, ContNo, CustDiscGrCode,
            '', ItemNo, Item."Item Disc. Group", VariantCode, UOM, CurrencyCode, StartingDate, ShowAll);

        // Cherche la meilleure remise
        "Sales Price Calc. Mgt.".CalcBestLineDisc(TempSalesLineDisc);

        // AD Le 15-01-2008 => MIG V5 -> Ajout du TypeRemise
        CASE TypeRemise OF
            0:
                "Discount %" := TempSalesLineDisc."Line Discount %";
        //  1 : "Discount %" := TempSalesLineDisc."Line Discount 1 %";
        //  2 : "Discount %" := TempSalesLineDisc."Line Discount 2 %";
        END;

        EXIT("Discount %");
    END;

    LOCAL PROCEDURE SetUoM(Qty2: Decimal; QtyPerUoM2: Decimal);
    BEGIN
        Qty := Qty2;
        QtyPerUOM := QtyPerUoM2;
    END;

    PROCEDURE GetUnitPriceSimple(CustNo: Code[20]; ItemNo: Code[20]): Decimal;
    VAR
        "Discount %": Decimal;
        "Unit Price": Decimal;
        Customer: Record 18;
    BEGIN
        Customer.GET(CustNo);
        Item.GET(ItemNo);
        GetUnitPrice(TempSalesPrice, CustNo, '', Customer."Customer Price Group", '', ItemNo, '', Item."Sales Unit of Measure", '', WORKDATE, FALSE, Item."Sales multiple", "Discount %", "Unit Price");
        EXIT(TempSalesPrice."Unit Price");
    END;

    PROCEDURE GetUnitPrice(VAR TempSalesPrice: Record "Sales Price ESK"; CustNo: Code[20]; ContNo: Code[20]; CustPriceGrCode: Code[10]; CampaignNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; StartingDate: Date; ShowAll: Boolean; Qty: Decimal; VAR "Discount %": Decimal; VAR "Unit Price": Decimal): Boolean;
    VAR
        ItemUoM: Record 5404;
    BEGIN
        // Cette fonction retoune Vrai si il existe des tarif et faut si il en existe pas.
        // Elle renvoi en paramŠtre le prix et la remise (la remise … 0 si le prix est net)

        // Charge l'article
        IF NOT Item.GET(ItemNo) THEN
            EXIT(FALSE);

        // Charge les qtes
        IF UOM <> '' THEN BEGIN
            ItemUoM.GET(ItemNo, UOM);
            SetUoM(Qty, ItemUoM."Qty. per Unit of Measure");
        END
        ELSE
            SetUoM(Qty, 1);

        // Cherche les prix
        "Sales Price Calc. Mgt.".FindSalesPrice(TempSalesPrice, CustNo, ContNo, CustPriceGrCode,
            '', ItemNo, VariantCode, UOM, CurrencyCode, StartingDate, ShowAll);

        // Cherche le meilleur prix
        "Sales Price Calc. Mgt.".CalcBestUnitPrice(TempSalesPrice);


        IF FoundSalesPrice THEN BEGIN
            // Si c'est un prix net, on met la remise … 0
            IF NOT TempSalesPrice."Allow Line Disc." THEN
                "Discount %" := 0;
            "Unit Price" := TempSalesPrice."Unit Price";
            EXIT(TRUE);
        END
        ELSE
            EXIT(FALSE);
    END;

    PROCEDURE GetDiscountSimple(CustNo: Code[20]; ItemNo: Code[20]): Decimal;
    VAR
        "Discount %": Decimal;
        "Unit Price": Decimal;
        Customer: Record 18;
        LTypeRemise: Integer;
    BEGIN
        Customer.GET(CustNo);
        Item.GET(ItemNo);
        EXIT(GetSalesDisc(TempSalesLineDisc, CustNo, '', Customer."Customer Disc. Group", '', ItemNo, '', Item."Sales Unit of Measure", '', WORKDATE, FALSE, Item."Sales multiple", LTypeRemise));
    END;

    //>>Mig CU7000
}

