tableextension 50598 "Sales Line Logic" extends "Sales Line" //37
{
    fields
    {
        modify("Nb Unité Conditionnement")
        {
            trigger OnAfterValidate()
            var
                LItem: Record Item;
            begin
                if Type <> Type::Item then exit;

                LItem.Get("No.");

                if LItem."Sales multiple" = 0 then
                    Validate(Quantity, "Nb Unité Conditionnement")
                else
                    Validate(Quantity, "Nb Unité Conditionnement" * LItem."Sales multiple");

                Validate("Unit Price");
            end;
        }
        modify("Raccourci Article")
        {
            trigger OnAfterValidate()
            var
                LItemCrossRef: Record "Item Reference";
                LItem: Record Item;
                lSalesHeader: Record "Sales Header";
            begin
                // AD Le 18-06-2015 => 7FONS
                case Type of
                    Type::Item:
                        if LItem.Get("Raccourci Article") then
                            Validate("No.", "Raccourci Article")
                        else begin
                            lSalesHeader := GetSalesHeader();
                            LItemCrossRef.SetRange("Reference Type", LItemCrossRef."Reference Type"::Customer);
                            LItemCrossRef.SetRange("Reference Type No.", lSalesHeader."Sell-to Customer No.");
                            LItemCrossRef.SetRange("Reference No.", "Raccourci Article");
                            if LItemCrossRef.FindFirst() then
                                Validate("Item Reference No.", LItemCrossRef."Reference No.")
                            else begin
                                LItemCrossRef.SetRange("Reference Type", LItemCrossRef."Reference Type"::" ");
                                LItemCrossRef.SetRange("Reference Type No.");
                                LItemCrossRef.SetRange("Reference No.", "Raccourci Article");
                                if LItemCrossRef.FindFirst() then
                                    Validate("Item Reference No.", LItemCrossRef."Reference No.")
                                else
                                    Validate("No.", "Raccourci Article");
                            end;
                            UpdateUnitPrice(FIELDNO("Raccourci Article"));
                        end;
                    Type::Resource:
                        begin
                            Validate("No.", "Raccourci Article");
                            UpdateUnitPrice(FIELDNO("Raccourci Article"));
                            "Raccourci Article" := '';
                        end;
                    else
                        Validate("No.", "Raccourci Article");

                end;
                // "Raccourci Article" := ''; Demande de Frére Alexis
            end;
        }

        modify("Net Unit Price")
        {
            trigger OnAfterValidate()
            var
                Rec_Item: Record Item;
                lSalesHeader: Record "Sales Header";
                lCurrency: Record Currency;
                marge: Decimal;
            begin
                lSalesHeader := Rec.GetSalesHeader();
                lCurrency.Get(lSalesHeader."Currency Code");
                // ESKVN1.0 => Gestion des prix/Remise ESKAPE
                if "Line Discount %" <> 0 then begin
                    "Net Unit Price" := "Unit Price" - ("Unit Price" * "Line Discount %") / 100;
                    "Net Unit Price" := Round("Net Unit Price", lCurrency."Unit-Amount Rounding Precision")
                end
                else
                    "Net Unit Price" := Round("Unit Price", lCurrency."Unit-Amount Rounding Precision");
            end;
        }
    }
    procedure ShortClose(_ShortClose: Boolean)
    begin
        //FBR Le 16-09-2013 => Gestion des reliquats
        ShortCloseLine := _ShortClose;
        //FIN FBR Le 16-09-2013
    end;

    procedure GetShortClose(): Boolean
    begin
        exit(ShortCloseLine);
    end;

    procedure ShortCloseReceive()
    var
        QtyToRcve: Decimal;
        QtyToShip: Integer;
    begin
        // ESKVN1.0 => Gestion des reliquats de réception
        case "Document Type" of
            "Document Type"::"Return Order":
                begin
                    QtyToRcve := "Return Qty. to Receive";
                    ShortClose(true);
                    SuspendStatusCheck(true);
                    // Validate("Initial Quantity", Quantity);
                    Validate(Quantity, "Return Qty. to Receive" + "Return Qty. Received");
                    Validate("Return Qty. to Receive", QtyToRcve);
                    SuspendStatusCheck(false);
                end;
        end;
    end;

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

    procedure ValidateNo()
    var
        Litem: Record Item;
        LItemVar: Record "Item Variant";
        lSalesHeader: Record "Sales Header";
    begin
        lSalesHeader := Rec.GetSalesHeader();
        case Type of
            Type::Item:
                begin
                    Litem.Get("No.");
                    Gencod := Litem.GTIN;
                    "Type Produit" := Litem."Type Produit"; // AD Le 19-06-2015 => 7FONS
                    Clear(LItemVar);
                    LItemVar.SetRange("Item No.", "No.");
                    LItemVar.SetRange(Obsolète, false);
                    if LItemVar.Count() = 1 then begin
                        LItemVar.FindFirst();
                        Validate("Variant Code", LItemVar.Code);
                    end;

                    // ESKVN1.0 => Récupère le montant de commission  du vendeur associé
                    "Sales Commission" := lSalesHeader.GetSalesPersonCommission();
                    // ESKVN1.0

                end;
        end;

        // AD Le 16-09-2015 => 7FON
        if (Type.AsInteger() > Type::" ".AsInteger()) and
           (lSalesHeader."Document Type" = lSalesHeader."Document Type"::Invoice) and
           (lSalesHeader."Nature Commande" = lSalesHeader."Nature Commande"::"V.P.C.") then begin
            Validate(Quantity, 1);
            // ANI Le 07-10-2016 => le montant ligne n'était pas actualisé lors de l'ajout d'un article après avoir mis la quantité à 1 par défaut (unit price calculé que si on est sur le champ qté)
            Validate("Unit Price");
        end;
        // AD Le 16-09-2015

        // AD Le 03-05-2016 => 7FON
        if (Type.AsInteger() > Type::" ".AsInteger()) and
           (lSalesHeader."Document Type" in [lSalesHeader."Document Type"::Order, lSalesHeader."Document Type"::Quote]) and
           (lSalesHeader."Nature Commande" <> lSalesHeader."Nature Commande"::"V.P.C.") then BEGIN
            VALIDATE("Nb Unité Conditionnement", 1);
            //MODIFICATION FBRUN le 18/09/2024 ticket 20240805-70
            UpdateUnitPrice(FIELDNO("No."));
        END;
        // AD Le 16-09-2015
    end;

    procedure ValidateVarianteCode()
    var
        LItemVar: Record "Item Variant";
        Litem: Record Item;
    begin
        if Type <> Type::Item then exit;

        if LItemVar.Get("No.", "Variant Code") then begin
            if LItemVar.Gencod <> '' then
                Gencod := LItemVar.Gencod;
        end
        else begin
            Litem.Get("No.");
            Gencod := Litem.GTIN;
        end;
    end;

    procedure ShowLineDetail()
    begin
        // ESKVN1. => Ouverture du détail sur ligne vente
        if (Type = Type::" ") then
            Page.RunModal(Page::"Sales Line Comment Detail", Rec)
        else
            Error(ESKVN001);
    end;

    procedure GetAssemblyLine(var pRec_AssemblyLine: Record "Assembly Line"; pbln_JustItem: Boolean) LineExist: Boolean
    var
        AssToOrdLink: Record "Assemble-to-Order Link";
    begin
        // ESKVN1.0 => Permet de récupérer l'enregistrement des lignes d'assemblages filtré sur les lignes de vente

        LineExist := false;

        // Table de lien
        AssToOrdLink.Reset();
        AssToOrdLink.SetRange("Document Type", AssToOrdLink."Document Type"::Order);
        AssToOrdLink.SetRange("Document No.", "Document No.");
        AssToOrdLink.SetRange("Document Line No.", "Line No.");

        // Un seul ordre d'assemblage pour une seule ligne de vente
        if AssToOrdLink.FindFirst() then begin
            pRec_AssemblyLine.Reset();
            pRec_AssemblyLine.SetRange("Document Type", AssToOrdLink."Assembly Document Type");
            pRec_AssemblyLine.SetRange("Document No.", AssToOrdLink."Assembly Document No.");
            if pbln_JustItem then
                pRec_AssemblyLine.SetRange(Type, pRec_AssemblyLine.Type::Item);
            LineExist := true;
        end;
    end;

    var
        ShortCloseLine: Boolean;
        ESKVN001: Label 'Fonction accessible pour les lignes de type commentaire.';
        ESK001: Label 'Le coût de cet article ne doit pas être à 0 !';
}
