pageextension 50169 "Production BOM Lines" extends "Production BOM Lines" //99000788
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Ending Date")
        {
            field("Code edition"; Rec."Code edition")
            {
                ApplicationArea = All;
            }
            field("Emporte piece"; Rec."Emporte piece")
            {
                ApplicationArea = All;
            }
            field("Nombre CC"; Rec."Nombre CC")
            {
                ApplicationArea = All;
            }
            field("Nombre SM"; Rec."Nombre SM")
            {
                ApplicationArea = All;
            }
            field(Nombre; Rec.Nombre)
            {
                ApplicationArea = All;
            }
            field(Dimension; Rec.Dimension)
            {
                ApplicationArea = All;
            }
            field("Code sous rubrique"; Rec."Code sous rubrique")
            {
                ApplicationArea = All;
            }
            field("Sous Rubrique"; Rec.GetLibelleSousRub())
            {
                ApplicationArea = All;
                Caption = 'Sous Rubrique';
            }
        }
    }
    actions
    {
        addafter("Where-Used")
        {
            action("Fiche Article")
            {
                Caption = 'Fiche Article';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    ShowItem; // AD Le 01-12-2014 => SAVEBAG
                end;
            }
            action("Nomenclature Production")
            {
                Caption = 'Nomenclature Production';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    ShowProductionBOM; // AD Le 01-12-2014 => SAVEBAG
                end;
            }
        }
    }

    procedure ShowItem()
    var
        LItem: Record Item;
    begin
        Rec.TESTFIELD(Type, Rec.Type::Item);
        LItem.GET(Rec."No.");
        PAGE.RUNMODAL(PAGE::"Item Card", LItem);
    end;

    procedure ShowProductionBOM()
    var
        LItem: Record Item;
        LProductionBOMHeader: Record "Production BOM Header";
    begin
        Rec.TESTFIELD(Type, Rec.Type::Item);
        LItem.GET(Rec."No.");
        LItem.TESTFIELD("Production BOM No.");
        LProductionBOMHeader.GET(LItem."Production BOM No.");
        PAGE.RUNMODAL(PAGE::"Production BOM", LProductionBOMHeader);
    end;
}

