pageextension 50066 "Apply Bank Acc. Ledger Entries" extends "Apply Bank Acc. Ledger Entries" //381
{
    layout
    {
        addfirst(Control1)
        {
            field(Select; Rec.Select)
            {
                ApplicationArea = all;
            }
        }
        addafter(Balance)
        {
            field("Total selection"; SoldeSelect)
            {
                ApplicationArea = all;
                Caption = 'Total sélection';
            }
        }
    }
    Trigger OnOpenPage()
    BEGIN
        CalcSelect();
    END;

    trigger OnAfterGetCurrRecord()

    begin
        CalcSelect();
    end;

    var
        SoldeSelect: Decimal;

    procedure CalcSelect()
    var
        RecLine: Record "Bank Account Ledger Entry";
    begin
        RecLine.COPY(Rec);
        RecLine.SETRANGE(Select, TRUE);
        RecLine.CALCSUMS(Amount);
        SoldeSelect := RecLine.Amount;
    end;
}

