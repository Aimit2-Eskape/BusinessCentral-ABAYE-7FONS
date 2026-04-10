pageextension 50057 "Bank Acc. Reconciliation" extends "Bank Acc. Reconciliation" //379
{

    actions
    {
        modify(MatchManually)
        {
            Visible = false;
        }
        addafter(MatchManually)
        {
            action(MatchManuallyEsk)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Match Manually';
                Image = CheckRulesSyntax;
                ToolTip = 'Manually match selected lines in both panes to link each bank statement line to one or more related bank account ledger entries.';
                AccessByPermission = TableData 271 = m;
                trigger OnAction()
                var
                    TempBankAccReconciliationLine: Record "Bank Acc. Reconciliation Line" temporary;
                    TempBankAccountLedgerEntry: Record "Bank Account Ledger Entry" temporary;
                    MatchBankRecLines: Codeunit "Match Bank Rec. Lines";
                begin
                    CLEAR(TempBankAccReconciliationLine);
                    CLEAR(TempBankAccountLedgerEntry);
                    CurrPage.StmtLine.PAGE.GetSelectedRecords(TempBankAccReconciliationLine);
                    CurrPage.ApplyBankLedgerEntries.PAGE.GetSelectedRecords(TempBankAccountLedgerEntry);
                    TempBankAccReconciliationLine.FINDFIRST();
                    TempBankAccountLedgerEntry.FINDFIRST();
                    if ConfirmSelectedEntriesWithExternalMatchForModification(TempBankAccountLedgerEntry) then
                        MatchBankRecLines.MatchManually(TempBankAccReconciliationLine, TempBankAccountLedgerEntry);
                end;
            }
        }

    }

    local procedure ConfirmSelectedEntriesWithExternalMatchForModification(var TempBankAccountLedgerEntry: Record "Bank Account Ledger Entry" temporary): Boolean
    var
        ReturnValue: Boolean;
        ModifyBankAccLedgerEntriesForModificationQst: Label 'One or more of the selected entries have been matched on another bank account reconciliation.\\Do you want to continue?';
        BankReconciliationFeatureNameTelemetryTxt: Label 'Bank reconciliation', Locked = true;

    begin
        TempBankAccountLedgerEntry.SetFilter("Statement No.", '<> %1 & <> ''''', Rec."Statement No.");
        if TempBankAccountLedgerEntry.IsEmpty() then
            ReturnValue := true
        else begin
            ReturnValue := Confirm(ModifyBankAccLedgerEntriesForModificationQst, false);
            if ReturnValue then
                Session.LogMessage('0000JLM', '', Verbosity::Warning, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, 'Category', BankReconciliationFeatureNameTelemetryTxt);
        end;

        TempBankAccountLedgerEntry.SetRange("Statement No.");
        TempBankAccountLedgerEntry.FindSet();
        exit(ReturnValue);
    end;

}

