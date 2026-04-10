pageextension 50029 "Posted Sales Invoices" extends "Posted Sales Invoices" //143
{
    layout
    {
        addfirst(Control1)
        {
            field("Lot Validation VPC"; Rec."Lot Validation VPC")
            {
                ApplicationArea = All;
            }
        }
        addafter("No.")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = All;
            }
        }
        moveafter("Sell-to Customer Name"; "External Document No.")
        modify("External Document No.")
        {
            Visible = true;
        }
        addafter("External Document No.")
        {
            field("Campaign No."; Rec."Campaign No.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Currency Code")
        {
            field("Pre-Assigned No."; Rec."Pre-Assigned No.")
            {
                ApplicationArea = All;
            }
        }
        moveafter("Bill-to Name"; "Order No.")
        modify("Order No.")
        {
            Visible = true;
        }
        addafter("Shipment Date")
        {
            field("Montant paiement"; Rec."Montant paiement")
            {
                ApplicationArea = All;
            }
            field("Rang Impression"; Rec."Rang Impression")
            {
                ApplicationArea = All;
            }
            field("Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {


        modify(Print)
        {
            Visible = false;
        }
        addafter(Print)
        {
            action(PrintEsk)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';


                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    SalesInvHeader := Rec;
                    CurrPage.SetSelectionFilter(SalesInvHeader);
                    //todo SalesInvHeader.PrintRecords(true, false);
                end;
            }
        }
    }
}

