Report 50024 "Suggest Customer Solde debiteu"
{
    //  //FBR Le 10-09-2013 => Gestion des dates

    Caption = 'Suggest Customer Payments';
    Permissions = TableData "Cust. Ledger Entry" = rm;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = SORTING("No.")
                                WHERE("Nature Commande" = FILTER(<> Détaillant),
                                      Blocked = FILTER(<> All));
            RequestFilterFields = "No.", "Balance (LCY)";

            trigger OnAfterGetRecord()
            var
                _CustLedgerEntry: Record "Cust. Ledger Entry";
                SalesHeader: Record "Sales Header";
                SalesHeaderArc: Record "Sales Header Archive";
            begin
                Window.UPDATE(1, "No.");


                //si on trouve une ecriture sup a la date on ne fait rien
                _CustLedgerEntry.SETCURRENTKEY("Customer No.", "Applies-to ID", Open, Positive, "Due Date");
                _CustLedgerEntry.SETRANGE("Customer No.", "No.");
                _CustLedgerEntry.SETFILTER("Posting Date", '>=%1', "Date fin");
                IF NOT _CustLedgerEntry.ISEMPTY THEN
                    CurrReport.SKIP();

                SalesHeader.SETCURRENTKEY("Document Type", "Sell-to Customer No.");
                SalesHeader.SETRANGE("Document Type", SalesHeader."Document Type"::Order);
                SalesHeader.SETRANGE("Sell-to Customer No.", "No.");
                SalesHeader.SETFILTER("Posting Date", '>=%1', "Date fin");
                IF NOT SalesHeader.ISEMPTY THEN
                    CurrReport.SKIP();

                SalesHeaderArc.SETCURRENTKEY("Document Type", "Sell-to Customer No.");
                SalesHeaderArc.SETRANGE("Document Type", SalesHeader."Document Type"::Order);
                SalesHeaderArc.SETRANGE("Sell-to Customer No.", "No.");
                SalesHeaderArc.SETFILTER("Posting Date", '>=%1', "Date fin");
                IF NOT SalesHeaderArc.ISEMPTY THEN
                    CurrReport.SKIP();



                // si le solde est crediteur on passe
                Customer.CALCFIELDS("Balance (LCY)");
                IF Customer."Balance (LCY)" <= 0 THEN
                    CurrReport.SKIP();


                GetCustLedgEntries(TRUE, FALSE);
                GetCustLedgEntries(FALSE, FALSE);
                CheckAmounts(FALSE);
            end;

            trigger OnPostDataItem()
            begin
                IF UsePaymentDisc THEN BEGIN
                    RESET();
                    COPYFILTERS(Cust2);
                    Window.OPEN(Text007);
                    IF FIND('-') THEN
                        REPEAT
                            Window.UPDATE(1, "No.");
                            PayableCustLedgEntry.SETRANGE("Vendor No.", "No.");
                            GetCustLedgEntries(TRUE, TRUE);
                            GetCustLedgEntries(FALSE, TRUE);
                            CheckAmounts(TRUE);
                        UNTIL NEXT = 0;
                END;

                GenPayLine.LOCKTABLE;
                GenPayLine.SETRANGE("No.", GenPayLine."No.");
                IF GenPayLine.FIND('+') THEN BEGIN
                    FirstLineNo := GenPayLine."Line No.";
                    LastLineNo := GenPayLine."Line No.";
                    GenPayLine.INIT();
                END;

                Window.OPEN(Text008);

                PayableCustLedgEntry.RESET();
                PayableCustLedgEntry.SETRANGE(Priority, 1, 2147483647);
                MakeGenPayLines;
                PayableCustLedgEntry.RESET();
                PayableCustLedgEntry.SETRANGE(Priority, 0);
                MakeGenPayLines;
                PayableCustLedgEntry.RESET();
                PayableCustLedgEntry.DELETEALL();

                Window.CLOSE;
                ShowMessage(MessageText);
            end;

            trigger OnPreDataItem()
            begin
                SummarizePer := SummarizePer::Customer;
                GenPayLineInserted := FALSE;
                SeveralCurrencies := FALSE;
                MessageText := '';

                Cust2.COPYFILTERS(Customer);

                Window.OPEN(Text006);

                NextEntryNo := 1;

                IF "Date fin" = 0D THEN ERROR('Date max obligatoire');
            end;
        }
    }

    requestpage
    {
        // RefreshOnActivate = false;
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Date fin"; "Date fin")
                    {
                        Caption = 'Date ecriture max';
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Text000: Label 'Please enter the last payment date.';
        Text001: Label 'Please enter the posting date.';
        Text002: Label 'Please enter a Starting Document No.';
        Text003: Label 'The selected last due date is earlier than %1.\\';
        Text004: Label 'Do you still want to run the batch job?';
        Text005: Label 'The batch job was interrupted.';
        Text006: Label 'Processing customers     #1##########';
        Text007: Label 'Processing customers for payment discounts #1##########';
        Text008: Label 'Inserting payment journal lines #1##########';
        Text009: Label '%1 must be G/L Account or Bank Account.';
        Text010: Label '%1 must be filled only when %2 is Bank Account.';
        Text011: Label 'Use Customer Priority must be activated when the value in the Amount Available field is not 0.';
        Text012: Label 'Starting Document No. must contain a number.';
        Text013: Label 'Use Customer Priority must be activated when the value in the Amount Available Amount (LCY) field is not 0.';
        Text014: Label 'Payment to customer %1';
        Text015: Label 'Payment of %1 %2';
        Text016: Label ' is already applied to %1 %2 for customer %3.';
        Text017: Label 'When %1 = %2 and you have not placed a check mark in the Summarize per Customer field,\';
        Text018: Label 'then you must place a check mark in New Doc. No. per Line.';
        Text019: Label 'You have only created suggested customer payment lines for the %1 %2.\';
        Text020: Label 'There are, however, other open customer ledger entries in currencies other than %2.';
        Text021: Label 'There are no other open customer ledger entries in other currencies.';
        Text022: Label 'You have created suggested customer payment lines for all currencies.';
        Cust2: Record Customer;
        GenPayHead: Record "Payment Header";
        GenPayLine: Record "Payment Line";
        CustLedgEntry: Record "Cust. Ledger Entry";
        GLAcc: Record "G/L Account";
        BankAcc: Record "Bank Account";
        PayableCustLedgEntry: Record "Payable Vendor Ledger Entry" temporary;
        TempPaymentPostBuffer: Record "Payment Post. Buffer" temporary;
        OldTempPaymentPostBuffer: Record "Payment Post. Buffer" temporary;
        NoSeriesMgt: Codeunit "No. Series";
        CustEntryEdit: Codeunit "Cust. Entry-Edit";
        Window: Dialog;
        UsePaymentDisc: Boolean;
        PostingDate: Date;
        LastDueDateToPayReq: Date;
        NextDocNo: Code[20];
        SummarizePer: Option " ",Customer,"Due date";
        FirstLineNo: Integer;
        LastLineNo: Integer;
        NextEntryNo: Integer;
        MessageText: Text[250];
        GenPayLineInserted: Boolean;
        SeveralCurrencies: Boolean;
        Text023: Label ' ,Computer Check,Manual Check';
        PaymentClass: Record "Payment Class";
        CurrencyFilter: Code[10];
        "--Eskape--": Integer;
        "Date fin": Date;

    procedure SetGenPayLine(NewGenPayLine: Record "Payment Header")
    begin
        GenPayHead := NewGenPayLine;
        GenPayLine."No." := NewGenPayLine."No.";
        PaymentClass.GET(GenPayHead."Payment Class");
        PostingDate := GenPayHead."Posting Date";
        CurrencyFilter := GenPayHead."Currency Code";
    end;

    procedure GetCustLedgEntries(Positive: Boolean; Future: Boolean)
    begin
        CustLedgEntry.RESET();
        CustLedgEntry.SETCURRENTKEY("Customer No.", Open, Positive, "Due Date");
        CustLedgEntry.SETRANGE("Customer No.", Customer."No.");
        CustLedgEntry.SETRANGE(Open, TRUE);
        CustLedgEntry.SETRANGE(Positive, Positive);
        CustLedgEntry.SETRANGE("Currency Code", CurrencyFilter);
        CustLedgEntry.SETRANGE("Applies-to ID", '');

        IF CustLedgEntry.FIND('-') THEN
            REPEAT
                SaveAmount;
            UNTIL CustLedgEntry.NEXT() = 0;
    end;

    local procedure SaveAmount()
    begin
        GenPayLine."Account Type" := GenPayLine."Account Type"::Customer;
        GenPayLine.VALIDATE("Account No.", CustLedgEntry."Customer No.");
        GenPayLine."Posting Date" := CustLedgEntry."Posting Date";
        GenPayLine."Currency Factor" := CustLedgEntry."Adjusted Currency Factor";
        IF GenPayLine."Currency Factor" = 0 THEN
            GenPayLine."Currency Factor" := 1;
        GenPayLine.VALIDATE("Currency Code", CustLedgEntry."Currency Code");
        CustLedgEntry.CALCFIELDS("Remaining Amount");
        IF ((CustLedgEntry."Document Type" = CustLedgEntry."Document Type"::"Credit Memo") AND
            (CustLedgEntry."Remaining Pmt. Disc. Possible" <> 0) OR
           (CustLedgEntry."Document Type" = CustLedgEntry."Document Type"::Invoice)) AND
            (PostingDate <= CustLedgEntry."Pmt. Discount Date") AND UsePaymentDisc
        THEN
            GenPayLine.Amount := -(CustLedgEntry."Remaining Amount" - CustLedgEntry."Original Pmt. Disc. Possible")
        ELSE
            GenPayLine.Amount := -CustLedgEntry."Remaining Amount";
        GenPayLine.VALIDATE(Amount);

        PayableCustLedgEntry."Vendor No." := CustLedgEntry."Customer No.";
        PayableCustLedgEntry."Entry No." := NextEntryNo;
        PayableCustLedgEntry."Vendor Ledg. Entry No." := CustLedgEntry."Entry No.";
        PayableCustLedgEntry.Amount := GenPayLine.Amount;
        PayableCustLedgEntry."Amount (LCY)" := GenPayLine."Amount (LCY)";
        PayableCustLedgEntry.Positive := (PayableCustLedgEntry.Amount > 0);
        PayableCustLedgEntry.Future := (CustLedgEntry."Due Date" > LastDueDateToPayReq);
        PayableCustLedgEntry."Currency Code" := CustLedgEntry."Currency Code";
        PayableCustLedgEntry."Due Date" := CustLedgEntry."Due Date";
        PayableCustLedgEntry.INSERT;
        NextEntryNo := NextEntryNo + 1;
    end;

    procedure CheckAmounts(Future: Boolean)
    var
        CurrencyBalance: Decimal;
        PrevCurrency: Code[10];
    begin
        PayableCustLedgEntry.SETRANGE("Vendor No.", Customer."No.");
        PayableCustLedgEntry.SETRANGE(Future, Future);
        IF PayableCustLedgEntry.FIND('-') THEN BEGIN
            PrevCurrency := PayableCustLedgEntry."Currency Code";
            REPEAT
                IF PayableCustLedgEntry."Currency Code" <> PrevCurrency THEN BEGIN
                    IF CurrencyBalance < 0 THEN BEGIN
                        PayableCustLedgEntry.SETRANGE("Currency Code", PrevCurrency);
                        PayableCustLedgEntry.DELETEALL();
                        PayableCustLedgEntry.SETRANGE("Currency Code");
                    END;
                    CurrencyBalance := 0;
                    PrevCurrency := PayableCustLedgEntry."Currency Code";
                END;
                CurrencyBalance := CurrencyBalance + PayableCustLedgEntry."Amount (LCY)"
            UNTIL PayableCustLedgEntry.NEXT() = 0;
            IF CurrencyBalance > 0 THEN BEGIN
                PayableCustLedgEntry.SETRANGE("Currency Code", PrevCurrency);
                PayableCustLedgEntry.DELETEALL();
                PayableCustLedgEntry.SETRANGE("Currency Code");
            END;
        END;
        PayableCustLedgEntry.RESET();
    end;

    local procedure MakeGenPayLines()
    var
        GenPayLine3: Record "Gen. Journal Line";
        EntryNo: Integer;
    begin
        TempPaymentPostBuffer.DELETEALL();

        IF PayableCustLedgEntry.FIND('-') THEN
            REPEAT
                PayableCustLedgEntry.SETRANGE("Vendor No.", PayableCustLedgEntry."Vendor No.");
                PayableCustLedgEntry.FIND('-');
                REPEAT
                    CustLedgEntry.GET(PayableCustLedgEntry."Vendor Ledg. Entry No.");
                    TempPaymentPostBuffer."Account No." := CustLedgEntry."Customer No.";
                    TempPaymentPostBuffer."Currency Code" := CustLedgEntry."Currency Code";
                    IF SummarizePer = SummarizePer::"Due date" THEN
                        TempPaymentPostBuffer."Due Date" := CustLedgEntry."Due Date";

                    TempPaymentPostBuffer."Dimension Entry No." := 0;
                    TempPaymentPostBuffer."Global Dimension 1 Code" := '';
                    TempPaymentPostBuffer."Global Dimension 2 Code" := '';

                    IF SummarizePer IN [SummarizePer::Customer, SummarizePer::"Due date"] THEN BEGIN
                        TempPaymentPostBuffer."Auxiliary Entry No." := 0;
                        IF TempPaymentPostBuffer.FIND THEN BEGIN
                            TempPaymentPostBuffer.Amount := TempPaymentPostBuffer.Amount + PayableCustLedgEntry.Amount;
                            TempPaymentPostBuffer."Amount (LCY)" := TempPaymentPostBuffer."Amount (LCY)" + PayableCustLedgEntry."Amount (LCY)";
                            TempPaymentPostBuffer.MODIFY();
                        END ELSE BEGIN
                            LastLineNo := LastLineNo + 10000;
                            TempPaymentPostBuffer."Payment Line No." := LastLineNo;
                            IF PaymentClass."Line No. Series" = '' THEN
                                NextDocNo := GenPayHead."No." + '/' + FORMAT(LastLineNo)
                            ELSE
                                NextDocNo := NoSeriesMgt.GetNextNo(PaymentClass."Line No. Series", PostingDate, FALSE);
                            TempPaymentPostBuffer."Document No." := NextDocNo;
                            NextDocNo := INCSTR(NextDocNo);
                            TempPaymentPostBuffer.Amount := PayableCustLedgEntry.Amount;
                            TempPaymentPostBuffer."Amount (LCY)" := PayableCustLedgEntry."Amount (LCY)";
                            Window.UPDATE(1, CustLedgEntry."Customer No.");
                            TempPaymentPostBuffer.INSERT;
                        END;
                        CustLedgEntry."Applies-to ID" := TempPaymentPostBuffer."Document No.";
                        CustEntryEdit.RUN(CustLedgEntry)
                    END ELSE BEGIN
                        GenPayLine3.RESET();
                        GenPayLine3.SETCURRENTKEY(
                          "Account Type", "Account No.", "Applies-to Doc. Type", "Applies-to Doc. No.");
                        GenPayLine3.SETRANGE("Account Type", GenPayLine3."Account Type"::Customer);
                        GenPayLine3.SETRANGE("Account No.", CustLedgEntry."Customer No.");
                        GenPayLine3.SETRANGE("Applies-to Doc. Type", CustLedgEntry."Document Type");
                        GenPayLine3.SETRANGE("Applies-to Doc. No.", CustLedgEntry."Document No.");
                        IF GenPayLine3.FIND('-') THEN
                            GenPayLine3.FIELDERROR(
                              "Applies-to Doc. No.",
                              STRSUBSTNO(
                                Text016,
                                CustLedgEntry."Document Type", CustLedgEntry."Document No.",
                                CustLedgEntry."Customer No."));

                        TempPaymentPostBuffer."Applies-to Doc. Type" := CustLedgEntry."Document Type";
                        TempPaymentPostBuffer."Applies-to Doc. No." := CustLedgEntry."Document No.";
                        TempPaymentPostBuffer."Currency Factor" := CustLedgEntry."Adjusted Currency Factor";
                        TempPaymentPostBuffer.Amount := PayableCustLedgEntry.Amount;
                        TempPaymentPostBuffer."Amount (LCY)" := PayableCustLedgEntry."Amount (LCY)";
                        TempPaymentPostBuffer."Global Dimension 1 Code" := CustLedgEntry."Global Dimension 1 Code";
                        TempPaymentPostBuffer."Global Dimension 2 Code" := CustLedgEntry."Global Dimension 2 Code";
                        TempPaymentPostBuffer."Auxiliary Entry No." := CustLedgEntry."Entry No.";
                        Window.UPDATE(1, CustLedgEntry."Customer No.");
                        TempPaymentPostBuffer.INSERT;
                    END;
                    CustLedgEntry.CALCFIELDS(CustLedgEntry."Remaining Amount");
                    CustLedgEntry."Amount to Apply" := CustLedgEntry."Remaining Amount";
                    CustEntryEdit.RUN(CustLedgEntry);
                UNTIL PayableCustLedgEntry.NEXT() = 0;
                PayableCustLedgEntry.SETFILTER("Vendor No.", '>%1', PayableCustLedgEntry."Vendor No.");
            UNTIL NOT PayableCustLedgEntry.FIND('-');

        CLEAR(OldTempPaymentPostBuffer);
        TempPaymentPostBuffer.SETCURRENTKEY("Document No.");
        IF TempPaymentPostBuffer.FIND('-') THEN
            REPEAT
                GenPayLine.INIT();
                Window.UPDATE(1, TempPaymentPostBuffer."Account No.");
                IF SummarizePer = SummarizePer::" " THEN BEGIN
                    LastLineNo := LastLineNo + 10000;
                    GenPayLine."Line No." := LastLineNo;
                    IF PaymentClass."Line No. Series" = '' THEN
                        NextDocNo := GenPayHead."No." + '/' + FORMAT(GenPayLine."Line No.")
                    ELSE
                        NextDocNo := NoSeriesMgt.GetNextNo(PaymentClass."Line No. Series", PostingDate, FALSE);
                END ELSE BEGIN
                    GenPayLine."Line No." := TempPaymentPostBuffer."Payment Line No.";
                    NextDocNo := TempPaymentPostBuffer."Document No.";
                END;
                GenPayLine."Document No." := NextDocNo;
                GenPayLine."Applies-to ID" := GenPayLine."Document No.";
                OldTempPaymentPostBuffer := TempPaymentPostBuffer;
                OldTempPaymentPostBuffer."Document No." := GenPayLine."Document No.";
                IF SummarizePer = SummarizePer::" " THEN BEGIN
                    CustLedgEntry.GET(TempPaymentPostBuffer."Auxiliary Entry No.");
                    CustLedgEntry."Applies-to ID" := NextDocNo;
                    CustLedgEntry.MODIFY();
                END;
                GenPayLine."Account Type" := GenPayLine."Account Type"::Customer;
                GenPayLine.VALIDATE("Account No.", TempPaymentPostBuffer."Account No.");
                GenPayLine."Currency Code" := TempPaymentPostBuffer."Currency Code";
                GenPayLine.Amount := TempPaymentPostBuffer.Amount;
                IF GenPayLine.Amount > 0 THEN
                    GenPayLine."Debit Amount" := GenPayLine.Amount
                ELSE
                    GenPayLine."Credit Amount" := -GenPayLine.Amount;
                GenPayLine."Amount (LCY)" := TempPaymentPostBuffer."Amount (LCY)";
                GenPayLine."Currency Factor" := TempPaymentPostBuffer."Currency Factor";
                IF (GenPayLine."Currency Factor" = 0) AND (GenPayLine.Amount <> 0) THEN
                    GenPayLine."Currency Factor" := GenPayLine.Amount / GenPayLine."Amount (LCY)";
                Cust2.GET(GenPayLine."Account No.");
                GenPayLine.VALIDATE(GenPayLine."Bank Account Code", Cust2."Preferred Bank Account Code");
                GenPayLine."Payment Class" := GenPayHead."Payment Class";
                GenPayLine.VALIDATE("Status No.");
                GenPayLine."Posting Date" := PostingDate;
                IF SummarizePer = SummarizePer::" " THEN BEGIN
                    GenPayLine."Applies-to Doc. Type" := CustLedgEntry."Document Type";
                    GenPayLine."Applies-to Doc. No." := CustLedgEntry."Document No.";
                END;
                CASE SummarizePer OF
                    SummarizePer::" ":
                        GenPayLine."Due Date" := CustLedgEntry."Due Date";
                    SummarizePer::Customer:
                        BEGIN
                            PayableCustLedgEntry.SETCURRENTKEY("Vendor No.", "Due Date");
                            PayableCustLedgEntry.SETRANGE("Vendor No.", TempPaymentPostBuffer."Account No.");
                            PayableCustLedgEntry.FIND('+');
                            GenPayLine."Due Date" := PayableCustLedgEntry."Due Date";
                            PayableCustLedgEntry.DELETEALL();
                        END;
                    SummarizePer::"Due date":
                        GenPayLine."Due Date" := TempPaymentPostBuffer."Due Date";
                END;
                IF GenPayLine.Amount <> 0 THEN
                    GenPayLine.INSERT;
                GenPayLineInserted := TRUE;
            UNTIL TempPaymentPostBuffer.NEXT() = 0;
    end;

    local procedure ShowMessage(var Text: Text[250])
    begin
        IF (Text <> '') AND GenPayLineInserted THEN
            MESSAGE(Text);
    end;
}

