xmlport 50003 "Interface Comptabilité"
{
    FieldSeparator = ';';
    Format = VariableText;
    RecordSeparator = '<LF>';
    UseRequestPage = false;

    schema
    {
        textelement(root)
        {
            tableelement(Integer; Integer)
            {
                AutoSave = false;
                XmlName = 'Integer';
                textelement(num_ecriture)
                {
                }
                textelement(num_rgl)
                {
                }
                textelement(soc)
                {
                }
                textelement(exer)
                {
                }
                textelement(broui)
                {
                }
                textelement(journ)
                {
                }
                textelement(oper)
                {
                }
                textelement(decr)
                {
                }
                textelement(ref)
                {
                }
                textelement(dech)
                {
                }
                textelement(c_user)
                {
                }
                textelement(nbre_ecri)
                {
                }
                textelement(c_type_rgl)
                {
                }
                textelement(date_tire)
                {
                }
                textelement(ref_tire)
                {
                }
                textelement(num_ecriture2)
                {
                }
                textelement(n_ordre)
                {
                }
                textelement(cpt)
                {
                }
                textelement(type_cpt)
                {
                }
                textelement(lib_cpt)
                {
                }
                textelement(lib_ecr)
                {
                }
                textelement(sens)
                {
                }
                textelement(mont)
                {
                }
                textelement(euro)
                {
                }
                textelement(mt_euro)
                {
                }

                trigger OnAfterInsertRecord()
                var
                    entete: Record "Entete import";
                    ligne: Record "Ligne import";
                begin
                    /*
                    CASE oper OF
                     'FAC':ligne_compta;
                     'AVO':ligne_compta;
                     'RCD':ligne_paiement;
                     'RCI':ligne_paiement;
                     END;
                     */
                    EVALUATE(entete.num_ecriture, num_ecriture);
                    entete.num_rgl := FORMAT(num_rgl);
                    entete.soc := soc;
                    entete.exer := exer;
                    entete.broui := broui;
                    entete.journ := journ;
                    entete.oper := oper;
                    IF decr <> '' THEN
                        EVALUATE(entete.decr, decr);
                    entete.ref := ref;
                    IF dech <> '' THEN
                        EVALUATE(entete.dech, dech);
                    entete.c_user := c_user;
                    IF nbre_ecri <> '' THEN
                        EVALUATE(entete.nbre_ecri, nbre_ecri);
                    entete.c_type_rgl := c_type_rgl;
                    IF date_tire <> '' THEN
                        EVALUATE(entete.date_tire, date_tire);
                    //entete.ref_tire:=ref_tire;
                    IF entete.INSERT THEN;

                    IF num_ecriture2 <> '' THEN
                        EVALUATE(ligne.num_ecriture2, num_ecriture2);
                    IF n_ordre <> '' THEN
                        EVALUATE(ligne.n_ordre, n_ordre);
                    ligne.cpt := cpt;
                    ligne.type_cpt := type_cpt;
                    ligne.lib_cpt := lib_cpt;
                    ligne.lib_ecr := lib_ecr;
                    ligne.sens := sens;
                    mont := Utilitaire.FormatDec(mont);
                    EVALUATE(ligne.mont, mont);
                    euro := Utilitaire.FormatDec(euro);
                    EVALUATE(ligne.euro, euro);
                    mt_euro := Utilitaire.FormatDec(mt_euro);
                    EVALUATE(ligne.mt_euro, mt_euro);
                    ligne.INSERT;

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

    var
        Utilitaire: Codeunit "VN Mgmt";

    procedure ligne_compta()
    var
        No_ligne: Integer;
        ligne_feuille: Record "Gen. Journal Line";
        parametre_vente: Record "Sales & Receivables Setup";
        parametre_journaux: Record "Source Code Setup";
        tmp_cpt: Code[20];
        tmp_dec: Decimal;
    begin
        parametre_vente.GET();
        ligne_feuille.RESET();
        ligne_feuille.INIT();
        ligne_feuille.SETCURRENTKEY("Journal Template Name", "Journal Batch Name");
        ligne_feuille.SETRANGE("Journal Template Name", parametre_vente."Modéle feuille compta");
        ligne_feuille.SETRANGE("Journal Batch Name", parametre_vente."Feuille compta");
        IF ligne_feuille.FINDLAST() then;
        No_ligne := ligne_feuille."Line No." + 10000;

        ligne_feuille."Journal Template Name" := parametre_vente."Modéle feuille compta";
        ligne_feuille."Journal Batch Name" := parametre_vente."Feuille compta";
        ligne_feuille."Line No." := No_ligne;

        CASE oper OF
            'FAC':
                ligne_feuille."Document Type" := ligne_feuille."Document Type"::Invoice;
            'AVO':
                ligne_feuille."Document Type" := ligne_feuille."Document Type"::"Credit Memo";
        END;

        ligne_feuille.VALIDATE("Document No.", ref);

        IF type_cpt = 'T' THEN BEGIN
            ligne_feuille."Account Type" := ligne_feuille."Account Type"::Customer;
            tmp_cpt := COPYSTR(cpt, 4, 8);
        END
        ELSE BEGIN
            ligne_feuille."Account Type" := ligne_feuille."Account Type"::"G/L Account";
            tmp_cpt := cpt;
        END;

        ligne_feuille.VALIDATE("Account No.", tmp_cpt);

        ligne_feuille.Description := lib_ecr;

        mont := Utilitaire.FormatDec(mont);
        EVALUATE(tmp_dec, mont);
        CASE sens OF
            'D':
                ligne_feuille.VALIDATE("Debit Amount", tmp_dec);
            'C':
                ligne_feuille.VALIDATE("Credit Amount", tmp_dec);
        END;

        parametre_journaux.GET();
        ligne_feuille."Source Code" := parametre_journaux.Sales;
        ligne_feuille.INSERT;
    end;

    procedure ligne_paiement()
    var
        entete_paiement: Record 10865;
        "ligne paiement": Record "Payment Line";
        type_Paiement: Record "Payment Class";
        NoSeriesMgt: Codeunit "No. Series";
        no_ligne: Integer;
        Tmp_date: Date;
        tmp_dec: Decimal;
    begin
        IF type_cpt <> 'T' THEN
            EXIT;

        type_Paiement.SETRANGE("Type paiement", c_type_rgl);
        //recherche de l'entete;
        type_Paiement.FINDFIRST();
        entete_paiement.SETRANGE("Payment Class", type_Paiement.Code);
        entete_paiement.SETRANGE("Status No.", 0);

        EVALUATE(Tmp_date, decr);
        entete_paiement.SETRANGE("Posting Date", Tmp_date);
        IF NOT entete_paiement.FINDFIRST() THEN BEGIN
            entete_paiement.RESET();
            entete_paiement.INIT();
            entete_paiement.VALIDATE("Payment Class", type_Paiement.Code);
            entete_paiement."Posting Date" := WorkDate();
            entete_paiement."Document Date" := WorkDate();
            entete_paiement.Validate("Account Type", entete_paiement."Account Type"::"Bank Account");
            // NoSeriesMgt.InitSeries(type_Paiement."Header No. Series", '', 0D, entete_paiement."No.", entete_paiement."No. Series");
            entete_paiement."No." := NoSeriesMgt.GetNextNo(type_Paiement."Header No. Series", WorkDate(), true);
            entete_paiement."No. Series" := type_Paiement."Header No. Series";
            entete_paiement.INSERT;
            EVALUATE(Tmp_date, decr);
            entete_paiement.VALIDATE("Posting Date", Tmp_date);
            entete_paiement.VALIDATE("Document Date", Tmp_date);
            entete_paiement.MODIFY();
        END;

        "ligne paiement".SETRANGE("No.", entete_paiement."No.");
        IF "ligne paiement".FINDLAST() then;
        no_ligne := "ligne paiement"."Line No." + 10000;

        "ligne paiement"."No." := entete_paiement."No.";
        "ligne paiement"."Line No." := no_ligne;
        "ligne paiement"."Account Type" := "ligne paiement"."Account Type"::Customer;
        "ligne paiement".VALIDATE("Account No.", COPYSTR(cpt, 4, 8));

        mont := Utilitaire.FormatDec(mont);
        EVALUATE(tmp_dec, mont);
        CASE sens OF
            'D':
                "ligne paiement".VALIDATE("Debit Amount", tmp_dec);
            'C':
                "ligne paiement".VALIDATE("Credit Amount", tmp_dec);
        END;

        "ligne paiement"."Drawee Reference" := ref_tire;
        "ligne paiement".Description := lib_ecr;
        "ligne paiement".INSERT(TRUE);
    end;

    procedure initialisation()
    begin
    end;
}

