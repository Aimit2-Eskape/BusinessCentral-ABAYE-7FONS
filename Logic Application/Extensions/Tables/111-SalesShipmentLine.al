tableextension 50510 "Sales Shipment Line Logic" extends "Sales Shipment Line" //111
{
    procedure GetInfoLot(_pType: Code[10]): Text
    var
        LEcr: Record "Item Ledger Entry";
        TxtLot: Text;
        Item: Record Item;
        Conditionnement: Decimal;
        CR: Char;
        LF: Char;
    begin
        CR := 13;
        LF := 10;
        if Type <> Type::Item then exit;
        TxtLot := '';
        Clear(LEcr);
        LEcr.SETCURRENTKEY("Document No.", "Document Type", "Document Line No.");
        LEcr.SetRange("Document Type", LEcr."Document Type"::"Sales Shipment");
        LEcr.SetRange("Document No.", "Document No.");
        LEcr.SetRange("Document Line No.", "Line No.");
        if LEcr.IsEmpty() then exit;
        LEcr.FindSet(false);
        TxtLot := '';
        repeat
            if TxtLot <> '' THEN TxtLot += FORMAT(CR, 0, '<Char>') + FORMAT(LF, 0, '<Char>');
            case _pType of
                'LOT':
                    TxtLot += LEcr."Lot No.";
                'DLUO':
                    TxtLot += Format(LEcr."Specifique Expiration Date");
                'QTE':
                    TxtLot += Format(-LEcr.Quantity);
                'CARTON':
                    begin
                        Item.Get(LEcr."Item No.");
                        Conditionnement := Item."Sales multiple";
                        if Conditionnement = 0 then Conditionnement := 1;
                        TxtLot += Format(Round(-LEcr.Quantity / Conditionnement, 1, '>'));
                    end;
            end;
        until LEcr.NEXT() = 0;

        exit(TxtLot);
    end;
}

