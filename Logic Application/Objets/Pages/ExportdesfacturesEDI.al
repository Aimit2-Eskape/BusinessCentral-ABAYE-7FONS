page 50026 "Export des factures EDI"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ShowFilter = false;
    SourceTable = Integer;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group("Général")
            {
                field("Type Exportation"; TypeExportation)
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        EnableChamp();
                        //TypeExportation := TypeExportation::"Génération des factures"
                    end;
                }
                field("Date Début"; DateDébut)
                {
                    ApplicationArea = all;
                    Enabled = DateDebEnable;
                    Caption = 'Date Début';
                }
                field("Date Fin"; DateFin)
                {
                    ApplicationArea = all;
                    Enabled = DateFinEnable;
                    Caption = 'Date Fin';
                }
                field("Code Exportation"; CodeExportation)
                {
                    ApplicationArea = all;
                    Enabled = CodeExportationEnable;
                    TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FIC_EDI'));
                    Caption = 'Code Exportation';
                }
                field("Filtre facture"; NoFacture)
                {
                    TableRelation = "Sales Invoice Header";
                    Visible = bln_IncludeInvoice;
                    ApplicationArea = all;
                    Caption = 'Filtre facture';
                }
                field("Filtre avoir"; NoAvoir)
                {
                    TableRelation = "Sales Cr.Memo Header";
                    ApplicationArea = all;
                    Caption = 'Filtre avoir';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Exporter factures / Avoirs")
            {
                Image = TestDatabase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunPageMode = Edit;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Export()
                end;
            }
        }
    }

    trigger OnInit()
    begin
        EnableChamp()
    end;

    var
        TypeExportation: Option "Génération des factures","Re-générer des factures",Maintenance,"Génération des avoirs","Re-Génération des avoirs";
        "DateDébut": Date;
        DateFin: Date;
        CodeExportation: Code[10];
        DateDebEnable: Boolean;
        DateFinEnable: Boolean;
        CodeExportationEnable: Boolean;
        NoFacture: Code[20];
        NoAvoir: Code[20];
        bln_IncludeInvoice: Boolean;

    procedure EnableChamp()
    begin
        DateDebEnable := TypeExportation <> TypeExportation::"Génération des factures";
        DateFinEnable := TypeExportation <> TypeExportation::"Génération des factures";
        CodeExportationEnable := TypeExportation <> TypeExportation::"Génération des factures";
        bln_IncludeInvoice := (TypeExportation <> TypeExportation::"Génération des avoirs") AND (TypeExportation <> TypeExportation::"Re-Génération des avoirs"); // MCO Le 06-02-2019
    end;

    procedure Export()
    var
        ExporInvoiceEdi: Codeunit "Export Factures EDI";
    begin

        ExporInvoiceEdi.ExportInvoiceEDI(TypeExportation, DateDébut, DateFin, CodeExportation, NoFacture, NoAvoir);// MCO Le 06-02-2019

        MESSAGE('Fin');
    end;
}

