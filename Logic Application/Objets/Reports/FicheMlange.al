report 50029 "Fiche Mélange"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Fiche Mélange.rdlc';
    Caption = 'Mixing sheet';

    dataset
    {
        dataitem("Production Order"; "Production Order")
        {
            DataItemTableView = SORTING(Status, "No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = Status, "No.", "Source Type", "Source No.";
            column(No_ProdOrder; "No.")
            {
            }
            column(Enregistrement; "Production Order"."Recipe version")
            {
            }
            column("Désignation"; "Production Order".Description)
            {
            }
            column(DateDebutOF; FORMAT(DebutOF, 0, 0))
            {
            }
            column(Redacteur; Redacteur)
            {
            }
            column(Approbateur; Approbateur)
            {
            }
            column("DateCréationLbl"; DateCréationLbl)
            {
            }
            column("DateRévisionLbl"; DateRévisionLbl)
            {
            }
            column("FicheMélangeLbl"; FicheMélangeLbl)
            {
            }
            column("RédacteurLbl"; RédacteurLbl)
            {
            }
            column(ApprobateurLbl; ApprobateurLbl)
            {
            }
            column("MélangeLbl"; MélangeLbl)
            {
            }
            column(EnregistrementLbl; EnregistrementLbl)
            {
            }
            column("OpérateurLbl"; OpérateurLbl)
            {
            }
            column("LotMélangeLbl"; LotMélangeLbl)
            {
            }
            column("TexteQualitéLbl"; TexteQualitéLbl)
            {
            }
            column(CircuitVenteLbl; CircuitVenteLbl)
            {
            }
            column("CommerçantLbl"; CommerçantLbl)
            {
            }
            column(VPCLbl; VPCLbl)
            {
            }
            column("IngrédientsLbl"; IngrédientsLbl)
            {
            }
            column("PoidsPrévuLbl"; PoidsPrévuLbl)
            {
            }
            column("PoidsRéelLbl"; PoidsRéelLbl)
            {
            }
            column(LotStockLbl; LotStockLbl)
            {
            }
            column("ConformitéQualitéLbl"; ConformitéQualitéLbl)
            {
            }
            column(DLUOLbl; DLUOLbl)
            {
            }
            column(SacLbl; SacLbl)
            {
            }
            column(AspectLbl; AspectLbl)
            {
            }
            column(OdeurLbl; OdeurLbl)
            {
            }
            column("PoidsMélangeLbl"; PoidsMélangeLbl)
            {
            }
            dataitem("Prod. Order Component"; "Prod. Order Component")
            {
                DataItemLink = Status = FIELD(Status),
                               "Prod. Order No." = FIELD("No.");
                DataItemTableView = SORTING(Status, "Prod. Order No.", "Prod. Order Line No.", "Line No.");
                column(ItemNo_ProdOrderComp; "Item No.")
                {
                }
                column(Desc_ProdOrderComp; Description)
                {
                }
                column(ExpectedQty_ProdOrderComp; "Expected Quantity")
                {
                }
                column(NoLot1; NoLot1)
                {
                }
                column(NoLot2; NoLot2)
                {
                }

                trigger OnAfterGetRecord()
                var
                    LrecItemLedgerEntry: Record "Item Ledger Entry";
                    CptLot: Integer;
                begin
                    CptLot := 1;
                    NoLot1 := '';
                    NoLot2 := '';

                    LrecItemLedgerEntry.SETRANGE(LrecItemLedgerEntry."Item No.", "Item No.");
                    LrecItemLedgerEntry.SETRANGE(LrecItemLedgerEntry.Open, TRUE);
                    IF LrecItemLedgerEntry.FINDSET() then
                        REPEAT
                            CASE CptLot OF
                                1:
                                    NoLot1 := LrecItemLedgerEntry."Lot No.";
                                2:
                                    NoLot2 := LrecItemLedgerEntry."Lot No.";
                            END;
                            CptLot += 1;
                        UNTIL (LrecItemLedgerEntry.NEXT() = 0) OR (CptLot = 3);

                end;
            }

            trigger OnAfterGetRecord()
            var
                LrecProdOrderLine: Record "Prod. Order Line";
            begin
                LrecProdOrderLine.SETRANGE(LrecProdOrderLine.Status, Status);
                LrecProdOrderLine.SETRANGE(LrecProdOrderLine."Prod. Order No.", "No.");
                IF LrecProdOrderLine.FINDFIRST() THEN
                    DebutOF := LrecProdOrderLine."Starting Date";
            end;

            trigger OnPreDataItem()
            var
                LrecManufacturingSetup: Record "Manufacturing Setup";
            begin
                LrecManufacturingSetup.GET();
                Redacteur := LrecManufacturingSetup.Editor;
                Approbateur := LrecManufacturingSetup.Approvator;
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
        ProdOrderCompDueDateCapt = 'Due Date';
    }

    var
        DebutOF: Date;
        Redacteur: Text[60];
        Approbateur: Text[60];
        NoLot1: Text[20];
        "DateCréationLbl": Label 'Date création :';
        "DateRévisionLbl": Label 'Date révision :';
        "FicheMélangeLbl": Label 'Fiche mélange :';
        "RédacteurLbl": Label 'Rédacteur :';
        ApprobateurLbl: Label 'Approbateur :';
        "MélangeLbl": Label 'Mélange N°';
        EnregistrementLbl: Label 'Enregistrement :';
        "OpérateurLbl": Label 'Nom de l''opérateur :';
        "LotMélangeLbl": Label 'N° de Lot Mélange :';
        "TexteQualitéLbl": Label 'Signature du responsable qualité pour forcer la non conformité';
        CircuitVenteLbl: Label 'Circuit de vente';
        "CommerçantLbl": Label 'Commerçant';
        VPCLbl: Label 'VPC';
        "IngrédientsLbl": Label 'Liste des ingrédients';
        "PoidsPrévuLbl": Label 'Poids en kg';
        "PoidsRéelLbl": Label 'Poids saisi';
        LotStockLbl: Label 'N° lot en stock';
        "ConformitéQualitéLbl": Label 'Conformité Qualité';
        DLUOLbl: Label 'DLUO';
        SacLbl: Label 'Sacs';
        AspectLbl: Label 'Aspect';
        OdeurLbl: Label 'Odeur';
        "PoidsMélangeLbl": Label 'Poids du mélange';
        NoLot2: Text[20];
}

