page 50009 "Shipement Packaging"
{
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "Shipement Packaging";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Packaging Code"; Rec."Packaging Code")
                {
                    ApplicationArea = All;
                }
                field(Qte; Rec.Qte)
                {
                    ApplicationArea = All;
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

