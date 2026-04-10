tableextension 50400 "Lot VPC" extends "Lot VPC" //50003
{

    var
        PostAndPrintQst: Label 'Do you want to post and print the invoice?';

    procedure PostAndPrint()
    var
        LSalesHeader: Record "Sales Header";
        LSalesInvHeader: Record "Sales Invoice Header";
        MiniLinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
        LLotLAD: Record "Lot VPC";
    begin

        LLotLAD.GET("No Lot");
        LSalesHeader.SETRANGE("Lot Intégration LAD", LLotLAD."No Lot");
        LSalesHeader.FINDFIRST();

        IF NOT CONFIRM(PostAndPrintQst, FALSE) THEN
            EXIT;

        REPEAT

            MiniLinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(LSalesHeader);
            LSalesHeader.SendToPosting(80);
        /*
        IF LSalesInvHeader.GET(LSalesHeader."Last Posting No.") THEN BEGIN
          LSalesInvHeader.SETRECFILTER;
          COMMIT();
          LSalesInvHeader.PrintRecords(FALSE);
        END;
        */
        UNTIL LSalesHeader.NEXT() = 0;

    end;

    procedure ExportVersPicking()
    var
        LReport: Report "Export Vers Armoire picking";
        LShipHeader: Record "Sales Shipment Header";
    begin
        LShipHeader.SETRANGE("Lot Intégration LAD", "No Lot");
        LReport.SETTABLEVIEW(LShipHeader);
        LReport.RUNMODAL;
    end;
}

