tableextension 50511 "Sales Invoice Header Logic" extends "Sales Invoice Header" //112
{
    procedure OuvrirFichierLAD()
    var
        LGestionLAD: Codeunit "Gestion LAD";
    begin
        TestField("Nom Fichier LAD");
        LGestionLAD.OuvrirImageLAD("Nom Fichier LAD");
    end;

    procedure SendMailPDF()
    var
        RECREF: RecordRef;
        RECID: RecordId;
        CUsend: Codeunit "Send Doc Mail";
        Invoi: Record "Sales Invoice Header";
        lCustDonneurOrdre: Record Customer;
        lCustComptable: Record Customer;
        lMailDest: Text[250];
    begin
        //GB Le 03-08-2017 => FE20170512
        Clear(lCustDonneurOrdre);
        Clear(lCustComptable);
        // MCO Le 08-02-2018 => On doit prendre le client comptable
        //IF lCustDonneurOrdre.GET("Sell-to Customer No.") AND lCustComptable.GET("Bill-to Customer No.") THEN
        if lCustDonneurOrdre.Get("Sell-to Customer No.") and lCustComptable.Get("Bill-to Customer No.") then
        // FIN MCO Le 08-02-2018
         begin
            lMailDest := '';
            if lCustDonneurOrdre."Email Facturation" <> '' then lMailDest := lCustDonneurOrdre."Email Facturation";
            if (lCustComptable."Email Facturation" <> '') and (lCustComptable."Email Facturation" <> lCustDonneurOrdre."Email Facturation") then begin
                if lMailDest <> '' then
                    lMailDest += ';' + lCustComptable."Email Facturation"
                else
                    lMailDest += lCustComptable."Email Facturation"
            end;
            if lMailDest <> '' then
                CUsend.SendMailInvoice("No.", '', lMailDest, '', ESK001 + ' ' + "No.")
            else
                Message(ESK002);
        end;
        //FIN GB
    end;

    var
        ESK001: Label 'Votre facture';
        ESK002: Label 'Aucune adresse email disponile pour l''envoi du mail';

}

