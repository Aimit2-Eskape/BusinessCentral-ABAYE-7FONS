pageextension 50188 "Released Prod. Order Lines" extends "Released Prod. Order Lines"//99000832
{
    procedure ShowRouting_()
    var
        ProdOrderRtngLine: Record "Prod. Order Routing Line";
    begin
        ProdOrderRtngLine.SETRANGE(Status, Rec.Status);
        ProdOrderRtngLine.SETRANGE("Prod. Order No.", Rec."Prod. Order No.");
        ProdOrderRtngLine.SETRANGE("Routing Reference No.", Rec."Routing Reference No.");
        ProdOrderRtngLine.SETRANGE("Routing No.", Rec."Routing No.");

        PAGE.RUN(PAGE::"Prod. Order Routing", ProdOrderRtngLine);
    end;
}

