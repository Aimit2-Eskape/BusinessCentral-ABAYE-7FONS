tableextension 50566 "Bank Reconciliat. Line Logic" extends "Bank Acc. Reconciliation Line" //274
{
    fields
    {
        modify(Select)
        {
            trigger OnAfterValidate()
            begin
                UpdateSelection();
            end;
        }
    }
    procedure UpdateSelection()
    var
        RecLine: Record "Bank Acc. Reconciliation Line";
    begin
        if Select then begin
            RecLine.SetRange("Bank Account No.", "Bank Account No.");
            RecLine.SetRange("Statement No.", "Statement No.");
            RecLine.SetFilter("Statement Line No.", '<>%1', "Statement Line No.");
            RecLine.SetRange(Select, true);
            if not RecLine.IsEmpty() then
                RecLine.ModifyAll(Select, false);
        end;
    end;
}

