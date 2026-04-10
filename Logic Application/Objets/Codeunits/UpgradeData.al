namespace LogicApplication.LogicApplication;

codeunit 50011 "Upgrade Data"
{
    procedure MAJTarif()
    var
        SalesPrice: Record Microsoft.Sales.Pricing."Sales Price";
        PurchasePrice: Record Microsoft.Purchases.Pricing."Purchase Price";
        SalesLineDiscount: Record Microsoft.Sales.Pricing."Sales Line Discount";
        PurchdLineDiscount: Record Microsoft.Purchases.Pricing."Purchase Line Discount";
        SalesPriceESK: Record "Sales Price ESK";
        PurchasePriceESK: Record "Purchase Price ESK";
        SalesLineDiscountESK: Record "Sales Line Discount ESK";
        PurchaseLineDiscountESK: Record "Purchase Line Discount ESK";
        ProgressDialog: Dialog;
        TotalRecords: Integer;
        ProcessedRecords: Integer;
        SalesPriceCount: Integer;
        PurchasePriceCount: Integer;
        SalesDiscountCount: Integer;
        PurchaseDiscountCount: Integer;
        ErrorCount: Integer;
        ProgressTxt: Label 'Migration en cours...\\Étape: #1##########\Progression: #2###### / #3######\Enregistrements traités: #4######';
        ConfirmUpgradeLbl: Label 'Voulez-vous vraiment démarrer la migration des tarifs?\\Cela va migrer:\- Prix de vente\- Prix d\''achat\- Remises de vente\- Remises d\''achat\\Continuer?';
        UpgradeCompletedLbl: Label 'Migration terminée avec succès.\\Prix de vente migrés: %1\Prix d\''achat migrés: %2\Remises de vente migrées: %3\Remises d\''achat migrées: %4\\Erreurs: %5';
        StepLbl: Label '%1';
    begin
        if not Confirm(ConfirmUpgradeLbl, false) then
            exit;
        //Supprimer les tables à alimenter
        SalesPriceESK.DeleteAll();
        PurchasePriceESK.DeleteAll();
        SalesLineDiscountESK.DeleteAll();
        PurchaseLineDiscountESK.DeleteAll();
        // Calculate total records
        TotalRecords := SalesPrice.Count() + PurchasePrice.Count() +
                       SalesLineDiscount.Count() + PurchdLineDiscount.Count();

        if TotalRecords = 0 then begin
            Message('Aucun enregistrement à migrer.');
            exit;
        end;

        ProgressDialog.Open(ProgressTxt);
        ProcessedRecords := 0;
        ErrorCount := 0;

        // Migrate Sales Prices
        ProgressDialog.Update(1, StrSubstNo(StepLbl, 'Prix de vente'));
        if SalesPrice.FindSet() then
            repeat
                if MigrateSalesPrice(SalesPrice, SalesPriceESK) then
                    SalesPriceCount += 1
                else
                    ErrorCount += 1;

                ProcessedRecords += 1;
                ProgressDialog.Update(2, ProcessedRecords);
                ProgressDialog.Update(3, TotalRecords);
                ProgressDialog.Update(4, SalesPriceCount);
            until SalesPrice.Next() = 0;

        // Migrate Purchase Prices
        ProgressDialog.Update(1, StrSubstNo(StepLbl, 'Prix d\''achat'));
        if PurchasePrice.FindSet() then
            repeat
                if MigratePurchasePrice(PurchasePrice, PurchasePriceESK) then
                    PurchasePriceCount += 1
                else
                    ErrorCount += 1;

                ProcessedRecords += 1;
                ProgressDialog.Update(2, ProcessedRecords);
                ProgressDialog.Update(3, TotalRecords);
                ProgressDialog.Update(4, PurchasePriceCount);
            until PurchasePrice.Next() = 0;

        // Migrate Sales Line Discounts
        ProgressDialog.Update(1, StrSubstNo(StepLbl, 'Remises de vente'));
        // SalesLineDiscount.SetFilter(Type, '2');
        if SalesLineDiscount.FindSet() then
            repeat
                if MigrateSalesLineDiscount(SalesLineDiscount, SalesLineDiscountESK) then
                    SalesDiscountCount += 1
                else
                    ErrorCount += 1;

                ProcessedRecords += 1;
                ProgressDialog.Update(2, ProcessedRecords);
                ProgressDialog.Update(3, TotalRecords);
                ProgressDialog.Update(4, SalesDiscountCount);
            until SalesLineDiscount.Next() = 0;

        // Migrate Purchase Line Discounts
        ProgressDialog.Update(1, StrSubstNo(StepLbl, 'Remises d\''achat'));
        if PurchdLineDiscount.FindSet() then
            repeat
                if MigratePurchaseLineDiscount(PurchdLineDiscount, PurchaseLineDiscountESK) then
                    PurchaseDiscountCount += 1
                else
                    ErrorCount += 1;

                ProcessedRecords += 1;
                ProgressDialog.Update(2, ProcessedRecords);
                ProgressDialog.Update(3, TotalRecords);
                ProgressDialog.Update(4, PurchaseDiscountCount);
            until PurchdLineDiscount.Next() = 0;

        ProgressDialog.Close();

        Message(UpgradeCompletedLbl, SalesPriceCount, PurchasePriceCount,
                SalesDiscountCount, PurchaseDiscountCount, ErrorCount);
    end;

    local procedure MigrateSalesPrice(var SalesPrice: Record Microsoft.Sales.Pricing."Sales Price"; var SalesPriceESK: Record "Sales Price ESK"): Boolean
    begin
        Clear(SalesPriceESK);
        SalesPriceESK.TransferFields(SalesPrice);
        SalesPriceESK."Entry No." := 0;

        if SalesPriceESK.Insert(true) then
            exit(true);

        exit(false);
    end;

    local procedure MigratePurchasePrice(var PurchasePrice: Record Microsoft.Purchases.Pricing."Purchase Price"; var PurchasePriceESK: Record "Purchase Price ESK"): Boolean
    begin
        Clear(PurchasePriceESK);
        PurchasePriceESK.TransferFields(PurchasePrice);
        PurchasePriceESK."Entry No." := 0;

        if PurchasePriceESK.Insert(true) then
            exit(true);

        exit(false);
    end;

    local procedure MigrateSalesLineDiscount(var SalesLineDiscount: Record Microsoft.Sales.Pricing."Sales Line Discount"; var SalesLineDiscountESK: Record "Sales Line Discount ESK"): Boolean
    begin
        Clear(SalesLineDiscountESK);
        SalesLineDiscountESK.TransferFields(SalesLineDiscount);
        SalesLineDiscountESK."Line Discount 1 % ESK" := SalesLineDiscount."Line Discount 1 %";
        SalesLineDiscountESK."Line Discount 2 % ESK" := SalesLineDiscount."Line Discount 2 %";
        SalesLineDiscountESK."Line Discount 3 % ESK" := SalesLineDiscount."Line Discount 3 %";
        SalesLineDiscountESK."Entry No." := 0;
        if (SalesLineDiscount.Type = 2) then
            SalesLineDiscountESK.Type := SalesLineDiscountESK.Type::"All Items";
        if SalesLineDiscountESK.Insert(true) then
            exit(true);

        exit(false);
    end;

    local procedure MigratePurchaseLineDiscount(var PurchdLineDiscount: Record Microsoft.Purchases.Pricing."Purchase Line Discount"; var PurchaseLineDiscountESK: Record "Purchase Line Discount ESK"): Boolean
    begin
        Clear(PurchaseLineDiscountESK);
        PurchaseLineDiscountESK.TransferFields(PurchdLineDiscount);
        PurchaseLineDiscountESK."Line Discount 1 % ESK" := PurchdLineDiscount."Line Discount 1 %";
        PurchaseLineDiscountESK."Line Discount 2 % ESK" := PurchdLineDiscount."Line Discount 2 %";
        PurchaseLineDiscountESK."Line Discount 3 % ESK" := PurchdLineDiscount."Line Discount 3 %";
        PurchaseLineDiscountESK."Entry No." := 0;

        if PurchaseLineDiscountESK.Insert(true) then
            exit(true);

        exit(false);
    end;
}
