page 50031 "Entête import"
{
    Description = 'Entête import';
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Entete import";

    layout
    {
        area(content)
        {
            group("Général")
            {
                Editable = false;
                field(num_ecriture; Rec.num_ecriture)
                {
                    Caption = 'N° d''ecriture';
                    ApplicationArea = all;
                }
                field(num_rgl; Rec.num_rgl)
                {
                    Caption = 'N° de reglement';
                    ApplicationArea = all;
                }
                field(soc; Rec.soc)
                {
                    Caption = 'Code société';
                    ApplicationArea = all;
                }
                field(exer; Rec.exer)
                {
                    Caption = 'Exercice';
                    ApplicationArea = all;
                }
                field(broui; Rec.broui)
                {
                    Caption = 'Brouilliard';
                    ApplicationArea = all;
                }
                field(journ; Rec.journ)
                {
                    Caption = 'Journal';
                    ApplicationArea = all;
                }
                field(oper; Rec.oper)
                {
                    Caption = 'Operation';
                    ApplicationArea = all;
                }
                field(decr; Rec.decr)
                {
                    Caption = 'Date de pièce';
                    ApplicationArea = all;
                }
                field(ref; Rec.ref)
                {
                    Caption = 'Réfèrence';
                    ApplicationArea = all;
                }
                field(dech; Rec.dech)
                {
                    Caption = 'Date d''écheance';
                    ApplicationArea = all;
                }
                field(nbre_ecri; Rec.nbre_ecri)
                {
                    Caption = 'Nbre d''écritures';
                    ApplicationArea = all;
                }
                field(c_type_rgl; Rec.c_type_rgl)
                {
                    Caption = 'Type de réglement';
                    ApplicationArea = all;
                }
                field(date_tire; Rec.date_tire)
                {
                    Caption = 'Date tire';
                    ApplicationArea = all;
                }
                field(ref_tire; Rec.ref_tire)
                {
                    ApplicationArea = all;
                }
                field("Montant debit"; Rec."Montant debit")
                {
                    ApplicationArea = all;
                }
                field("Montant credit"; Rec."Montant credit")
                {
                    ApplicationArea = all;
                }
            }
            part("Ligne Import"; "Ligne Import")
            {
                SubPageLink = num_ecriture2 = FIELD(num_ecriture);
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Validation)
            {
                Image = "Action";
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'F9';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Valider;
                end;
            }
        }
    }

    var
        ligne_feuille: Record "Gen. Journal Line";

    procedure ligne_compta()
    var
        No_ligne: Integer;
        parametre_vente: Record "Sales & Receivables Setup";
        parametre_journaux: Record "Source Code Setup";
        tmp_cpt: Code[20];
        rec_entete: Record "Entete import";
        rec_ligne: Record "Ligne import";
        ecriture_client: Record "Cust. Ledger Entry";
        rec_client: Record Customer;
        "groupe banque": Record "Bank Account Posting Group";
    begin
        parametre_vente.GET();

        ligne_feuille.RESET();
        ligne_feuille.INIT();
        ligne_feuille.SETCURRENTKEY("Journal Template Name", "Journal Batch Name");
        ligne_feuille.SETRANGE("Journal Template Name", parametre_vente."Modéle feuille compta");
        ligne_feuille.SETRANGE("Journal Batch Name", parametre_vente."Feuille compta");
        ligne_feuille.DELETEALL(TRUE);


        IF rec_entete.FINDFIRST() THEN
            REPEAT
                rec_ligne.SETRANGE(num_ecriture2, rec_entete.num_ecriture);
                IF rec_ligne.FINDFIRST() THEN
                    REPEAT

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
                        ligne_feuille.VALIDATE("Posting Date", rec_entete.decr);
                        // ligne_feuille."Source Code":=rec_entete.journ;

                        CASE rec_entete.oper OF
                            'FAC':
                                ligne_feuille."Document Type" := ligne_feuille."Document Type"::Invoice;
                            'AVO':
                                ligne_feuille."Document Type" := ligne_feuille."Document Type"::"Credit Memo";
                            'RCD':
                                BEGIN
                                    ligne_feuille."Document Type" := ligne_feuille."Document Type"::Payment;
                                    IF rec_ligne.type_cpt = 'T' THEN BEGIN
                                        ligne_feuille."Applies-to Doc. Type" := ligne_feuille."Applies-to Doc. Type"::Invoice;
                                        ligne_feuille."Applies-to Doc. No." := rec_entete.ref;
                                    END;
                                END;

                            'RDI':
                                BEGIN
                                    ligne_feuille."Document Type" := ligne_feuille."Document Type"::Payment;
                                    IF rec_entete.journ = 'PER' THEN
                                        ligne_feuille."Document Type" := ligne_feuille."Document Type"::" ";
                                END;
                        END;

                        ligne_feuille.VALIDATE("Document No.", rec_entete.ref);


                        IF rec_ligne.type_cpt = 'T' THEN BEGIN
                            ligne_feuille."Account Type" := ligne_feuille."Account Type"::Customer;
                            tmp_cpt := COPYSTR(rec_ligne.cpt, 4, 8);
                            //verification si le client exist;
                            IF NOT rec_client.GET(tmp_cpt) THEN BEGIN
                                rec_client."No." := tmp_cpt;
                                rec_client.Name := rec_ligne.lib_cpt;
                                rec_client.VALIDATE("Customer Posting Group", 'CLIENT');
                                rec_client.INSERT;
                            END;
                        END
                        ELSE BEGIN
                            ligne_feuille."Account Type" := ligne_feuille."Account Type"::"G/L Account";
                            tmp_cpt := rec_ligne.cpt;
                            IF (COPYSTR(rec_ligne.cpt, 1, 1) = '5') THEN BEGIN
                                "groupe banque".SETRANGE("G/L Account No.", tmp_cpt);
                                IF "groupe banque".FIND('-') THEN BEGIN
                                    tmp_cpt := "groupe banque".Code;
                                    ligne_feuille.VALIDATE("Account Type", ligne_feuille."Account Type"::"Bank Account");
                                END;
                            END;
                        END;

                        ligne_feuille.VALIDATE("Account No.", tmp_cpt);

                        ligne_feuille.Description := rec_ligne.lib_ecr;

                        //modifiacation du type document celon le sens

                        IF rec_ligne.type_cpt = 'T' THEN BEGIN
                            IF ligne_feuille."Document Type" <> ligne_feuille."Document Type"::" " THEN BEGIN
                                CASE rec_ligne.sens OF
                                    'D':
                                        IF ligne_feuille."Document Type" <> ligne_feuille."Document Type"::Invoice THEN
                                            ligne_feuille."Document Type" := ligne_feuille."Document Type"::" ";

                                    'C':
                                        IF ligne_feuille."Document Type" = ligne_feuille."Document Type"::Invoice THEN
                                            ligne_feuille."Document Type" := ligne_feuille."Document Type"::" ";

                                END;
                            END;
                        END;


                        CASE rec_ligne.sens OF
                            'D':
                                ligne_feuille.VALIDATE("Debit Amount", rec_ligne.mont);
                            'C':
                                ligne_feuille.VALIDATE("Credit Amount", rec_ligne.mont);
                        END;

                        parametre_journaux.GET();
                        ligne_feuille."Source Code" := rec_entete.journ;


                        IF (rec_entete.oper = 'RDI') AND (rec_ligne.type_cpt = 'T') AND (rec_entete.journ <> 'PER') THEN BEGIN
                            ecriture_client.SETCURRENTKEY("Customer No.", Open);
                            ecriture_client.SETRANGE("Customer No.", ligne_feuille."Account No.");
                            ecriture_client.SETRANGE(Open, TRUE);
                            IF ecriture_client.FINDFIRST() THEN
                                REPEAT
                                    ecriture_client.CALCFIELDS("Remaining Amount");
                                    IF ecriture_client."Remaining Amount" = ABS(ligne_feuille.Amount) THEN BEGIN
                                        ligne_feuille."Applies-to Doc. Type" := ecriture_client."Document Type";
                                        ligne_feuille."Applies-to Doc. No." := ecriture_client."Document No.";
                                    END;

                                UNTIL ecriture_client.NEXT() = 0;
                        END;

                        IF ligne_feuille."Account Type" <> ligne_feuille."Account Type"::Customer THEN BEGIN
                            ligne_feuille."Applies-to Doc. Type" := ligne_feuille."Applies-to Doc. Type"::" ";
                            ligne_feuille."Applies-to Doc. No." := '';
                        END;
                        ligne_feuille.VALIDATE("Pmt. Discount Date", 0D);
                        ligne_feuille.INSERT;
                        IF ((COPYSTR(rec_ligne.cpt, 1, 1) = '5') OR (COPYSTR(rec_ligne.cpt, 1, 1) = '4')) AND (rec_ligne.type_cpt = 'G') THEN
                            ligne_paiement(rec_ligne, rec_entete);

                    UNTIL rec_ligne.NEXT() = 0;
            UNTIL rec_entete.NEXT() = 0;
    end;

    procedure ligne_paiement(rec_ligne: Record "Ligne import"; rec_entete: Record "Entete import")
    var
        entete_paiement: Record "Payment Header";
        "ligne paiement": Record "Payment Line";
        type_Paiement: Record "PARAM IMPORT";
        NoSeriesMgt: Codeunit "No. Series";
        no_ligne: Integer;
        recherche_client: Record "Ligne import";
        "code client": Code[20];
        paiement_scenario: Record "Payment Class";
        tmp: Code[20];
    begin

        //recherche du type de bordereau
        type_Paiement.SETRANGE("Compte gene", rec_ligne.cpt);
        type_Paiement.SETRANGE("code journal", rec_entete.journ);
        type_Paiement.SETRANGE(operation, rec_entete.oper);
        //type_Paiement.SETRANGE("mode de reglement",rec_entete.c_type_rgl);


        IF NOT type_Paiement.FINDFIRST() THEN BEGIN
            type_Paiement.SETRANGE(operation);
            IF NOT type_Paiement.FINDFIRST() THEN BEGIN
                type_Paiement.SETRANGE("code journal");
                IF NOT type_Paiement.FINDFIRST() THEN EXIT;
            END;
        END;
        paiement_scenario.GET(type_Paiement.bordereau);


        //recherche du client
        recherche_client.SETRANGE(num_ecriture2, rec_ligne.num_ecriture2);
        recherche_client.SETRANGE(type_cpt, 'T');
        IF NOT recherche_client.FINDFIRST() THEN
            ERROR('PAS DE CLIENT DANS LA PIECE N° %1', rec_ligne.num_ecriture2);

        "code client" := COPYSTR(recherche_client.cpt, 4, 10);


        //recherche de l'entete;
        type_Paiement.FINDFIRST();
        entete_paiement.RESET();
        entete_paiement.INIT();
        entete_paiement.SETRANGE("Payment Class", paiement_scenario.Code);
        entete_paiement.SETRANGE("Status No.", 0);
        entete_paiement.SETRANGE("Creation via module transfert", TRUE);
        entete_paiement.SETRANGE("Posting Date", rec_entete.decr);
        IF NOT entete_paiement.FINDFIRST() THEN BEGIN
            entete_paiement.RESET();
            entete_paiement.INIT();
            entete_paiement.VALIDATE("Payment Class", paiement_scenario.Code);
            InitHeader(entete_paiement."Posting Date", entete_paiement."Document Date", entete_paiement."Account Type");
            entete_paiement."Creation via module transfert" := TRUE;
            //  NoSeriesMgt.InitSeries(paiement_scenario."Header No. Series", '', 0D, entete_paiement."No.", entete_paiement."No. Series");
            entete_paiement."No. Series" := paiement_scenario."Header No. Series";
            entete_paiement."No." := NoSeriesMgt.GetNextNo(entete_paiement."No. Series");
            entete_paiement.INSERT;
            entete_paiement.VALIDATE("Posting Date", rec_entete.decr);
            entete_paiement.VALIDATE("Document Date", WORKDATE());
            entete_paiement.MODIFY();
        END;

        "ligne paiement".SETRANGE("No.", entete_paiement."No.");
        IF "ligne paiement".FINDLAST() then;
        no_ligne := "ligne paiement"."Line No." + 10000;


        //    NoSeriesMgt.InitSeries(paiement_scenario."Line No. Series", '', 0D, "ligne paiement"."Document No.", tmp);
        tmp := paiement_scenario."Line No. Series";
        "ligne paiement"."Document No." := NoSeriesMgt.GetNextNo(tmp);

        "ligne paiement"."No." := entete_paiement."No.";
        "ligne paiement"."Line No." := no_ligne;
        "ligne paiement"."Account Type" := "ligne paiement"."Account Type"::Customer;
        "ligne paiement".VALIDATE("Account No.", "code client");
        "ligne paiement"."Due Date" := rec_entete.dech;

        CASE rec_ligne.sens OF
            'C':
                "ligne paiement".VALIDATE("Debit Amount", rec_ligne.mont);
            'D':
                "ligne paiement".VALIDATE("Credit Amount", rec_ligne.mont);
        END;

        "ligne paiement"."Drawee Reference" := rec_entete.ref_tire;
        "ligne paiement".Description := rec_ligne.lib_ecr;
        "ligne paiement"."Status No." := 1000;
        "ligne paiement".INSERT(TRUE);
    end;

    procedure Valider()
    var
        entete_bordereau: Record "Payment Header";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        rec_entete: Record "Entete import";
    begin
        IF NOT CONFIRM('Valider le transfert?', FALSE) THEN
            EXIT;

        ligne_compta;


        entete_bordereau.SETRANGE("Creation via module transfert", TRUE);
        entete_bordereau.SETRANGE("Status No.", 0);
        IF entete_bordereau.FINDFIRST() THEN
            entete_bordereau.MODIFYALL("Status No.", 1000, TRUE);

        rec_entete.DELETEALL(TRUE);
        GenJnlPostBatch.RUN(ligne_feuille);
    end;

    procedure InitHeader(var PostingDate: Date; var DocumentDate: Date; var AccountType: enum "Gen. Journal Account Type")
    begin
        PostingDate := WorkDate();
        DocumentDate := WorkDate();
        AccountType := AccountType::"Bank Account";
    end;

}

