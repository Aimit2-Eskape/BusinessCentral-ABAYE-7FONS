page 50019 "Parametrage TVA Intra"
{
    Caption = 'Paramétrage compte TVA Intra';
    PageType = List;
    SourceTable = 50002;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(CodePays;Rec.CodePays)
                {
                    ApplicationArea = all;
                }
                field(TauxTVA;Rec.TauxTVA)
                {
                    ApplicationArea = all;
                }
                field(CompteComptable;Rec.CompteComptable)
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

