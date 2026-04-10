tableextension 50503 "Purchase Line Logic" extends "Purchase Line" //39
{
    fields
    {
        modify("Code Transitaire")
        {
            trigger OnAfterValidate()
            begin
                //UpdatePurchLines(FIELDCAPTION("Code Transitaire"));
            end;
        }
    }
    procedure UpdateTotalDiscount() DiscTotal: Decimal
    var
        Disc1: Decimal;
        Disc2: Decimal;
        Disc3: Decimal;
    begin
        Disc1 := 1 - ("Line Discount 1 %" / 100);
        Disc2 := 1 - ("Line Discount 2 %" / 100);
        Disc3 := 1 - ("Line Discount 3 %" / 100);
        DiscTotal := 100 - (Disc1 * Disc2 * Disc3 * 100);
    end;


    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        // ESKVN1.0 => Mise en place du HideValidationDialog
        HideValidationDialog := NewHideValidationDialog;
    end;

    procedure GetHideValidationDialog(): Boolean
    begin
        exit(HideValidationDialog);
    end;

    procedure ShortClose()
    var
        QtyToRcve: Decimal;
        CoutInitial: Decimal;
    begin
        // ESKVN1.0 => Possibilité de solder la ligne d'origine
        QtyToRcve := "Qty. to Receive";
        ShortCloseLine := true;
        SuspendStatusCheck(true);
        Validate("Initial Quantity", Quantity);
        CoutInitial := "Direct Unit Cost";
        Validate(Quantity, "Qty. to Receive" + "Quantity Received");
        Validate("Direct Unit Cost", CoutInitial);
        Validate("Qty. to Receive", QtyToRcve);
        SuspendStatusCheck(false);
    end;

    procedure GetShortCloseLine(): Boolean
    begin
        exit(ShortCloseLine);
    end;

    procedure ValidateNo()
    var
        LItemVar: Record "Item Variant";
    begin
        case Type of
            Type::Item:
                begin
                    Clear(LItemVar);
                    LItemVar.SetRange("Item No.", "No.");
                    LItemVar.SetRange(Obsolète, false);
                    if LItemVar.Count = 1 then begin
                        LItemVar.FindFirst();
                        Validate("Variant Code", LItemVar.Code);
                    end;

                end;
        end;
    end;

    procedure SuggestCopyAssignement()
    var
        rec_PurchLine: Record "Purchase Line";
        rec_ItemChargeAssgntLine: Record "Item Charge Assignment (Purch)";
        rec_NewItemChargeAssgntLine: Record "Item Charge Assignment (Purch)";
        lPurchaseHeader: Record "Purchase Header";
        NewItemChargeAssgntLineAmt: Decimal;
        AssignItemChargePurch: Codeunit "Item Charge Assgnt. (Purch.)";
    begin
        lPurchaseHeader := Rec.GetPurchHeader();
        // MCO Le 23-12-2014 => SAVEBAG -> Copie l'affectation des frais sur toutes les autres lignes de frais annexe

        // Récpuère les lignes d'affectation d'origine pour les copier vers les autres lignes
        rec_ItemChargeAssgntLine.Reset();
        rec_ItemChargeAssgntLine.SetRange("Document Type", "Document Type");
        rec_ItemChargeAssgntLine.SetRange("Document No.", "Document No.");
        rec_ItemChargeAssgntLine.SetRange("Document Line No.", "Line No.");

        // Récupère les autres lignes de frais annexes pour réaliser la copie
        rec_PurchLine.Reset();
        rec_PurchLine.SetRange("Document Type", "Document Type");
        rec_PurchLine.SetRange("Document No.", "Document No.");
        rec_PurchLine.SetRange(Type, rec_PurchLine.Type::"Charge (Item)");
        rec_PurchLine.SetFilter("Line No.", '<>%1', "Line No.");
        CalcFields("Qty. to Assign");

        // S'il existe des lignes dans les deux tables alors on propose de copier
        if (not rec_PurchLine.IsEmpty()) and (not rec_ItemChargeAssgntLine.IsEmpty()) then begin
            if Confirm(ESKVN001) then begin
                rec_PurchLine.FindFirst();
                repeat
                    // Supprime les éventuels affectations pour la ligne
                    rec_NewItemChargeAssgntLine.Reset();
                    rec_NewItemChargeAssgntLine.SetRange("Document Type", rec_PurchLine."Document Type");
                    rec_NewItemChargeAssgntLine.SetRange("Document No.", rec_PurchLine."Document No.");
                    rec_NewItemChargeAssgntLine.SetRange("Document Line No.", rec_PurchLine."Line No.");
                    rec_NewItemChargeAssgntLine.DeleteAll();

                    // Calcul le montant à affecter : code repris du dessus
                    if (rec_PurchLine."Inv. Discount Amount" = 0) and
                       (rec_PurchLine."Line Discount Amount" = 0) and
                       (not lPurchaseHeader."Prices Including VAT")
                    then
                        NewItemChargeAssgntLineAmt := rec_PurchLine."Line Amount"
                    else
                        if lPurchaseHeader."Prices Including VAT" then
                            NewItemChargeAssgntLineAmt :=
                              Round((rec_PurchLine."Line Amount" - rec_PurchLine."Inv. Discount Amount") / (1 + rec_PurchLine."VAT %" / 100),
                                Currency."Amount Rounding Precision")
                        else
                            NewItemChargeAssgntLineAmt := rec_PurchLine."Line Amount" - rec_PurchLine."Inv. Discount Amount";

                    rec_ItemChargeAssgntLine.FindFirst();
                    repeat

                        // Copie ligne d'assignement
                        Clear(rec_NewItemChargeAssgntLine);
                        rec_NewItemChargeAssgntLine := rec_ItemChargeAssgntLine;
                        rec_NewItemChargeAssgntLine."Document Line No." := rec_PurchLine."Line No.";
                        rec_NewItemChargeAssgntLine."Item Charge No." := rec_PurchLine."No.";
                        rec_NewItemChargeAssgntLine."Unit Cost" := Round(NewItemChargeAssgntLineAmt / rec_PurchLine.Quantity,
                                                                              Currency."Unit-Amount Rounding Precision");
                        rec_NewItemChargeAssgntLine."Qty. to Assign" := 0;
                        rec_NewItemChargeAssgntLine."Qty. Assigned" := 0;
                        rec_NewItemChargeAssgntLine.Insert();

                    until rec_ItemChargeAssgntLine.Next() = 0;
                    // Suggestion automatique de l'assignement (pour les arrondis)
                    AssignItemChargePurch.SuggestAssgnt(rec_PurchLine, rec_PurchLine.Quantity, NewItemChargeAssgntLineAmt);

                until rec_PurchLine.Next() = 0;
            end;
        end;
        // FIN MCO Le 23-12-2014
    end;

    var

    var
        HideValidationDialog: Boolean;
        ShortCloseLine: Boolean;
        ESKVN001: Label 'Souhaitez-vous copier l''affectation des frais sur les autres lignes ?';
}
