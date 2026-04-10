codeunit 50047 "MAJ Coût"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        ItemApplnEntry: Record "Item Application Entry";
        AvgCostAdjmtEntryPoint: Record "Avg. Cost Adjmt. Entry Point";
        Item: Record Item;
        UpdateItemAnalysisView: Codeunit "Update Item Analysis View";
        ModeNAS: Boolean;
    begin
        Item.RESET();


        CASE Rec."Parameter String" OF
            'AUTO':
                ModeNAS := TRUE;
        END;


        ItemApplnEntry.LOCKTABLE;
        IF NOT ItemApplnEntry.FIND('+') THEN
            EXIT;
        ItemLedgEntry.LOCKTABLE;
        IF NOT ItemLedgEntry.FIND('+') THEN
            EXIT;
        AvgCostAdjmtEntryPoint.LOCKTABLE;
        IF AvgCostAdjmtEntryPoint.FIND('+') THEN;
        ValueEntry.LOCKTABLE;
        IF NOT ValueEntry.FIND('+') THEN
            EXIT;


        InvtAdjmt.SetProperties(TRUE, PostToGL);

        InvtAdjmt.SetFilterItem(Item);

        InvtAdjmt.MakeMultiLevelAdjmt;


        //UpdateItemAnalysisView.UpdateAll(0,TRUE);
        IF GUIALLOWED AND (NOT ModeNAS) THEN MESSAGE('Terminee');
    end;

    var
        InvtSetup: Record "Inventory Setup";
        InvtAdjmt: Codeunit "Inventory Adjustment";
        PostToGL: Boolean;
}

