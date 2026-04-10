pageextension 50088 "Posted Sales Invoice" extends "Posted Sales Invoice" //132
{
    layout
    {
        addafter("No.")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        moveafter("Sell-to Address 2"; "Sell-to County")
        modify("Sell-to County")
        {
            Editable = false;
            Visible = true;
        }
        addafter("No. Printed")
        {

            field("Campaign No."; Rec."Campaign No.")
            {
                Editable = false;
                ApplicationArea = All;

            }
        }
        moveafter("Ship-to Address 2"; "Ship-to County")
        modify("Ship-to County")
        {
            Editable = false;
            Visible = true;
        }
        moveafter("Ship-to Post Code"; "Ship-to Country/Region Code")
        modify("Ship-to Country/Region Code")
        {
            Editable = false;
            Visible = true;
        }
        moveafter("Shipment Date"; "Shipping Agent Code")
        modify("Shipping Agent Code")
        {
            Visible = true;
        }
        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Service"; Rec."Shipping Agent Service")
            {
                ApplicationArea = All;

            }
        }
        addfirst(factboxes)
        {
            part("Customer Statistics FactBox"; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = FIELD("Bill-to Customer No.");
                Visible = TRUE;
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        addafter(Approvals)
        {
            action("Image LAD")
            {
                Image = Picture;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.OuvrirFichierLAD; // AD Le 28-12-2015
                end;
            }
            action(MailPDF)
            {
                Ellipsis = true;
                Caption = 'Envoyer Par Mail';
                Image = SendEmailPDF;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    //GB Le 03-08-2017 => FE20170512
                    Rec.SendMailPDF;
                    //FIN GB
                end;
            }
        }

        addafter(Approvals_Promoted)
        {
            actionref("Image LAD_Promoted"; "Image LAD")
            {
            }
        }
        addbefore(Email_Promoted)
        {
            actionref(MailPDF_Promoted; MailPDF)
            {

            }
        }
    }

    var
        myInt: Integer;
}