page 50033 "Paramétre operation/Bordereau"
{
    PageType = List;
    SourceTable = 50042;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Compte gene";Rec."Compte gene")
                {
                    ApplicationArea =all;
                }
                field("code journal";Rec."code journal")
                {
                    ApplicationArea =all;
                }
                field(operation;Rec.operation)
                {
                    ApplicationArea =all;
                }
                field("mode de reglement";Rec."mode de reglement")
                {
                    ApplicationArea =all;
                }
                field(bordereau;Rec.bordereau)
                {
                    ApplicationArea =all;
                }
                field("Date d'echeance=date compta";Rec."Date d'echeance=date compta")
                {
                    ApplicationArea =all;
                }
            }
        }
    }

    actions
    {
    }
}

