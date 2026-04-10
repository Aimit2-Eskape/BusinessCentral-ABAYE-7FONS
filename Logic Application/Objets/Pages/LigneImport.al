page 50032 "Ligne Import"
{
    PageType = ListPart;
    SourceTable = 50041;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(num_ecriture2;Rec.num_ecriture2)
                {
                    Editable = false;
                    ApplicationArea =all;
                }
                field(n_ordre;Rec.n_ordre)
                {
                    Editable = false;
                    ApplicationArea =all;
                }
                field(cpt;Rec.cpt)
                {
                    Editable = false;
                    ApplicationArea =all;
                }
                field(type_cpt;Rec.type_cpt)
                {
                    Editable = false;
                    ApplicationArea =all;
                }
                field(lib_cpt;Rec.lib_cpt)
                {
                    ApplicationArea =all;
                }
                field(lib_ecr;Rec.lib_ecr)
                {
                    ApplicationArea =all;
                }
                field(sens;Rec.sens)
                {
                    Editable = false;
                    ApplicationArea =all;
                }
                field(mont;Rec.mont)
                {
                    ApplicationArea =all;
                }
                field(euro;Rec.euro)
                {
                    Editable = false;
                    ApplicationArea =all;
                }
            }
        }
    }

    actions
    {
    }
}

