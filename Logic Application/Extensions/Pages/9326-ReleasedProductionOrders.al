pageextension 50081 "Released Production Orders" extends "Released Production Orders" //9326
{
    layout
    {
        modify("Description 2")
        {
            Visible = true;
        }
        modify("Starting Date-Time")
        {
            Visible = false;
        }
        modify("Ending Date-Time")
        {
            Visible = false;
        }
        modify("Assigned User ID")
        {
            Visible = false;
        }
        modify("Search Description")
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
            field(Programme; Rec.Programme)
            {
                ApplicationArea = All;

            }
            field("Type OF"; Rec."Type OF")
            {
                ApplicationArea = All;

            }
            field("Délai de production (SSAA)"; Rec."Délai de production (SSAA)")
            {
                ApplicationArea = All;

            }
            field("Date Livraison"; Rec."Date Livraison")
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

    actions
    {
        modify("Production Order List")
        {
            Visible = false;
        }
        addafter("Production Order List")
        {
            action("Production Order List Esk")
            {
                ApplicationArea = Manufacturing;
                Caption = 'Production Order - List';
                Image = "Report";
                RunObject = Report 50001;
                ToolTip = 'View a list of the production orders contained in the system. Information such as order number, number of the item to be produced, starting/ending date and other data are shown or printed.';
            }
        }
    }

    var
        myInt: Integer;
}