report 50031 "MAJ traçabilité Prod."
{
    Caption = 'MAJ - Traçabilité article de production';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin

                IF "Item Tracking Code" = 'SERIELIBRE' THEN
                    CurrReport.SKIP();

                Item.CALCFIELDS(Inventory, "Qty. on Purch. Order", "Qty. on Sales Order");

                IF (Inventory = 0) THEN BEGIN
                    Item."Item Tracking Code" := LitemTrackingCode;
                    Item.MODIFY();
                END
                ELSE
                    ERROR(Text001, Item."No.");
            end;

            trigger OnPreDataItem()
            begin
                Item.SETFILTER("Product Status", '%1|%2', 'MP', 'EM');
                LitemTrackingCode := 'TRACE-PROD';
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Text001: Label 'Il n''est pas possible de modifier le code traçabilité de l''article %1, il y a un encours.';
        LitemTrackingCode: Code[30];
        Litem: Code[20];
}

