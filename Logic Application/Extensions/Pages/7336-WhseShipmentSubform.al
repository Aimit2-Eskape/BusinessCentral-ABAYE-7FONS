pageextension 50135 "Whse. Shipment Subform" extends "Whse. Shipment Subform" //7336
{
    layout
    {
        modify("Description 2")
        {
            Visible = true;
        }
        addafter("Description 2")
        {
            field("N° Série Spécial"; Rec."N° Série Spécial")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("Assemble to Order")
        {
            action("Affecter Lor par défaut")
            {
                Image = Default;
                ApplicationArea = all;
                trigger OnAction()
                var
                    GestionPrepa: Codeunit "Gestion Expeditions";
                BEGIN
                    GestionPrepa.AffecterNoLotDefaut(Rec);
                end;
            }
        }
    }
}

