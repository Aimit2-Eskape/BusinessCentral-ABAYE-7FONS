page 50046 "Lot LAD"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = 50003;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No Lot"; Rec."No Lot")
                {
                    ApplicationArea = all;
                }
                field("Date lot"; Rec."Date lot")
                {
                    ApplicationArea = all;
                }
                field("Heure Lot"; Rec."Heure Lot")
                {
                    ApplicationArea = all;
                }
                field("Nb Document LAD"; Rec."Nb Document LAD")
                {
                    ApplicationArea = all;
                }
                field("Nb Nouveau Client LAD"; Rec."Nb Nouveau Client LAD")
                {
                    ApplicationArea = all;
                }
                field("Nb Nouvelle Adresse LAD"; Rec."Nb Nouvelle Adresse LAD")
                {
                    ApplicationArea = all;
                }
                field("Nb Documents A valider LAD"; Rec."Nb Documents A valider LAD")
                {
                    ApplicationArea = all;
                }
                field("Nb Factures Validées LAD"; Rec."Nb Factures Validées LAD")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Valider Factures")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.PostAndPrint();
                end;
            }
            action("Exporter Vers Armoire Picking")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.ExportVersPicking();
                end;
            }
        }
    }
}

