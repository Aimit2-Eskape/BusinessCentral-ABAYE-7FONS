pageextension 50082 "View/Edit Payment Line" extends "View/Edit Payment Line" //10862
{
    layout
    {
        addafter(Name)
        {
            field("Montant en cours"; Rec."Montant en cours")
            {
                ApplicationArea = all;
            }
        }
    }

}