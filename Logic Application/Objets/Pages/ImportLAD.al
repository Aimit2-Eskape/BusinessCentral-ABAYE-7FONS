page 50045 "Import LAD"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = Integer;

    layout
    {
        area(content)
        {
            field(NoLot; NoLot)
            {
                Caption = 'N° Du Lot';
                Editable = false;
                ApplicationArea = all;
            }
            field(NbFactureCréé; NbFactureCréé)
            {
                Caption = 'Facture(s) Créée(s)';
                Editable = false;
                ApplicationArea = all;
            }
            field(NbClientCréé; NbClientCréé)
            {
                Caption = 'Client(s) Créé(s)';
                Editable = false;
                ApplicationArea = all;
            }
            field(NbAdresseCréée; NbAdresseCréée)
            {
                Caption = 'Adresse(s) Créé(s)';
                Editable = false;
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Import des Commandes")
            {
                Image = ImportDatabase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    ImportLAD.ImportDonnéesLAD;
                    ImportLAD.GetInfos(NoLot, NbFactureCréé, NbClientCréé, NbAdresseCréée);
                end;
            }
        }
        area(navigation)
        {
            action(Commandes)
            {
                Image = NewOrder;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                var
                    LRec: Record "Sales Header";
                    LFrm: Page "Mini Sales Invoice 2 List";
                begin
                    CLEAR(LRec);
                    LRec.SETRANGE("Document Type", LRec."Document Type"::Invoice);
                    LRec.SETRANGE("Lot Intégration LAD", NoLot);
                    IF LRec.ISEMPTY THEN
                        ERROR(ESK001);

                    LFrm.SETTABLEVIEW(LRec);
                    LFrm.RUNMODAL;
                end;
            }
            action(Clients)
            {
                Image = NewCustomer;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                var
                    LRec: Record Customer;
                    LFrm: Page "Customer List";
                begin
                    CLEAR(LRec);
                    LRec.SETRANGE("Lot Intégration LAD", NoLot);
                    IF LRec.ISEMPTY THEN
                        ERROR(ESK002);

                    LFrm.SETTABLEVIEW(LRec);
                    LFrm.RUNMODAL();
                end;
            }
            action(Adresses)
            {
                Image = ShipAddress;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                var
                    LRec: Record "Ship-to Address";
                    LFrm: Page "Ship-to Address List";
                begin
                    CLEAR(LRec);
                    LRec.SETRANGE("Lot Intégration LAD", NoLot);
                    IF LRec.ISEMPTY THEN
                        ERROR(ESK002);

                    LFrm.SETTABLEVIEW(LRec);
                    LFrm.RUNMODAL();
                end;
            }
        }
    }

    var
        NoLot: Code[20];
        "NbClientCréé": Integer;
        "NbAdresseCréée": Integer;
        "NbFactureCréé": Integer;
        ImportLAD: Codeunit "Import Données LAD";
        ESK001: Label 'Aucune facture !';
        ESK002: Label 'Aucun client !';
        ESK003: Label 'Aucune Adresse !';
}

