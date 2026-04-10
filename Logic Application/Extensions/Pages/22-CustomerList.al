pageextension 50051 "Customer List" extends "Customer List"//22
{
    layout
    {
        modify(CustomerStatisticsFactBox)
        {
            Visible = false;
        }
        addafter(SalesHistBilltoFactBox)
        {
            part(CustomerStatisticsFactBoxAbbaye; "Customer Statistics FactBox")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "No." = FIELD("Bill-to Customer No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
            }
        }

        addafter("No.")
        {

            field(Particule; Rec.Particule)
            {
                ApplicationArea = All;
            }
            field("Nom Personne"; Rec."Nom Personne")
            {
                ApplicationArea = All;
            }
            field("Prénom Personne"; Rec."Prénom Personne")
            {
                ApplicationArea = All;
            }
            field(Address; Rec.Address)
            {
                ApplicationArea = All;
            }
            field("Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
            }
            field(City; Rec.City)
            {
                ApplicationArea = All;
            }
            field(Balance; Rec.Balance)
            {
                ApplicationArea = All;
            }
            field("Solde SADV"; Rec."Solde SADV")
            {
                ApplicationArea = All;
            }
            field("Creation  Date"; Rec."Creation  Date")
            {
                ApplicationArea = All;
            }
            field("GSM No."; Rec."GSM No.")
            {
                ApplicationArea = All;
            }
            field("E-mail"; Rec."E-mail")
            {
                ApplicationArea = All;
            }
            field("Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
            }

        }
        modify("Salesperson Code")
        {
            Visible = true;
        }
        addafter("Customer Posting Group")
        {
            field("Customer EDI Code"; Rec."Customer EDI Code")
            {
                ApplicationArea = All;
            }
            field(County; Rec.County)
            {
                ApplicationArea = All;
            }
        }
        addafter("Customer Disc. Group")
        {
            field("Outstanding Invoices"; Rec."Outstanding Invoices")
            {
                ApplicationArea = All;
            }
            field("Outstanding Invoices (LCY)"; Rec."Outstanding Invoices (LCY)")
            {
                ApplicationArea = All;
            }
            field("Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;

            }
            field("Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
            }
            field("Prepayment %"; Rec."Prepayment %")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = All;
            }
        }
        addafter("Base Calendar Code")
        {
            field("Date Premiere Facture"; Rec."Date Première Facture")
            {
                ApplicationArea = All;
            }

            field("Date Derniere Facture"; Rec."Date Dernière Facture")
            {
                ApplicationArea = All;
            }
            field("Date Dernière Facture DO"; Rec."Date Dernière Facture DO")
            {
                ApplicationArea = All;
            }
            field("A Supprimer"; Rec."A Supprimer")
            {
                ApplicationArea = All;
            }

            field("Pas de circulaire"; Rec."Pas de circulaire")
            {
                ApplicationArea = All;
            }

            field("Pas de diffusion"; Rec."Pas de diffusion")
            {
                ApplicationArea = All;

            }

            field("Retour 1"; Rec."Retour 1")
            {
                ApplicationArea = All;
            }

            field("Retour 2"; Rec."Retour 2")
            {
                ApplicationArea = All;
            }

            field("Nb Circulaire par An"; Rec."Nb Circulaire par An")
            {
                ApplicationArea = All;
            }

            field("Message Informix"; Rec."Message Informix")
            {
                Visible = false;
                ApplicationArea = All;
            }

            field("Divers Informix"; Rec."Divers Informix")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("Ligne 1 Commentaire"; Rec."Ligne 1 Commentaire")
            {
                ApplicationArea = All;
            }

            field("Source Campaign No."; Rec."Source Campaign No.")
            {
                ApplicationArea = All;
            }

            field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
            {
                ApplicationArea = All;
            }

            /* field("Stat Cust 1"; Rec."Stat Cust 1")
            {
            }

            field("Stat Cust 2"; Rec."Stat Cust 2")
            {
            }

            field("Stat Cust 3"; Rec."Stat Cust 3")
            {
            }

            field("Stat Cust 4"; Rec."Stat Cust 4")
            {
            }

            field("Stat Cust 5"; Rec."Stat Cust 5")
            {
            } */

            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }

            field("Shipping Instructions"; Rec."Shipping Instructions")
            {
                ApplicationArea = All;
            }

            field("Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                ApplicationArea = All;
            }

            field("Email Facturation"; Rec."Email Facturation")
            {
                ApplicationArea = All;
            }

            field("Invoice Customer No."; Rec."Invoice Customer No.")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter(NewSalesInvoice)
        {
            action("Facture V.P.C.")
            {
                Caption = 'Facture V.P.C.';
                RunObject = Page "Mini Sales Invoice 2";
                RunPageLink = "Sell-to Customer No." = FIELD("No."),
                                  "Nature Commande" = CONST("V.P.C.");
                Promoted = true;
                PromotedIsBig = true;
                Image = Invoice;
                RunPageMode = Create;
                ApplicationArea = All;
            }
        }
        modify(ReportCustomerDetailTrial)
        {
            visible = false;

        }
        addafter(ReportCustomerBalanceToDate)
        {
            action(ReportCustomerDetailTrialAbbaye)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customer - Detail Trial Bal.';
                Image = "Report";
                RunObject = Report "Customer Detail Trial Balance";
                ToolTip = 'View the balance for customers with balances on a specified date. The report can be used at the close of an accounting period, for example, or for an audit.';
            }
            action(ReportCustomerTrialBalanceAbbaye)
            {
                ApplicationArea = Suite;
                Caption = 'Customer - Trial Balance';
                Image = "Report";
                RunObject = Report "Customer Trial Balance FR";
                ToolTip = 'View the beginning and ending balance for customers with entries within a specified period. The report can be used to verify that the balance for a customer posting group is equal to the balance on the corresponding general ledger account on a certain date.';
            }
        }
        modify(ReportCustomerTrialBalance)
        {
            Visible = false;
        }

    }

    var
}