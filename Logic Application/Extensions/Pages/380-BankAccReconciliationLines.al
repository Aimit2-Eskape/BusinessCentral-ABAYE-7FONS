pageextension 50061 "Bank Acc. Reconciliation Lines" extends "Bank Acc. Reconciliation Lines" //380
{
    layout
    {
        addfirst(Control1)
        {
            field(Select; Rec.Select)
            {
                ApplicationArea = All;
            }
            field(Pointage; Rec.Pointage)
            {
                ApplicationArea = All;
            }
        }
        addafter(TotalDiff)
        {
            field("Total Pointage"; TotalPointage)
            {
                Editable = false;
                ApplicationArea = All;
                Caption = 'Total pointage';
            }
        }
    }
    actions
    {
        addafter(ShowStatementLineDetails)
        {
            action("Supprimer Ligne Non pointée")
            {
                ApplicationArea = All;
                trigger OnAction()
                VAR
                    TempBankAccReconLine2: Record "Bank Acc. Reconciliation Line";
                BEGIN
                    TempBankAccReconLine2.COPY(Rec);
                    TempBankAccReconLine2.SETRANGE(Pointage, FALSE);
                    IF TempBankAccReconLine2.FINDFIRST() THEN
                        REPEAT
                            TempBankAccReconLine2.DELETE(TRUE);
                        UNTIL TempBankAccReconLine2.NEXT() = 0;

                    CurrPage.UPDATE(FALSE);
                end;
            }
        }
    }

    var
        TotalPointage: Decimal;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if BelowxRec then
            CalcBalance(xRec."Statement Line No.")
        else
            CalcBalance(xRec."Statement Line No." - 1);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Statement Line No." <> 0 then
            CalcBalance(Rec."Statement Line No.");
    end;

    local procedure CalcBalance(BankAccReconLineNo: Integer)
    var
        TempBankAccReconLine2: Record "Bank Acc. Reconciliation Line";
        BankAccRecon: Record "Bank Acc. Reconciliation";
    begin
        IF BankAccRecon.GET(Rec."Bank Account No.", Rec."Statement No.") THEN;
        TempBankAccReconLine2.COPY(Rec);
        TempBankAccReconLine2.SETRANGE(Pointage, TRUE);
        TempBankAccReconLine2.CALCSUMS("Statement Amount");
        TotalPointage := BankAccRecon."Balance Last Statement" + TempBankAccReconLine2."Statement Amount";
    end;
}

