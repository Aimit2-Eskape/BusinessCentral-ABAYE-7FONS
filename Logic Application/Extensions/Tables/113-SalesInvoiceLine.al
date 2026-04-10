tableextension 50552 "Sales Invoice Line Logic" extends "Sales Invoice Line" //113
{
    procedure GetItemTrackingLines(var trackingLine: Record "Item Ledger Entry" temporary)
    var
        CodeunitFunctions: Codeunit "Codeunit Functions";
    begin
        CodeunitFunctions.CallPostedItemTrackingPrinter(RowID1, trackingLine);
    end;
}

