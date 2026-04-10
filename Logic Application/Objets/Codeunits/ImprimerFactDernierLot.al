codeunit 50076 "Imprimer Fact. Dernier Lot"
{

    trigger OnRun()
    var
        LLotLad: Record "Lot VPC";
        LFac: Record "Sales Invoice Header";
    begin
        CLEAR(LLotLad);
        LLotLad.SETRANGE("Type Lot", LLotLad."Type Lot"::Validation);
        LLotLad.FINDLAST();

        LFac.SETRANGE("Lot Validation VPC", LLotLad."No Lot");
        REPORT.RUNMODAL(50006, TRUE, FALSE, LFac);
    end;
}

