tableextension 50561 "Item Logic" extends Item //27
{
    fields
    {
        Modify(Description)
        {
            trigger OnAfterValidate()
            var
                LBOMLine: Record "Production BOM Line";
            begin
                // AD Le 29-01-2015 => Modif des nomenclatures
                LBOMLine.SetRange(Type, LBOMLine.Type::Item);
                LBOMLine.SetRange("No.", "No.");
                LBOMLine.ModifyAll(Description, Description);
                // FIN AD Le 29-01-2015
            end;
        }
        Modify("Description 2")
        {
            trigger OnAfterValidate()
            var
                LBOMLine: Record "Production BOM Line";
            begin
                // AD Le 29-01-2015 => Modif des nomenclatures
                LBOMLine.SetRange(Type, LBOMLine.Type::Item);
                LBOMLine.SetRange("No.", "No.");
                LBOMLine.ModifyAll("Description 2", "Description 2");
                // FIN AD Le 29-01-2015
            end;
        }
        modify("No Lot Spécifique par défaut")
        {
            trigger OnAfterValidate()
            begin
                TestField("Item Tracking Code");// AD Le 14-06-2016
            end;
        }
        modify("DLUO par défaut")
        {
            trigger OnAfterValidate()
            begin
                TestField("Item Tracking Code");// AD Le 14-06-2016
            end;
        }

        modify("Process Blocked")
        {
            trigger OnAfterValidate()
            begin
                // AD Le 26-08-2009 => Gestion avancé du bloque
                Validate(Blocked, "Process Blocked" = "Process Blocked"::"Ventes & Achats");
                // FIN AD Le 26-08-2009
            end;
        }
    }

    procedure GetRefFournisseur(_pNoFrn: Code[20]; _pVariant: Code[10]): Code[20]
    var
        LRefFrn: Record "Item Vendor";
    begin
        // Retourne la référence fournisseur du produit
        if _pNoFrn = '' then
            _pNoFrn := "Vendor No.";

        if _pNoFrn = "Vendor No." then
            if "Vendor Item No." <> '' then
                exit("Vendor Item No.");


        Clear(LRefFrn);
        LRefFrn.SetRange("Vendor No.", _pNoFrn);
        LRefFrn.SetRange("Item No.", "No.");
        LRefFrn.SetRange("Variant Code", _pVariant);
        if LRefFrn.FindFirst() then
            exit(LRefFrn."Vendor Item No.");
    end;

    procedure GetNameFournisseur(CodeFournisseur: Code[20]): Text[50]
    var
        _vendor: Record Vendor;
    begin
        if _vendor.Get(CodeFournisseur) then
            exit(_vendor.Name)
        else
            exit('');
    end;

    procedure CalcAttenduReserve(var _Attendu: Decimal; var "_Reservé": Decimal)
    begin
        CalcFields("Qty. on Component Lines", "Planning Issues (Qty.)",
          "Qty. on Sales Order", "Qty. on Service Order",
          "Trans. Ord. Shipment (Qty.)",
          Inventory,
          "Scheduled Receipt (Qty.)", "Purch. Req. Receipt (Qty.)", "Qty. on Purch. Order",
          "Trans. Ord. Receipt (Qty.)", "Qty. in Transit"
          );


        _Reservé := "Qty. on Component Lines" + "Planning Issues (Qty.)" +
          "Qty. on Sales Order" + "Qty. on Service Order" +
          "Trans. Ord. Shipment (Qty.)";

        _Attendu := "Scheduled Receipt (Qty.)" +
          "Qty. on Purch. Order" + "Trans. Ord. Receipt (Qty.)" +
          "Qty. in Transit";
    end;

    procedure GetDernierCoutAvecFrais(_pVariante: Code[10]; _pDateLimite: Date): Decimal
    var
        LItemLedgerEntry: Record "Item Ledger Entry";
        LVaraiant: Record "Item Variant";
    begin
        // AD Le 11-12-2014 => Cette fonction retourne le cout de la dernière reception avec les frais annexes
        Clear(LItemLedgerEntry);
        LItemLedgerEntry.SetRange("Item No.", "No.");
        LItemLedgerEntry.SetRange("Entry Type", LItemLedgerEntry."Entry Type"::Purchase);
        if _pVariante <> '' then
            LItemLedgerEntry.SetFilter("Variant Code", _pVariante);
        //LItemLedgerEntry.SETFILTER("Location Code", "Location Filter");

        if _pDateLimite <> 0D then
            LItemLedgerEntry.SetRange("Posting Date", 0D, _pDateLimite);

        //LItemLedgerEntry.SETFILTER("Posting Date", '%1', "Date Filter");
        LItemLedgerEntry.SetFilter("Cost Amount (Actual)", '<>%1', 0);
        if LItemLedgerEntry.FindLast() then begin
            LItemLedgerEntry.CalcFields("Cost Amount (Actual)");
            exit(LItemLedgerEntry."Cost Amount (Actual)" / LItemLedgerEntry.Quantity);
        end
        else
            if _pVariante <> '' then begin
                LVaraiant.Get("No.", _pVariante);
                EXIT(LVaraiant."Dernier Cout NAV2.60");
            end
            else
                exit("Last Direct Cost");
    end;

    procedure "GetDernierCoutValidé"(_pVariante: Code[10]): Boolean
    var
        LItemLedgerEntry: Record "Item Ledger Entry";
        LVariant: Record "Item Variant";
        Lreceipt: Record "Purch. Rcpt. Header";
    begin
        // AD Le 11-12-2014 => Cette fonction retourne vrai si la derclière reception est soldée
        Clear(LItemLedgerEntry);
        LItemLedgerEntry.SetRange("Item No.", "No.");
        LItemLedgerEntry.SetRange("Entry Type", LItemLedgerEntry."Entry Type"::Purchase);
        if _pVariante <> '' then
            LItemLedgerEntry.SetFilter("Variant Code", _pVariante);

        LItemLedgerEntry.SetFilter("Cost Amount (Actual)", '<>%1', 0);
        if LItemLedgerEntry.FindLast() then begin
            Lreceipt.Get(LItemLedgerEntry."Document No.");
            exit(Lreceipt.Closed);
        end
        else
            if _pVariante = '' then
                exit(false)
            else begin
                LVariant.Get("No.", _pVariante);
                EXIT(LVariant."Dernier Achat 2,60" <> 0D);
            end;
    end;

    procedure GetQteDernierArrivage(_pVariante: Code[10]; _pDateLimite: Date): Decimal
    var
        LItemLedgerEntry: Record "Item Ledger Entry";
    // LVaraiant: Record "Item Variant";
    begin
        // AD Le 30-03-2015 => Cette fonction retourne la quantité de la derbière réception
        Clear(LItemLedgerEntry);
        LItemLedgerEntry.SetRange("Item No.", "No.");
        LItemLedgerEntry.SetRange("Entry Type", LItemLedgerEntry."Entry Type"::Purchase);
        if _pVariante <> '' then
            LItemLedgerEntry.SetFilter("Variant Code", _pVariante);

        if _pDateLimite <> 0D then
            LItemLedgerEntry.SetRange("Posting Date", 0D, _pDateLimite);

        if LItemLedgerEntry.FindLast() then
            exit(LItemLedgerEntry.Quantity);
    end;
}

