page 50018 Emballages
{
    PageType = List;
    SourceTable = 50010;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Packaging Code";Rec."Packaging Code")
                {
                    ApplicationArea = all;
                }
                field(Qte;Rec.Qte)
                {
                     ApplicationArea = all;
                }
                field(Weight;Rec.Weight)
                {
                     ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

