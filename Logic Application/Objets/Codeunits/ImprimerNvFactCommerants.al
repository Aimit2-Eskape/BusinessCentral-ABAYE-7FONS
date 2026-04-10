codeunit 50079 "ImprimerNv Fact. Commerçants"
{

    trigger OnRun()
    var
        LLotLad: Record "Lot VPC";
        LFac: Record "Sales Invoice Header";
    begin
        LFac.SETRANGE("No. Printed", 0);
        REPORT.RUNMODAL(206, TRUE, FALSE, LFac);
    end;
}

