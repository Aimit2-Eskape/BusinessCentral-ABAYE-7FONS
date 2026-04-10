tableextension 50401 "Purchase Header Logic" extends "Purchase Header" //38
{
    fields
    {
        modify("Date de départ estimée (ETD)")
        {
            trigger OnAfterValidate()
            var
                PurchSetup: Record "Purchases & Payables Setup";
                lVendor: Record Vendor;
            begin

                // ESKVN 1.0 => Gestion des dates pour les achats ASIE
                // GetVend("Buy-from Vendor No.");
                lVendor.Get("Buy-from Vendor No.");
                if (Format(lVendor."Délai ETD -> ETA") <> '') and ("Date de départ estimée (ETD)" <> 0D) then
                    Validate("Date d'arrivée estimée (ETA)", CALCDATE(lVendor."Délai ETD -> ETA", "Date de départ estimée (ETD)"))
                else begin
                    PurchSetup.Get();
                    Validate("Date d'arrivée estimée (ETA)", CALCDATE(PurchSetup."Délai ETD -> ETA", "Date de départ estimée (ETD)"));
                end;

                UpdatePurchLinesByFieldNo(FieldNo("Date de départ estimée (ETD)"), CurrFieldNo <> 0);
                // FIN ESKVN 1.0
            end;
        }
        modify("Date d'arrivée estimée (ETA)")
        {
            trigger OnAfterValidate()
            var
                PurchSetup: Record "Purchases & Payables Setup";
            begin

                // ESKVN 1.0 => Gestion des dates pour les achats ASIE
                PurchSetup.Get();
                if "Date d'arrivée estimée (ETA)" <> 0D then
                    Validate("Requested Receipt Date", CALCDATE(PurchSetup."Délai ETA -> Réception", "Date d'arrivée estimée (ETA)"));

                UpdatePurchLinesByFieldNo(FieldNo("Date d'arrivée estimée (ETA)"), CurrFieldNo <> 0);
                // FIN ESKVN 1.0
            end;
        }
        modify("Date de départ Réelle")
        {
            trigger OnAfterValidate()
            var
                PurchSetup: Record "Purchases & Payables Setup";
            begin
                // ESKVN 1.0 => Gestion des dates pour les achats ASIE
                UpdatePurchLinesByFieldNo(FieldNo("Date de départ Réelle"), CurrFieldNo <> 0);
            end;
        }
        modify("Date d'arrivée Réelle")
        {
            trigger OnAfterValidate()
            var
                PurchSetup: Record "Purchases & Payables Setup";
            begin
                // ESKVN 1.0 => Gestion des dates pour les achats ASIE
                UpdatePurchLinesByFieldNo(FieldNo("Date d'arrivée Réelle"), CurrFieldNo <> 0);
            end;
        }
    }
    procedure "ValidateBuy-fromVendorNo."()
    var
        lVendor: Record Vendor;
    begin
        lVendor.Get(Rec."Buy-from Vendor No.");
        //FBR Le 19-10-2013 =>Modification du libéllé comptable
        if "Document Type" = "Document Type"::"Credit Memo" then
            "Posting Description" := 'A.' + ' ' + "Buy-from Vendor Name"
        else
            "Posting Description" := 'F.' + ' ' + "Buy-from Vendor Name";
        //FIN FBR Le 19-10-2013

        // //FBR Le 19-10-2013 => Gestion des commentaires
        // CommentManagement.DeleteCommentPurch(Rec);
        // CommentManagement.InsertCommentPurch(Rec);
        // if (not HideValidationDialog) then
        //     CommentManagement.ShowCommentPurch(Rec);
        // //FIN FBR Le 11-09-2013

        //FBR Le 19-10-2013 => Gestion des fournisseurs senssibles
        "Vendor Marked" := lVendor."Vendor Marked";
        //FIN FBR Le 19-10-2013

        // ESKVN1.0 => Suivi des informations fournisseurs
        "Agreed Place" := lVendor."Agreed Place";
        // ESKVN1.0 => Suivi des informations fournisseurs
    end;
}

