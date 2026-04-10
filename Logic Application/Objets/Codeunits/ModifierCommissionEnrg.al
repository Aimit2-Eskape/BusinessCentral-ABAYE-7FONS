codeunit 50004 "Modifier Commission Enrg"
{
    Permissions = TableData "Sales Invoice Line" = rm,
                  TableData "Sales Cr.Memo Line" = rm;

    trigger OnRun()
    begin
    end;

    var
        ESK001: Label 'Voulez vous modifier la commission de %1 à %2 ?';
        ESK002: Label 'Modification terminée !';

    procedure ModifComFac(var _PLigFac: Record "Sales Invoice Line")
    var
        LValueEntry: Record "Value Entry";
        LNvCom: Decimal;
    begin

        LNvCom := NewCom(_PLigFac."Sales Commission");
        IF NOT CONFIRM(ESK001, TRUE, _PLigFac."Sales Commission", LNvCom) THEN EXIT;

        _PLigFac.VALIDATE("Sales Commission", LNvCom);
        _PLigFac.MODIFY();

        CLEAR(LValueEntry);
        LValueEntry.SETRANGE("Item Ledger Entry Type", LValueEntry."Item Ledger Entry Type"::Sale);
        LValueEntry.SETRANGE("Document No.", _PLigFac."Document No.");
        LValueEntry.SETRANGE("Document Type", LValueEntry."Document Type"::"Sales Invoice");
        LValueEntry.SETRANGE("Document Line No.", _PLigFac."Line No.");
        LValueEntry.MODIFYALL("Sales Commission", LNvCom);

        MESSAGE(ESK002);
    end;

    procedure ModifComAvo(var _PLigAvo: Record "Sales Cr.Memo Line")
    var
        LValueEntry: Record "Value Entry";
        LNvCom: Decimal;
    begin

        LNvCom := NewCom(_PLigAvo."Sales Commission");
        IF NOT CONFIRM(ESK001, TRUE, _PLigAvo."Sales Commission", LNvCom) THEN EXIT;

        _PLigAvo.VALIDATE("Sales Commission", LNvCom);
        _PLigAvo.MODIFY();

        CLEAR(LValueEntry);
        LValueEntry.SETRANGE("Item Ledger Entry Type", LValueEntry."Item Ledger Entry Type"::Sale);
        LValueEntry.SETRANGE("Document No.", _PLigAvo."Document No.");
        LValueEntry.SETRANGE("Document Type", LValueEntry."Document Type"::"Sales Credit Memo");
        LValueEntry.SETRANGE("Document Line No.", _PLigAvo."Line No.");
        LValueEntry.MODIFYALL("Sales Commission", LNvCom);

        MESSAGE(ESK002);
    end;

    procedure NewCom(OldCom: Decimal): Decimal
    var
        Window: page Commission;
    begin
        if Window.RunModal() = action::OK then
            exit(Window.GetNouvelleCommission());
    end;
}

