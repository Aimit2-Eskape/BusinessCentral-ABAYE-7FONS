report 50010 "Lettrage auto client"
{
    // // FBO le 10-05-2017 => FE20170405 Lettrage automatique

    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.";
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                DataItemLink = "Customer No." = FIELD("No.");
                DataItemTableView = SORTING("Customer No.", "Posting Date")
                                    ORDER(Descending)
                                    WHERE(Open = CONST(true));

                trigger OnAfterGetRecord()
                begin
                    // Calcul des Flowfields
                    "Cust. Ledger Entry".CALCFIELDS("Remaining Amount");

                    // Sélection automatique de la facture correspondant au paiement
                    let_cust.RESET();
                    let_cust.SETRANGE("Customer No.", "Customer No.");
                    let_cust.SETRANGE(Positive, TRUE);
                    let_cust.SETRANGE(Open, TRUE);
                    IF let_cust.FINDSET() then
                        REPEAT
                            // Le montant non lettré de la facture doit être égal au montant du réglement
                            let_cust.CALCFIELDS("Remaining Amount");
                            IF ABS(let_cust."Remaining Amount") = ABS("Cust. Ledger Entry"."Remaining Amount") THEN BEGIN
                                // Mise à jour de la facture
                                let_cust."Applying Entry" := TRUE;
                                let_cust."Amount to Apply" := let_cust."Remaining Amount";
                                let_cust."Applies-to ID" := USERID;
                                let_cust.MODIFY(FALSE);
                                // Mise à jour du paiement
                                "Cust. Ledger Entry"."Applying Entry" := TRUE;
                                "Cust. Ledger Entry"."Amount to Apply" := let_cust."Remaining Amount";
                                "Cust. Ledger Entry"."Applies-to ID" := USERID;
                                "Cust. Ledger Entry".MODIFY(FALSE);
                                rec_posted.GET("Cust. Ledger Entry"."Entry No.");
                                // Recherche de la date de lettrage
                                ApplyDate := rec_posted."Posting Date";
                                DateApply(ApplyDate);
                                // Validation du lettrage
                                CLEAR("CustEntry-Apply Posted Auto");
                                "CustEntry-Apply Posted Auto".Apply(rec_posted, rec_posted."Document No.", ApplyDate);
                                COMMIT();
                                CurrReport.SKIP();
                            END;
                        UNTIL let_cust.NEXT() = 0;
                end;

                trigger OnPreDataItem()
                begin
                    // Filtre sur les écritures
                    "Cust. Ledger Entry".SETRANGE(Open, TRUE);
                    "Cust. Ledger Entry".SETRANGE(Positive, FALSE);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                // Initialisation
                CustAmount := 0;
                Windows.UPDATE(1, "No.");

                // Filtre sur les écritures
                let_cust.RESET();
                let_cust.SETRANGE("Customer No.", "No.");
                let_cust.SETRANGE(Open, TRUE);
                IF let_cust.FINDSET() then BEGIN
                    REPEAT
                        let_cust.CALCFIELDS("Remaining Amount");
                        CustAmount := CustAmount + let_cust."Remaining Amount";
                    UNTIL let_cust.NEXT() = 0;

                    // Si le solde du client est à 0 on lettre toutes les écritures
                    IF CustAmount = 0 THEN BEGIN
                        let_cust.RESET();
                        let_cust.SETRANGE("Customer No.", "No.");
                        let_cust.SETRANGE(Open, TRUE);
                        IF let_cust.FINDSET() then BEGIN
                            REPEAT
                                let_cust.CALCFIELDS("Remaining Amount");
                                let_cust."Applying Entry" := TRUE;
                                let_cust."Amount to Apply" := let_cust."Remaining Amount";
                                let_cust."Applies-to ID" := USERID;
                                let_cust.MODIFY(FALSE);
                            UNTIL let_cust.NEXT() = 0;
                            rec_posted.GET(let_cust."Entry No.");
                            // Recherche de la date de lettrage
                            ApplyDate := rec_posted."Posting Date";
                            DateApply(ApplyDate);
                            // Validation du lettrage
                            "CustEntry-Apply Posted Auto".Apply(rec_posted, rec_posted."Document No.", ApplyDate);
                            COMMIT();
                        END;
                    END
                    ELSE BEGIN
                        // Si le solde du client est égal à la dernière facture on lettre toutes les autres écritures
                        let_cust.RESET();
                        let_cust.SETCURRENTKEY("Customer No.", "Posting Date", "Currency Code");
                        let_cust.SETRANGE("Customer No.", "No.");
                        let_cust.SETFILTER("Document Type", '%1|%2', let_cust."Document Type"::Invoice, let_cust."Document Type"::"Credit Memo");
                        let_cust.SETRANGE(Open, TRUE);
                        IF let_cust.FINDLAST() then BEGIN
                            let_cust.CALCFIELDS("Remaining Amount");
                            IF let_cust."Remaining Amount" = CustAmount THEN BEGIN
                                let_cust2.RESET();
                                let_cust2.SETRANGE("Customer No.", "No.");
                                let_cust2.SETRANGE(Open, TRUE);
                                let_cust2.SETFILTER("Entry No.", '<>%1', let_cust."Entry No.");
                                IF let_cust2.FINDSET() then BEGIN
                                    REPEAT
                                        let_cust2.CALCFIELDS("Remaining Amount");
                                        let_cust2."Applying Entry" := TRUE;
                                        let_cust2."Amount to Apply" := let_cust2."Remaining Amount";
                                        let_cust2."Applies-to ID" := USERID;
                                        let_cust2.MODIFY(FALSE);
                                    UNTIL let_cust2.NEXT() = 0;
                                    rec_posted.GET(let_cust2."Entry No.");
                                    // Recherche de la date de lettrage
                                    ApplyDate := rec_posted."Posting Date";
                                    DateApply(ApplyDate);
                                    // Validation du lettrage
                                    "CustEntry-Apply Posted Auto".Apply(rec_posted, rec_posted."Document No.", ApplyDate);
                                    COMMIT();
                                END;
                            END;
                        END;
                    END;
                END;
            end;

            trigger OnPostDataItem()
            begin
                // Fermeture de la boite de dialogue
                Windows.CLOSE;
            end;

            trigger OnPreDataItem()
            begin
                // Filtre sur les clients
                Customer.SETFILTER(Blocked, '<>%1', Customer.Blocked::All);
                Customer.SETFILTER("Nature Commande", '<>%1', Customer."Nature Commande"::Détaillant);

                // Ouverture de la boite de dialogue
                Windows.OPEN('Client #1########');
            end;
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

    labels
    {
    }

    var
        "CustEntry-Apply Posted Auto": Codeunit "CustEntry-Apply Posted Auto";
        let_cust: Record "Cust. Ledger Entry";
        rec_posted: Record "Cust. Ledger Entry";
        GenJnlLine: Record "Gen. Journal Line";
        tmp_let: Code[10];
        CustAmount: Decimal;
        AllowPostingFrom: Date;
        AllowPostingTo: Date;
        GLSetup: Record "General Ledger Setup";
        UserSetup: Record "User Setup";
        let_cust2: Record "Cust. Ledger Entry";
        ApplyDate: Date;
        Windows: Dialog;

    procedure DateApply(var ApplyDate: Date)
    begin
        IF (AllowPostingFrom = 0D) AND (AllowPostingTo = 0D) THEN BEGIN
            IF USERID <> '' THEN
                IF UserSetup.GET(USERID) THEN BEGIN
                    AllowPostingFrom := UserSetup."Allow Posting From";
                    AllowPostingTo := UserSetup."Allow Posting To";
                END;
            IF (AllowPostingFrom = 0D) AND (AllowPostingTo = 0D) THEN BEGIN
                GLSetup.GET();
                AllowPostingFrom := GLSetup."Allow Posting From";
                AllowPostingTo := GLSetup."Allow Posting To";
            END;
            IF AllowPostingTo = 0D THEN
                AllowPostingTo := 99991231D;
        END;
        IF (ApplyDate < AllowPostingFrom) OR (ApplyDate > AllowPostingTo) THEN
            ApplyDate := AllowPostingFrom;

    end;
}

