page 50002 "Art_Var Statut"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = ParametreTVAIntracom;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(TauxTVA; Rec.TauxTVA)
                {
                    ApplicationArea = all;
                }         
                
            }
        }
    }
}

