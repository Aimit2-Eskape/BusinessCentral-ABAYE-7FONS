codeunit 50077 "Imprimer B.L. Dernier Lot VPC"
{

    trigger OnRun()
    var
        LLotLad: Record "Lot VPC";
        LBL: Record "Sales Shipment Header";
    begin
        CLEAR(LLotLad);
        LLotLad.SETRANGE("Type Lot", LLotLad."Type Lot"::Validation);
        LLotLad.FINDLAST();

        LBL.SETRANGE("Lot Validation VPC", LLotLad."No Lot");
        REPORT.RUNMODAL(208, TRUE, FALSE, LBL);
    end;
}

