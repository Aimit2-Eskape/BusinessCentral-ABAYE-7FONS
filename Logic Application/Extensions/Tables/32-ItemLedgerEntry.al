tableextension 50591 "Item Ledger Entry Logic" extends "Item Ledger Entry" //32
{
    procedure CalcCoutUnitaire(): Decimal
    begin
        CalcFields("Cost Amount (Actual)");
        if Quantity <> 0 then exit("Cost Amount (Actual)" / Quantity);
    end;
}

