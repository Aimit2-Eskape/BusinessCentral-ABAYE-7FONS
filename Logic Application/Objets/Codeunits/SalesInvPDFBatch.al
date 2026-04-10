codeunit 50052 "Sales Inv.-PDF Batch"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    begin

        CASE Rec."Parameter String" OF
            'AUTO':
                BEGIN
                    Export(TRUE);
                END;

            ELSE
                Export(FALSE);
        END;
    end;

    var
        SalesPDF: Codeunit "Sales Inv.-PDF";
        SalesInvHeader: Record "Sales Invoice Header";
        ESK002: Label 'Génération terminée.';
        ESK001: Label 'Voulez vous générer les %1 factures V.P.C. au format PDF ?';
        ESK003: Label 'Aucune facture V.P.C. à générer';

    procedure Export(automatic: Boolean)
    begin


        CLEAR(SalesInvHeader);
        SalesInvHeader.SETRANGE("Date PDF Print", 0D);
        SalesInvHeader.SETRANGE("Nature Commande", SalesInvHeader."Nature Commande"::"V.P.C.");


        //SalesInvHeader.MODIFYALL("Date PDF Print", 0D);
        //SalesInvHeader.SETFILTER("Posting Date", '<%1',010316D);
        //SalesInvHeader.MODIFYALL("Date PDF Print", 311215D);
        //MESSAGE('Terminé');
        //EXIT;

        IF NOT automatic THEN BEGIN

            IF SalesInvHeader.ISEMPTY THEN ERROR(ESK003);

            IF NOT CONFIRM(ESK001, TRUE, SalesInvHeader.COUNT) THEN EXIT;
        END;

        CODEUNIT.RUN(CODEUNIT::"Sales Inv.-PDF", SalesInvHeader);

        IF NOT automatic THEN MESSAGE(ESK002);
    end;
}

