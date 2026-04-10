tableextension 50167 "Warehouse Shipment Header" extends "Warehouse Shipment Header" //7320
{
    procedure GetSourceDoc(Rec_WhseShipmentHeader: Record "Warehouse Shipment Header"; var VSourceType: Integer; var VSourceNo: Code[20])
    var
        Rec_WhseShipmentLine: Record "Warehouse Shipment Line";
    begin
        Rec_WhseShipmentLine.RESET();
        Rec_WhseShipmentLine.SETRANGE("No.", Rec_WhseShipmentHeader."No.");
        IF Rec_WhseShipmentLine.FINDFIRST() THEN BEGIN
            VSourceType := Rec_WhseShipmentLine."Source Type";
            VSourceNo := Rec_WhseShipmentLine."Source No.";
        END ELSE BEGIN
            VSourceType := 0;
            VSourceNo := '';
        END;
    end;

    procedure SetOrdersToPreparate()
    var
        WhseShptLine: Record "Warehouse Shipment Line";
        Tmp_SalesHeader: Record "Sales Header" temporary;
        rec_SalesHeader: Record "Sales Header";
        ReleaseSalesDoc: Codeunit "Release Sales Document";
    begin
        // ESKVN1.0 => Mise en préparation de chaque commande en reliquat

        // Stock dans une table temporaire toutes les commandes en reliquat, on part du principe que si une ligne existe c'est qu'elle est en reliquat
        WhseShptLine.SETRANGE("No.", "No.");
        IF WhseShptLine.FINDSET() THEN
            REPEAT
                IF (WhseShptLine."Source Type" = 37) AND (WhseShptLine."Source Subtype" = 1) THEN BEGIN
                    Tmp_SalesHeader.INIT();
                    Tmp_SalesHeader."Document Type" := Tmp_SalesHeader."Document Type"::Order;
                    Tmp_SalesHeader."No." := WhseShptLine."Source No.";
                    IF Tmp_SalesHeader.INSERT() THEN;
                END;
            UNTIL WhseShptLine.NEXT() = 0;

        IF Tmp_SalesHeader.FINDFIRST() THEN
            REPEAT
                rec_SalesHeader.GET(Tmp_SalesHeader."Document Type", Tmp_SalesHeader."No.");
                ReleaseSalesDoc.PerformManualRelease(rec_SalesHeader);
                rec_SalesHeader.Status := rec_SalesHeader.Status::"A Préparer";
                rec_SalesHeader.MODIFY();
            UNTIL Tmp_SalesHeader.NEXT() = 0;
    end;
}

