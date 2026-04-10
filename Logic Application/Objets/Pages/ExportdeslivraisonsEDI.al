page 50027 "Export des livraisons EDI"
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
                        EnableChamp;
                        //TypeExportation := TypeExportation::"Génération des BL"
                    end;
                }
                field("Date Début"; DateDébut)
                {
                    ApplicationArea = all;
                    Enabled = DateDebEnable;
                }
                field("Date Fin"; DateFin)
                {
                    ApplicationArea = all;
                    Enabled = DateFinEnable;
                }
                field("Code Exportation"; CodeExportation)
                {
                    ApplicationArea = all;
                    Enabled = CodeExportationEnable;
                    TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FIC_EDI)'));
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Exporter BL")
            {
                Caption = 'Export des BLs';
                Image = TestDatabase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunPageMode = Edit;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Export
                end;
            }
        }
    }

    trigger OnInit()
    begin
        EnableChamp()
    end;

    var
        TypeExportation: Option "Génération des BL","Re-générer des BL",Maintenance;
        "DateDébut": Date;
        DateFin: Date;
        CodeExportation: Code[10];
        DateDebEnable: Boolean;
        DateFinEnable: Boolean;
        CodeExportationEnable: Boolean;

    procedure EnableChamp()
    begin
        DateDebEnable := TypeExportation <> TypeExportation::"Génération des BL";
        DateFinEnable := TypeExportation <> TypeExportation::"Génération des BL";
        CodeExportationEnable := TypeExportation <> TypeExportation::"Génération des BL";
    end;

    procedure Export()
    var
        ExportDesadvEdi: Codeunit 50023;
    begin

        ExportDesadvEdi.ExportDesadvEDI(TypeExportation, DateDébut, DateFin, CodeExportation);

        MESSAGE('Fin');
    end;
}

