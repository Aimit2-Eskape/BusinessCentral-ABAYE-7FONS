codeunit 50025 "Creation Colisage"
{

    TableNo = "Sales Shipment Header";

    trigger OnRun()
    var
        LignesLivraison: Record "Sales Shipment Line";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        TempItemLedgEntry: Record "Item Ledger Entry" temporary;
        PackingList: Record "Packing List EDI";
        NoLigne: Integer;
        NoColis: Integer;
        Rec_client: Record Customer;
        CodeunitFunctions: Codeunit "Codeunit Functions";
    begin
        LignesLivraison.RESET();
        LignesLivraison.SETRANGE("Document No.", Rec."No.");
        LignesLivraison.SETRANGE(Type, LignesLivraison.Type::Item);
        LignesLivraison.SETFILTER(Quantity, '<>0');
        IF LignesLivraison.ISEMPTY THEN
            EXIT;

        IF Rec_client.GET(Rec."Sell-to Customer No.") THEN;

        IF NOT Rec_client."Export Format Liste Colisage" THEN
            EXIT;

        PackingList.SETRANGE("No. Packing List", Rec."No.");
        IF NOT PackingList.ISEMPTY THEN
            EXIT;

        CLEAR(PackingList);

        LignesLivraison.RESET();
        LignesLivraison.SETRANGE("Document No.", Rec."No.");
        LignesLivraison.SETRANGE(Type, LignesLivraison.Type::Item);
        LignesLivraison.SETFILTER(Quantity, '<>0');

        IF LignesLivraison.FINDSET() then
            REPEAT
                TempItemLedgEntry.DELETEALL();
                CodeunitFunctions.CallPostedItemTracking(TempItemLedgEntry, DATABASE::"Sales Shipment Line", 0, Rec."No.", '', 0, LignesLivraison."Line No.");

                IF TempItemLedgEntry.FINDSET() then
                    REPEAT
                        NoLigne := NoLigne + 10000;
                        NoColis := NoColis + 1;
                        PackingList.INIT();
                        PackingList."No. Packing List" := Rec."No.";
                        PackingList."N° Ligne" := NoLigne;
                        PackingList."N° expedition magasin" := '';
                        PackingList."N° Ligne B.P." := 0;
                        PackingList."N° expedition enregistré" := '';
                        PackingList."N° BL" := Rec."No.";
                        PackingList."N° Ligne BL" := LignesLivraison."Line No.";
                        PackingList."N° article" := LignesLivraison."No.";
                        PackingList.Désignation := LignesLivraison.Description;
                        PackingList."Désignation 2" := LignesLivraison."Description 2";
                        PackingList."Quantité Dans le colis" := TempItemLedgEntry.Quantity;
                        PackingList."Quantité à expédié" := TempItemLedgEntry.Quantity;
                        PackingList."Numero de Colis" := FORMAT(NoColis);
                        PackingList."N° de lot" := TempItemLedgEntry."Lot No.";
                        PackingList."Date DLC" := TempItemLedgEntry."Specifique Expiration Date";
                        PackingList.INSERT;
                    UNTIL TempItemLedgEntry.NEXT() = 0
                ELSE BEGIN
                    NoLigne := NoLigne + 10000;
                    NoColis := NoColis + 1;
                    PackingList.INIT();
                    PackingList."No. Packing List" := Rec."No.";
                    PackingList."N° Ligne" := NoLigne;
                    PackingList."N° expedition magasin" := '';
                    PackingList."N° Ligne B.P." := 0;
                    PackingList."N° expedition enregistré" := '';
                    PackingList."N° BL" := Rec."No.";
                    PackingList."N° Ligne BL" := LignesLivraison."Line No.";
                    PackingList."N° article" := LignesLivraison."No.";
                    PackingList.Désignation := LignesLivraison.Description;
                    PackingList."Désignation 2" := LignesLivraison."Description 2";
                    PackingList."Quantité Dans le colis" := LignesLivraison.Quantity;
                    PackingList."Quantité à expédié" := LignesLivraison.Quantity;
                    PackingList."Numero de Colis" := FORMAT(NoColis);
                    PackingList.INSERT;
                END;
            UNTIL LignesLivraison.NEXT() = 0;
    end;
}

