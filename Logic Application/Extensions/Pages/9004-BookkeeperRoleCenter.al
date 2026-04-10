pageextension 50077 "Bookkeeper Role Center" extends "Bookkeeper Role Center" //9004
{

    actions
    {
        addafter(Administration)
        {
            group("Importation Vente")
            {
                action("Import vente")
                {
                    RunObject = Page 50030;
                    ApplicationArea = All;
                    Image = Navigate;
                }
            }
        }
    }
}