pageextension 50080 "Planned Production Orders" extends "Planned Production Orders" //9324
{
    layout
    {
        modify("Description 2")
        {
            Visible = true;
        }
        addafter(Quantity)
        {
            field("Délai de production (SSAA)"; Rec."Délai de production (SSAA)")
            {
                ApplicationArea = All;
            }
        }
        modify("Starting Date-Time")
        {
            Visible = false;
        }
        modify("Ending Date-Time")
        {
            Visible = false;
        }
        addafter("Bin Code")
        {
            field("OF Client"; Rec."OF Client")
            {
                ApplicationArea = All;

            }
            field("Commande Client"; Rec."Commande Client")
            {
                ApplicationArea = All;

            }
            field("Type OF"; Rec."Type OF")
            {
                ApplicationArea = All;

            }
            field("Quantité Coupe"; Rec."Quantité Coupe")
            {
                ApplicationArea = All;

            }
            field("Quantité Piqure"; Rec."Quantité Piqure")
            {
                ApplicationArea = All;

            }
            field("Quantité Finition"; Rec."Quantité Finition")
            {
                ApplicationArea = All;

            }
            field("Quantité produite"; Rec."Quantité produite")
            {
                ApplicationArea = All;

            }
        }
    }

}