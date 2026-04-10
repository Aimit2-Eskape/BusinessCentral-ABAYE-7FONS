pageextension 50093 "Warehouse Shipment" extends "Warehouse Shipment" //7335
{

    actions
    {
        addafter("Posted &Whse. Shipments")
        {
            //     action("Packing List EDI")
            //     {
            //         Promoted = true;
            //         Image = CopyItem;
            //         Caption = 'Packing List';
            //         PromotedCategory = Process;
            //         trigger OnAction()
            //         var
            //             LCuPackList: Codeunit 50614;
            //             LFrmPackList: Page "Packing List EDI";
            //             LPackList: Record "Packing List EDI";
            //         begin
            //             // AD Le 11-06-2014
            //             LCuPackList.CréerPackingListPourUnBP(Rec."No.");
            //             COMMIT();
            //             LPackList.SETRANGE("No. Packing List", Rec."No.");
            //             LFrmPackList.SETTABLEVIEW(LPackList);
            //             LFrmPackList.RUNMODAL;
            //             // FIN AD Le 11-06-2014
            //         end;
            //     }
            action("Etiquette Expéditions")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    EtiquettesExpéditions; // AD Le 18-12-2014 => SAVEBAG
                end;
            }
        }
        modify("P&ost Shipment")
        {
            Visible = false;
            Enabled = false;
        }
    }

    PROCEDURE "EtiquettesExpéditions"();
    VAR
        dialog_window: page "Nombre d'étiquette";
        LNb: Integer;
        LGestionExp: Codeunit "Gestion Expeditions";
    BEGIN
        IF dialog_window.RunModal() = action::OK then
            LNb := dialog_window.GetNumber();

        IF LNb <> 0 THEN
            LGestionExp.EditerEtqBP(Rec, LNb);
    END;
}