pageextension 50133 "Posted Whse. Receipt" extends "Posted Whse. Receipt" //7330
{
    actions
    {
        addafter("&Print")
        {
            action("Imprimer Fiche palette")
            {
                Caption = 'Imprimer Fiche palette';
                Image = Print;
                ApplicationArea = All;
                trigger OnAction()
                VAR
                    LrecPurchReceiptLine: Record 121;
                    WhsePostReceiptLine: Record 7319;
                    tmpDocNo: Code[20];
                BEGIN
                    WhsePostReceiptLine.SETRANGE("No.", Rec."No.");
                    WhsePostReceiptLine.FINDSET();
                    REPEAT
                        LrecPurchReceiptLine.SETRANGE(LrecPurchReceiptLine."Document No.", WhsePostReceiptLine."Posted Source No.");
                        LrecPurchReceiptLine.SETFILTER(LrecPurchReceiptLine.Quantity, '<>0');
                        LrecPurchReceiptLine.FINDFIRST();
                        IF LrecPurchReceiptLine."Document No." <> tmpDocNo THEN BEGIN
                            tmpDocNo := LrecPurchReceiptLine."Document No.";
                            IF DIALOG.STRMENU(Text001, 1) = 1 THEN
                                REPORT.RUNMODAL(50026, TRUE, FALSE, LrecPurchReceiptLine)
                            ELSE
                                REPORT.RUNMODAL(50027, TRUE, FALSE, LrecPurchReceiptLine);
                        END;
                    UNTIL Rec.NEXT() = 0;
                    // FIN FBO le 09-11-17
                end;
            }
        }
    }

    var
        Text001: Label 'A4,A5';
}

