codeunit 50078 "Envoyer Picking Dern. Lot VPC"
{

    trigger OnRun()
    var
        LLotLad: Record "Lot VPC";
        LFac: Record "Sales Invoice Header";
        LReport: Report "Sales - Invoice VPC";
    begin
        CLEAR(LLotLad);
        LLotLad.SETRANGE("Type Lot", LLotLad."Type Lot"::Validation);
        LLotLad.FINDLAST();

        LFac.SETRANGE("Lot Validation VPC", LLotLad."No Lot");
        REPORT.RUNMODAL(50000, TRUE, FALSE, LFac);
    end;
}

