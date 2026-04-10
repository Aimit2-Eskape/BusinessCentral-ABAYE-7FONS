pageextension 50032 "Extended Text" extends "Extended Text" //386
{
    layout
    {
        addafter("Ending Date")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Nature Commande field.';
            }
        }
    }
}

