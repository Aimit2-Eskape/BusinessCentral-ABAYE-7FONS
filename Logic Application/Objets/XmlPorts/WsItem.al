xmlport 50070 WsItem
{
    UseDefaultNamespace = true;

    schema
    {
        textelement(WsSalesPrice)
        {
            tableelement("Sales Price"; "Sales Price ESK")
            {
                XmlName = 'WsSalesPrice';
                fieldelement(ItemNo; "Sales Price"."Item No.")
                {
                }
                textelement(netunitprice)
                {
                    XmlName = 'UnitPrice';
                }
                fieldelement(Description; "Sales Price"."Item Description")
                {
                }
                textelement(gencod)
                {
                    XmlName = 'GenCod';
                }
                textelement(categoryname)
                {
                    XmlName = 'CategoryName';
                }
                textelement(categorycode)
                {
                    XmlName = 'CategoryCode';
                }
                textelement(netweight)
                {
                    XmlName = 'NetWeight';
                }
                textelement(colisage)
                {
                    XmlName = 'Colisage';
                }
                textelement(inventory)
                {
                    XmlName = 'Inventory';
                }
                textelement(productgroupcode)
                {
                    XmlName = 'ProductGroupCode';
                }
                textelement(productgroupname)
                {
                    XmlName = 'ProductGroupName';
                }

                trigger OnAfterGetRecord()
                var
                    Category: Record "Item Category";
                    ProductGroup_: Record "Item Category";
                // ProductGroup: Record 5723;
                //CuSPCM: Codeunit "Sales Price Calc. Mgt.";
                begin

                    IF NOT Item.GET("Sales Price"."Item No.") THEN currXMLport.SKIP();
                    // on n'envoit pas les articles pas publiables ou pas EAN13
                    IF Item.GTIN = '' THEN currXMLport.SKIP();
                    IF Item."Publiable site B2B" = FALSE THEN currXMLport.SKIP();

                    // IF NOT ProductGroup.GET(Item."Item Category Code", Item."Product Group Code") THEN;
                    ProductGroup_.SetRange("Parent Category", Item."Item Category Code");
                    if not ProductGroup_.FindSet() then;

                    IF NOT Category.GET(Item."Item Category Code") THEN;

                    Item.CALCFIELDS(Inventory);
                    GenCod := Item.GTIN;
                    CategoryCode := Category."Parent Category";
                    IF NOT ProductGroup_.Get(Category."Parent Category") THEN;
                    CategoryName := ProductGroup_.Description;

                    ProductGroupCode := Category.Code;
                    ProductGroupName := Category.Description;

                    NetWeight := FORMAT(Item."Net Weight");
                    Colisage := FORMAT(Item."Sales multiple");
                    Inventory := FORMAT(Item.Inventory);
                    // AD Le 16-10-2017
                    NetUnitPrice := FORMAT("Sales Price"."Unit Price" * (1 - GetDiscountSimple(CodeClient, Item."No.") / 100));
                end;
            }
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
    //<<Mig CU7000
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

    var
        Item: Record Item;
        CodeClient: Code[10];
        Qty: Decimal;
        QtyPerUOM: Decimal;
        TempSalesLineDisc: Record "Sales Line Discount ESK" TEMPORARY;

    procedure InitCodeClient(_pCodeClient: Code[10])
    begin
        CodeClient := _pCodeClient;
    end;

    PROCEDURE GetSalesDisc(VAR TempSalesLineDisc: Record "Sales Line Discount ESK"; CustNo: Code[20]; ContNo: Code[20]; CustDiscGrCode: Code[20]; CampaignNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; StartingDate: Date; ShowAll: Boolean; Qty: Decimal; TypeRemise: Integer): Decimal;
    VAR
        ItemUoM: Record 5404;
        "Discount %": Decimal;
        "Sales Price Calc. Mgt.": Codeunit "Sales Price Calc. Mgt. ESK";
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
    //>>Mig CU7000
}

