page 50012 "VPC Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;
    // The Property 'PromotedActionCategories' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
    // PromotedActionCategories = 'toto,tata,tutu,L.A.D.,Web,ccc,dqsdqs,dqsdq,Validation,Commerçants';

    layout
    {
        area(rolecenter)
        {
            group(Genral)
            {
                part("VPC Processor Activities"; "VPC Processor Activities")
                {
                    ApplicationArea = all;
                }
                part("Commerce Processor Activities"; "Commerce Processor Activities")
                {
                    ApplicationArea = all;
                }
            }
            group(Infos)
            {
                part("My Customers"; "My Customers")
                {
                    ApplicationArea = all;
                }
                part("My Items"; "My Items")
                {
                    ApplicationArea = all;
                }
                part("My Job Queue"; "My Job Queue")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                systempart(MyNotes; MyNotes)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("Customer - &Order Summary")
            {
                Caption = 'Customer - &Order Summary';
                Image = "Report";
                RunObject = Report "Customer - Order Summary";
                ApplicationArea = all;
            }
            action("Customer - &Top 10 List")
            {
                Caption = 'Customer - &Top 10 List';
                Image = "Report";
                RunObject = Report "Customer - Top 10 List";
                ApplicationArea = all;
            }
            action("Customer/&Item Sales")
            {
                Caption = 'Customer/&Item Sales';
                Image = "Report";
                RunObject = Report "Customer/Item Sales";
                ApplicationArea = all;
            }
            separator(Sep)
            {
            }
            action("Salesperson - Sales &Statistics")
            {
                Caption = 'Salesperson - Sales &Statistics';
                Image = "Report";
                RunObject = Report "Salesperson - Sales Statistics";
                ApplicationArea = all;
            }
            action("Price &List")
            {
                Caption = 'Price &List';
                Image = "Report";
                RunObject = Report "Item Price List";
                ApplicationArea = all;
            }
            action("Inventory - Sales &Back Orders")
            {
                Caption = 'Inventory - Sales &Back Orders';
                Image = "Report";
                RunObject = Report "Inventory - Sales Back Orders";
                ApplicationArea = all;
            }
        }
        area(embedding)
        {
            action("Sales Orders")
            {
                Caption = 'Sales Orders';
                Image = "Order";
                RunObject = Page "Sales Order List";
                ApplicationArea = all;
            }
            action("Shipped Not Invoiced")
            {
                Caption = 'Shipped Not Invoiced';
                RunObject = Page "Sales Order List";
                RunPageView = WHERE("Shipped Not Invoiced" = CONST(true));
                ApplicationArea = all;
            }
            action("Completely Shipped Not Invoiced")
            {
                Caption = 'Completely Shipped Not Invoiced';
                RunObject = Page "Sales Order List";
                RunPageView = WHERE("Completely Shipped" = CONST(true),
                                    Invoice = CONST(False));
                ApplicationArea = all;
            }
            action("Sales Quotes")
            {
                Caption = 'Sales Quotes';
                Image = Quote;
                RunObject = Page "Sales Quotes";
                ApplicationArea = all;
            }
            action("Blanket Sales Orders")
            {
                Caption = 'Blanket Sales Orders';
                RunObject = Page "Blanket Sales Orders";
                ApplicationArea = all;
            }
            action("Sales Invoices")
            {
                Caption = 'Sales Invoices';
                Image = Invoice;
                RunObject = Page "Sales Invoice List";
                ApplicationArea = all;
            }
            action("Sales Return Orders")
            {
                Caption = 'Sales Return Orders';
                Image = ReturnOrder;
                RunObject = Page "Sales Return Order List";
                ApplicationArea = all;
            }
            action("Sales Credit Memos")
            {
                Caption = 'Sales Credit Memos';
                RunObject = Page "Sales Credit Memos";
                ApplicationArea = all;
            }
            action(Items)
            {
                Caption = 'Items';
                Image = Item;
                RunObject = Page "Item List";
                ApplicationArea = all;
            }
            action(Customers)
            {
                Caption = 'Customers';
                Image = Customer;
                RunObject = Page "Customer List";
                ApplicationArea = all;
            }
        }
        area(sections)
        {
            group("Paramétrage")
            {
                action(Client)
                {
                    RunObject = Page "Customer List";
                    ApplicationArea = all;
                }
                action(Article)
                {
                    RunObject = Page "Item List";
                    RunPageView = SORTING("No.");
                    ApplicationArea = all;
                }
                action(Doublon)
                {
                    RunObject = Page "Recherche Doublon Client";
                    ApplicationArea = all;
                }
            }
            group("Documents V.P.C.")
            {
                action("Factures V.P.C.")
                {
                    RunObject = Page "Mini Sales Invoice 2 List";
                    RunPageView = SORTING("Document Type", "No.")
                                  ORDER(Ascending)
                                  WHERE("Nature Commande" = CONST("V.P.C."));
                    ApplicationArea = all;
                }
                action("Expéditions vente V.P.C.")
                {
                    RunObject = Page "Posted Sales Shipments";
                    RunPageView = SORTING("No.")
                                  ORDER(Ascending)
                                  WHERE("Nature Commande" = CONST("V.P.C."));
                    ApplicationArea = all;
                }
                action("Factures vente enreg. V.P.C.")
                {
                    RunObject = Page "Posted Sales Invoices";
                    RunPageView = SORTING("No.")
                                  ORDER(Ascending)
                                  WHERE("Nature Commande" = CONST("V.P.C."));
                    ApplicationArea = all;
                }
                action("Avoirs vente enreg. V.P.C.")
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                    RunPageView = WHERE("Nature Commande" = CONST("V.P.C."));
                    ApplicationArea = all;
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Sales Shipments";
                    ApplicationArea = all;
                }
                action("Posted Sales Invoices")
                {
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                    ApplicationArea = all;
                }
                action("Posted Return Receipts")
                {
                    Caption = 'Posted Return Receipts';
                    Image = PostedReturnReceipt;
                    RunObject = Page "Posted Return Receipts";
                    ApplicationArea = all;
                }
                action("Posted Sales Credit Memos 2")
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                    ApplicationArea = all;
                }
                action("Posted Purchase Receipts")
                {
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                    ApplicationArea = all;
                }
                action("Posted Purchase Invoices")
                {
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                    ApplicationArea = all;
                }
            }
            group("Commerçants")
            {
                action("Sales Orders 2")
                {
                    Caption = 'Sales Orders';
                    Image = "Order";
                    RunObject = Page "Sales Order List";
                    ApplicationArea = all;
                }
                action("Shipped Not Invoiced 3")
                {
                    Caption = 'Shipped Not Invoiced';
                    RunObject = Page "Sales Order List";
                    RunPageView = WHERE("Completely Shipped" = CONST(False));
                    ApplicationArea = all;
                }
                action("Shipped Not Invoiced 2")
                {
                    Caption = 'Shipped Not Invoiced';
                    RunObject = Page "Sales Order List";
                    RunPageView = WHERE("Shipped Not Invoiced" = CONST(true));
                    ApplicationArea = all;
                }
                action("Completely Shipped Not Invoiced 2")
                {
                    Caption = 'Completely Shipped Not Invoiced';
                    RunObject = Page "Sales Order List";
                    RunPageView = WHERE("Completely Shipped" = CONST(true),
                                        Invoice = CONST(False));
                    ApplicationArea = all;
                }
                action("Expéditions")
                {
                    Caption = 'Expéditions';
                    RunObject = Page "Warehouse Shipment List";
                    ApplicationArea = all;
                }
                action("Posted Sales Shipments 2")
                {
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Sales Shipments";
                    RunPageView = WHERE("Nature Commande" = FILTER('Détaillant|Export'));
                    ApplicationArea = all;
                }
                action("Posted Sales Invoices 2")
                {
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                    RunPageView = WHERE("Nature Commande" = FILTER(Détaillant | Export));
                    ApplicationArea = all;
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                    RunPageView = WHERE("Nature Commande" = FILTER(Détaillant | Export));
                    ApplicationArea = all;
                }
            }
        }
        area(creation)
        {
            action("Sales &Quote")
            {
                Caption = 'Sales &Quote';
                Image = Quote;
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Quote";
                RunPageMode = Create;
                ApplicationArea = all;
            }
            action("Sales &Invoice vpc")
            {
                Caption = 'Sales &Invoice vpc';
                Image = Invoice;
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Invoice";
                ApplicationArea = all;
                RunPageMode = Create;
            }
            action("Sales &Invoice")
            {
                Caption = 'Sales &Invoice';
                Image = Invoice;
                ApplicationArea = all;
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Invoice";
                RunPageMode = Create;
            }
            action("Sales &Order")
            {
                Caption = 'Sales &Order';
                Image = Document;
                ApplicationArea = all;
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Order";
                RunPageMode = Create;
            }
            action("Sales &Return Order")
            {
                Caption = 'Sales &Return Order';
                Image = ReturnOrder;
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Return Order";
                RunPageMode = Create;
                ApplicationArea = all;
            }
            action("Sales &Credit Memo")
            {
                Caption = 'Sales &Credit Memo';
                Image = CreditMemo;
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Sales Credit Memo";
                RunPageMode = Create;
                ApplicationArea = all;
            }
        }
        area(processing)
        {
            action("Import LAD [Test]")
            {
                Image = ImportDatabase;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category4;
                // PromotedIsBig = true;
                //TODO RunObject = Codeunit "Import LAD TESTS";
                ApplicationArea = All;
            }
            action("Intégrer Commande LAD")
            {
                Image = ImportChartOfAccounts;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category4;
                // PromotedIsBig = true;
                RunObject = Page "Import LAD";
                ApplicationArea = all;
            }

            action("Import Commande Web")
            {
                Image = ImportDatabase;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category5;
                // PromotedIsBig = true;
                RunObject = Codeunit "Recepurer Cde Prestashop";
                ApplicationArea = all;
            }
            action("Intégrer Commande Web")
            {
                Image = ImportChartOfAccounts;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category5;
                // PromotedIsBig = true;
                RunObject = Codeunit "Intégrer Cde Prestashop";
                ApplicationArea = all;
            }
            separator(Import)
            {
                Caption = 'Import';
            }
            action("Générer Lot V.P.C.")
            {
                Image = Continue;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category9;
                // PromotedIsBig = true;
                RunObject = Codeunit "Générer Lot VPC";
                ApplicationArea = all;
            }
            action("Valider factures V.P.C.")
            {
                Image = Approval;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category9;
                // PromotedIsBig = true;
                RunObject = Report "Batch Post Sales Invoices VPC";
                ApplicationArea = all;
            }
            action("Imprimer factures V.P.C.")
            {
                Image = PrintVAT;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category9;
                // PromotedIsBig = true;
                RunObject = Codeunit "Imprimer Fact. Dernier Lot";
                ApplicationArea = all;
            }
            action("Imprimer B.L. V.P.C.")
            {
                Image = Print;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category9;
                // PromotedIsBig = true;
                RunObject = Codeunit "Imprimer B.L. Dernier Lot VPC";
                ApplicationArea = all;
            }
            action("Préparer factures V.P.C.")
            {
                Image = CopyItem;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category9;
                // PromotedIsBig = true;
                RunObject = Codeunit "Envoyer Picking Dern. Lot VPC";
                ApplicationArea = all;
            }
            action("Enreg. PDF factures V.P.C.")
            {
                Image = SendEmailPDFNoAttach;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category9;
                // PromotedIsBig = true;
                RunObject = Codeunit "Sales Inv.-PDF Batch";
                ApplicationArea = all;
            }
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action("Valider les factures commerçants")
            {
                Image = Approval;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category10;
                // PromotedIsBig = true;
                RunObject = Report "Batch Post Sales Orders";
                ApplicationArea = all;
            }
            action("Imprimer factures Commerçants")
            {
                Image = PrintVAT;
                // The Properties can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                // PromotedCategory = Category10;
                // PromotedIsBig = true;
                RunObject = Codeunit "ImprimerNv Fact. Commerçants";
                ApplicationArea = all;
            }

            action("Sales &Journal")
            {
                Caption = 'Sales &Journal';
                Image = Journals;
                RunObject = Page "Sales Journal";
                ApplicationArea = all;
            }

            action("Sales &Prices")
            {
                Caption = 'Sales &Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices ESK";
                ApplicationArea = all;
            }
            action("Sales &Line Discounts")
            {
                Caption = 'Sales &Line Discounts';
                Image = SalesLineDisc;
                RunObject = Page "Sales Line Discounts ESK";
                ApplicationArea = all;
            }
            separator(History)
            {
                Caption = 'History';
                IsHeader = true;
            }
            action("Navi&gate")
            {
                Caption = 'Navi&gate';
                Image = Navigate;
                RunObject = Page Navigate;
                ApplicationArea = all;
            }
        }
    }
}

