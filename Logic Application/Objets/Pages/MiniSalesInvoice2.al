page 50004 "Mini Sales Invoice 2"
{

    Caption = 'Sales Invoice';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Invoice,Posting,View';
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = WHERE("Document Type" = FILTER(Invoice));
    layout
    {
        area(content)
        {
            group(SalesInvoice)
            {
                Caption = 'Sales Invoice';
                group(General)
                {
                    field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                    {
                        ApplicationArea = all;

                        trigger OnValidate()
                        var
                            LCust: Record Customer;
                        begin
                            Rec.MessageCde(FALSE, NvClient, NvClientFrm, ContientFromageFrm); // AD Le 16-09-2015

                            // AD Le 04-03-2016
                            // FBO le 28-07-2017 => Afficher les téléphone NAV pour les factures non WEB
                            // IF LCust.GET("Sell-to Customer No.") THEN
                            IF LCust.GET(Rec."Sell-to Customer No.") THEN BEGIN
                                // FIN FBO le 28-07-2017
                                IF LCust.PremiereCommande THEN BEGIN
                                    CurrPage.SAVERECORD;
                                    IF Rec."Sell-to Customer No." <> xRec."Sell-to Customer No." THEN
                                        Rec.AjouterCataloguePremiereCde;
                                END;
                                // FBO le 28-07-2017 => Afficher les téléphone NAV pour les factures non WEB
                                Tel := LCust."Phone No.";
                                GSM := LCust."GSM No.";
                            END;
                            // FIN FBO le 28-07-2017

                            // FBO le 07-06-2017 => FE20170503
                            Rec.CommentairesALire(CommentaireExistant, CommentaireExistantFrm);
                        end;
                    }
                    field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                    {
                        Caption = 'Customer Name';
                        //TODO  DrillDownPageID = "Mini Customer List";
                        //TODO   LookupPageID = "Mini Customer List";
                        NotBlank = true;
                        QuickEntry = false;
                        TableRelation = Customer.Name;
                        ToolTip = 'Specifies the name of the customer that the items on the invoice will be shipped to.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        var
                            NewCustomerNo: Code[20];
                        begin
                            IF Rec."No." = '' THEN
                                Rec.InitRecord();
                            IF (Rec."Sell-to Customer Name" <> xRec."Sell-to Customer Name")
                            THEN BEGIN
                                //TODO NewCustomerNo := MiniCustomerMgt.GetCustNoByName(Rec."Sell-to Customer Name");
                                IF xRec."Sell-to Customer No." = '' THEN
                                    Rec.VALIDATE("Sell-to Customer No.", NewCustomerNo)
                                ELSE
                                    IF CONFIRM(ChangeCustomerAndUpdateLineQst, TRUE, CustomerTxt) THEN BEGIN
                                        Rec.SetHideValidationDialog(TRUE);
                                        Rec.VALIDATE(Rec."Sell-to Customer No.", NewCustomerNo);
                                        Rec.SetHideValidationDialog(FALSE);
                                    END
                            END;
                            CurrPage.UPDATE;
                            //TODO SalesCalcDiscByType.ApplyDefaultInvoiceDiscount(0, Rec);
                        end;
                    }
                    field("Sell-to Address"; Rec."Sell-to Address")
                    {
                        ApplicationArea = all;
                        Caption = 'Address';
                        QuickEntry = false;
                        ToolTip = 'Specifies the address of the customer that the invoice will be shipped to.';
                    }
                    field("Sell-to Address 2"; Rec."Sell-to Address 2")
                    {
                        ApplicationArea = all;
                        Caption = 'Address 2';
                        QuickEntry = false;
                        ToolTip = 'Specifies an additional part of the address of the customer to whom the items on the invoice will be shipped.';
                    }
                    field("Sell-to County"; Rec."Sell-to County")
                    {
                        Caption = 'Sell-to County';
                        ApplicationArea = all;
                    }
                    field("Sell-to Post Code"; Rec."Sell-to Post Code")
                    {
                        ApplicationArea = all;
                        Caption = 'Post Code';
                        QuickEntry = false;
                        Style = Unfavorable;
                        StyleExpr = gbDiffCodePostal;
                        ToolTip = 'Specifies the post code of the customer that you sell the items to.';
                    }
                    field("Sell-to City"; Rec."Sell-to City")
                    {
                        ApplicationArea = all;
                        Caption = 'City';
                        QuickEntry = false;
                        Style = Unfavorable;
                        StyleExpr = gbDiffVille;
                        ToolTip = 'Specifies the city name of the customer that the items on the invoice will be shipped to.';
                    }
                    group("Adresse Web")
                    {
                        Caption = 'Adresse Web';
                        Visible = AdresseWebVisible;
                        field("Nom Livraison Web"; Rec."Nom Livraison Web")
                        {
                            ApplicationArea = all;
                        }
                        field("Adresse Livraison Web"; Rec."Adresse Livraison Web")
                        {
                            Caption = 'Adresse Livraison Web';
                            ApplicationArea = all;
                        }
                        field("Adresse 2 Livraison Web"; Rec."Adresse 2 Livraison Web")
                        {
                            ApplicationArea = all;
                        }
                        field("Cp - Ville"; Rec."Pays Livraison Web" + ' ' + Rec."Code Postal Livraison Web" + ' ' + Rec."Ville Livraison Web")
                        {
                            ApplicationArea = all;
                        }
                    }
                    field("Nouveau Client"; NvClient)
                    {
                        QuickEntry = false;
                        Style = Unfavorable;
                        StyleExpr = NvClientFrm;
                        ApplicationArea = all;
                        Caption = 'Nouveau Client';
                    }
                    field("Contient Article fromage"; Rec."Contient Article fromage")
                    {
                        QuickEntry = false;
                        Style = Unfavorable;
                        StyleExpr = ContientFromageFrm;
                        ApplicationArea = all;
                    }
                    field("On Hold"; Rec."On Hold")
                    {
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                    field("Groupe 1 Impression Facture"; Rec."Groupe 1 Impression Facture")
                    {
                        ApplicationArea = all;
                    }
                }
                group(Doc)
                {
                    field("Document Date"; Rec."Document Date")
                    {
                        QuickEntry = false;
                        ToolTip = 'Specifies the date on which you create the sales document. The date will appear on the printed sales document. By default, today''s date is entered.';
                        Visible = false;
                        ApplicationArea = all;
                    }
                    field("Posting Date"; Rec."Posting Date")
                    {
                        Importance = Promoted;
                        QuickEntry = false;
                        ApplicationArea = all;
                        ToolTip = 'Specifies the date when the posting of the sales document will be recorded. By default, today''s date is entered.';
                    }
                    field("External Document No."; Rec."External Document No.")
                    {
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                    field("Facture Dans le Colis"; Rec."Facture Dans le Colis")
                    {
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                    field("Campaign No."; Rec."Campaign No.")
                    {
                        ApplicationArea = all;
                    }
                    field("Shipping Agent Code"; Rec."Shipping Agent Code")
                    {
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                    field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                    {
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                }
                group("Réglement")
                {
                    Caption = 'Réglement';
                    field("Payment Method"; Rec."Payment Method Code")
                    {
                        Caption = 'Payment Method Code';
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                    field("Scénario paiement"; Rec."Scénario paiement")
                    {
                        QuickEntry = false;
                        ApplicationArea = all;
                    }
                    field("Montant paiement"; Rec."Montant paiement")
                    {
                        Importance = Promoted;
                        Style = Strong;
                        StyleExpr = TRUE;
                        ApplicationArea = all;

                        trigger OnValidate()
                        begin
                            CurrPage.UPDATE;
                            //TODO  SalesCalcDiscByType.ApplyDefaultInvoiceDiscount(0, Rec);
                        end;
                    }
                }
                group("Téléphone Grp")
                {
                    Caption = 'Téléphone';
                    Visible = AdresseWebVisible;
                    field("SelltoCust.Phone No."; SelltoCust."Phone No.")
                    {
                        Caption = 'NAV N° téléphone';
                        Editable = false;
                        ApplicationArea = All;
                    }
                    field("Phone No."; Rec."Phone No.")
                    {
                        Caption = 'Phone No.';
                        Style = Unfavorable;
                        StyleExpr = gbDiffTelFixe;
                        ApplicationArea = All;
                    }
                    field("SelltoCust.GSM No."; SelltoCust."GSM No.")
                    {
                        Caption = 'NAV téléphone mobile';
                        Editable = false;
                        ApplicationArea = All;
                    }
                    field("GSM No."; Rec."GSM No.")
                    {
                        Caption = 'Mobile Phone No.';
                        Style = Unfavorable;
                        StyleExpr = gbDiffTelPort;
                        ApplicationArea = All;
                    }
                }
                group("Téléphone")
                {
                    Caption = 'Téléphone';
                    Visible = TelNAVVisible;
                    field(Tel; Tel)
                    {
                        Caption = 'NAV N° téléphone';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            Rec."Phone No." := Tel;
                        end;
                    }
                    field(GSM; GSM)
                    {
                        Caption = 'NAV téléphone mobile';
                        ApplicationArea = All;

                        trigger OnValidate()
                        begin
                            Rec."GSM No." := GSM;
                        end;
                    }
                }
                field(Commentaire; CommentaireExistant)
                {
                    Editable = false;
                    QuickEntry = false;
                    Style = Unfavorable;
                    StyleExpr = CommentaireExistantFrm;
                    ApplicationArea = All;

                    trigger OnAssistEdit()
                    begin
                        // CommentManagement.ShowComment(Rec);
                        Rec.MessageCde(FALSE, NvClient, NvClientFrm, ContientFromageFrm);
                    end;
                }
            }
            group(InvoiceDetailsGrp)
            {
                Caption = 'Invoice Details';
                Visible = ShowDetailsTab;
                field("Currency Code"; Rec."Currency Code")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the currency of amounts on the sales lines. Leave the field empty to use the customer''s default currency code.';
                    ApplicationArea = All;

                    trigger OnAssistEdit()
                    begin
                        CLEAR(ChangeExchangeRate);
                        IF Rec."Posting Date" <> 0D THEN
                            ChangeExchangeRate.SetParameter(Rec."Currency Code", Rec."Currency Factor", Rec."Posting Date")
                        ELSE
                            ChangeExchangeRate.SetParameter(Rec."Currency Code", Rec."Currency Factor", WORKDATE());
                        IF ChangeExchangeRate.RUNMODAL = ACTION::OK THEN BEGIN
                            Rec.VALIDATE("Currency Factor", ChangeExchangeRate.GetParameter);
                            CurrPage.UPDATE;
                        END;
                        CLEAR(ChangeExchangeRate);
                    end;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                        //TODO SalesCalcDiscByType.ApplyDefaultInvoiceDiscount(0, Rec);
                    end;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the date you expect to ship items on the sales document. By default, today''s date is entered.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies whether the document is open, waiting to be approved, has been invoiced for prepayment, or has been released to the next stage of processing.';
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Prices Including VAT"; Rec."Prices Including VAT")
                {
                    ToolTip = 'Specifies whether the unit price on the line should be displayed including or excluding VAT.';
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                        Rec.CALCFIELDS("Invoice Discount Amount");
                        //TODO   SalesCalcDiscByType.ApplyDefaultInvoiceDiscount("Invoice Discount Amount", Rec);
                    end;
                }
                field("Quote No."; Rec."Quote No.")
                {
                    ToolTip = 'Specifies the number of the sales quote that the sales order was created from. You can track the number to sales quote documents that you have printed, saved, or emailed.';
                    ApplicationArea = All;
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    ToolTip = 'Specifies the customer''s VAT specification to link transactions made for this customer with the appropriate general ledger account according to the VAT posting setup.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.UPDATE;
                        //TODO    SalesCalcDiscByType.ApplyDefaultInvoiceDiscount(0, Rec);
                    end;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies a formula that calculates the payment due date, payment discount date, and payment discount amount on the sales document. By default, the payment term from the customer card is entered.';
                    ApplicationArea = All;
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ToolTip = 'Specifies how payment for the sales document must be submitted, such as bank transfer or check. By default, the payment method from the customer card is entered.';
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ToolTip = 'Enter here a code for the sales header''s transaction type. To see the transaction type codes in the Transaction Type table, click the field.';
                    ApplicationArea = All;
                }
            }
            group(BilltoandShiptoAddresses)
            {
                Caption = 'Ship-to and Bill-to Addresses';
                Visible = ShowBillToShipToTab;
                group(Shiptoaddress)
                {
                    Caption = 'Ship-to Address';
                    field("Ship-to Code"; Rec."Ship-to Code")
                    {
                        Caption = 'Address Code';
                        Importance = Promoted;
                        ToolTip = 'Specifies the code for another shipment address than the customer''s own address, which is entered by default. To send products on the sales document to another address, choose the button in the Ship-to Code field and select a code that represents a ship-to address.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        var
                            Lrec_ShiptoAdr: Record "Ship-to Address";
                        begin
                            // FBO le 02-08-2018 => ticket 39464 annulation de la demande du 28-07-2017
                            // FBO le 28-07-2017 => Afficher les téléphone NAV pour les factures non WEB
                            // IF Lrec_ShiptoAdr.GET("Sell-to Customer No.", "Ship-to Code") THEN BEGIN
                            //  IF Lrec_ShiptoAdr."Phone No." <> '' THEN
                            //    Tel := Lrec_ShiptoAdr."Phone No.";
                            //  IF Lrec_ShiptoAdr."GSM No." <> '' THEN
                            //    GSM := Lrec_ShiptoAdr."GSM No.";
                            // END;
                            // FIN FBO le 28-07-2017
                            // FIN FBO le 02-08-2018 => ticket 39464 annulation de la demande du 28-07-2017
                        end;
                    }
                    field("Ship-to Name"; Rec."Ship-to Name")
                    {
                        Caption = 'Name';
                        ToolTip = 'Specifies the name to which the order will be shipped.';
                        ApplicationArea = All;
                    }
                    field("Ship-to Address"; Rec."Ship-to Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address that the order will be shipped to.';
                        ApplicationArea = All;
                    }
                    field("Ship-to Address 2"; Rec."Ship-to Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Contains another line of the address that the order will be shipped to.';
                        ApplicationArea = All;
                    }
                    field("Ship-to County"; Rec."Ship-to County")
                    {
                        ApplicationArea = All;
                    }
                    field("Ship-to Post Code"; Rec."Ship-to Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the post code of the customer''s shipping address.';
                        ApplicationArea = All;
                    }
                    field("Ship-to City"; Rec."Ship-to City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city name of the address that the order will be shipped to.';
                        ApplicationArea = All;
                    }
                    field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                    {
                        ApplicationArea = All;
                    }
                    field("Code point relai"; Rec."Code point relai")
                    {
                        ApplicationArea = All;
                    }
                    field("Ship-To Phone No. VN"; Rec."Ship-To Phone No. VN")
                    {
                        Caption = 'N° téléphone fixe Destinataire';
                        ApplicationArea = All;
                    }
                    field("Ship-to GSM No."; Rec."Ship-to GSM No.")
                    {
                        ApplicationArea = All;
                    }
                }
                group(BilltoCustomer)
                {
                    Caption = 'Bill-to Customer';
                    field("Bill-to Name"; Rec."Bill-to Name")
                    {
                        Caption = 'Name';
                        //TODO  DrillDownPageID = "Mini Customer List";
                        //TODO   LookupPageID = "Mini Customer List";
                        TableRelation = Customer.Name;
                        ToolTip = 'Specifies the customer to whom you will send the sales invoice, when different from the customer that you are selling to. By default, the name and address of the customer that you are selling to is entered.';
                        ApplicationArea = All;

                        trigger OnValidate()
                        var
                            NewCustomerNo: Code[20];
                        begin
                            IF (Rec."Bill-to Name" <> xRec."Bill-to Name")
                            THEN BEGIN
                                //TODO   NewCustomerNo := MiniCustomerMgt.GetCustNoByName(Rec."Bill-to Name");
                                IF NOT Rec.SalesLinesExist THEN
                                    Rec.VALIDATE("Bill-to Customer No.", NewCustomerNo)
                                ELSE
                                    IF CONFIRM(ChangeCustomerAndUpdateLineQst, TRUE, Rec.FIELDCAPTION("Bill-to Customer No.")) THEN BEGIN
                                        Rec.SetHideValidationDialog(TRUE);
                                        Rec.VALIDATE("Bill-to Customer No.", NewCustomerNo);
                                        Rec.SetHideValidationDialog(FALSE);
                                    END
                            END;
                            CurrPage.UPDATE;
                            //TODO SalesCalcDiscByType.ApplyDefaultInvoiceDiscount(0, Rec);
                        end;
                    }
                    field("Bill-to Address"; Rec."Bill-to Address")
                    {
                        Caption = 'Address';
                        ToolTip = 'Specifies the address of the customer that you will send the invoice to.';
                        ApplicationArea = All;
                    }
                    field("Bill-to Address 2"; Rec."Bill-to Address 2")
                    {
                        Caption = 'Address 2';
                        ToolTip = 'Contains another line of the address of the customer that you will send the invoice to.';
                        ApplicationArea = All;
                    }
                    field("Bill-to County"; Rec."Bill-to County")
                    {
                        ApplicationArea = All;
                    }
                    field("Bill-to Post Code"; Rec."Bill-to Post Code")
                    {
                        Caption = 'Post Code';
                        ToolTip = 'Specifies the post code of the customer''s billing address.';
                        ApplicationArea = All;
                    }
                    field("Bill-to City"; Rec."Bill-to City")
                    {
                        Caption = 'City';
                        ToolTip = 'Specifies the city name of the customer that you will send the invoice to.';
                        ApplicationArea = All;
                    }
                    field("Bill-to Contact"; Rec."Bill-to Contact")
                    {
                        Caption = 'Contact';
                        ToolTip = 'Specifies the name of the person you should contact at the customer that you are sending the invoice to.';
                        ApplicationArea = All;
                    }
                    field("Bill-to Country/Region Code"; Rec."Bill-to Country/Region Code")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            part(SalesLines; "Mini Sales Invoice 2 Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                ApplicationArea = All;
            }
        }
        area(factboxes)
        {
            part("Sales Hist. Sell-to FactBox"; "Sales Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = FIELD("Sell-to Customer No.");
                Visible = false;
                ApplicationArea = All;
            }
            part("Customer Statistics FactBox"; "Customer Statistics FactBox")
            {
                SubPageLink = "No." = FIELD("Bill-to Customer No.");
                Visible = true;
                ApplicationArea = All;
            }
            part("Customer Details FactBox"; "Customer Details FactBox")
            {
                SubPageLink = "No." = FIELD("Sell-to Customer No.");
                Visible = true;
                ApplicationArea = All;
            }
            part("Sales Line FactBox"; "Sales Line FactBox")
            {
                Provider = SalesLines;
                SubPageLink = "Document Type" = FIELD("Document Type"),
                              "Document No." = FIELD("Document No."),
                              "Line No." = FIELD("Line No.");
                Visible = false;
                ApplicationArea = All;
            }
            part("Item Invoicing FactBox"; "Item Invoicing FactBox")
            {
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Invoice)
            {
                Caption = '&Invoice';
                Image = Invoice;
                action(Customer)
                {
                    Caption = 'Customer';
                    Enabled = CustomerSelected;
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "Pmt. Rec. Undo Statement";
                    RunPageLink = "Bank Account No." = FIELD("Sell-to Customer No.");
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'View or edit detailed information about the customer.';
                    ApplicationArea = All;
                }
                action(CreatePurchaseInvoice)
                {
                    Caption = 'Create Purchase Invoice';
                    Image = NewInvoice;
                    Promoted = false;
                    ApplicationArea = All;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SelectedSalesLine: Record "Sales Line";
                        PurchInvFromSalesInvoice: Codeunit "Purch. Doc. From Sales Doc.";
                    begin
                        CurrPage.SalesLines.PAGE.SETSELECTIONFILTER(SelectedSalesLine);
                        PurchInvFromSalesInvoice.CreatePurchaseInvoice(Rec, SelectedSalesLine);
                    end;
                }
                action(GetRecurringSalesLines)
                {
                    Caption = 'Get Recurring Sales Lines';
                    Ellipsis = true;
                    Image = CustomerCode;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;
                    ToolTip = 'Insert sales document lines that you have set up for the customer as recurring. Recurring sales lines could be for a monthly replenishment order or a fixed freight expense.';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        StdCustSalesCode: Record "Standard Customer Sales Code";
                    begin
                        Rec.TESTFIELD("No.");
                        Rec.TESTFIELD("Sell-to Customer No.");

                        StdCustSalesCode.FILTERGROUP := 2;
                        StdCustSalesCode.SETRANGE("Customer No.", Rec."Sell-to Customer No.");
                        StdCustSalesCode.FILTERGROUP := 0;

                        /*TODO   IF PAGE.RUNMODAL(PAGE::"Mini Std Customer Sales Codes", StdCustSalesCode) = ACTION::LookupOK THEN
                              StdCustSalesCode.ApplyStdCodesToSalesLines(Rec, StdCustSalesCode); */
                    end;
                }
                action(CopyDocument)
                {
                    Caption = 'Copy Document';
                    Ellipsis = true;
                    Image = CopyDocument;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = New;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;
                    ToolTip = 'Copy document lines and optionally header information from another sales document to this document. You can copy a posted sales invoice into a new sales invoice to quickly create a similar document.';
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        CopySalesDoc.SetSalesHeader(Rec);
                        CopySalesDoc.RUNMODAL;
                        CLEAR(CopySalesDoc);
                    end;
                }
                action("Invoice Comments")
                {
                    Caption = 'Invoice Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Sales Comment Sheet";
                    RunPageLink = "Document Type" = FIELD("Document Type"),
                                  "No." = FIELD("No."),
                                  "Document Line No." = CONST(0);
                    Visible = true;
                    ApplicationArea = All;
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST(Customer),
                                  "No." = FIELD("Sell-to Customer No.");
                    ApplicationArea = All;
                }
                action("Remise Auto")
                {
                    Image = RefreshDiscount;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Rec.LigneRemiseEcartAuto;
                    end;
                }
                action("Maj de la chute")
                {
                    Image = EditCustomer;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Rec.MajAdresseDestinataire;
                    end;
                }
                action("Inverser Adresse 1 & 2")
                {
                    Image = UpdateDescription;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Rec."InverserAdresse1&2";
                    end;
                }
                action("Maj Adresse Client")
                {
                    Image = EditCustomer;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Rec.MajAdresseClient(TRUE);
                        ;
                    end;
                }
            }
            group(Posting)
            {
                Caption = 'P&osting';
                Image = Post;
                action(PostAction)
                {
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+F9';
                    ToolTip = 'Finalize the sales document. Posting updates the books with the document''s amounts and quantities.';
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post (Yes/No)");
                    end;
                }
                action(Printer)
                {
                    Caption = '&Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ToolTip = 'Finalize and print the sales document.';
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        PostAndPrint(CODEUNIT::"Sales-Post");
                    end;
                }
                action("Email as PDF")
                {
                    Caption = 'Send PDF by &Email';
                    Ellipsis = true;
                    Image = SendEmailPDF;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ToolTip = 'Finalize and attach the sales document to an email to the customer.';
                    Visible = AllowDotNetAddIn;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post + Email");
                    end;
                }
                action(SaveCopy)
                {
                    Caption = 'Save PDF Document';
                    Image = Save;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ToolTip = 'Finalize the selected sales document and save it to your computer. You can then attach it to the email that you send to the customer.';
                    Visible = NOT AllowDotNetAddIn;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post + Email");
                    end;
                }
                action("Vérifiée")
                {
                    Ellipsis = true;
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        LGestionExp: Codeunit "Gestion Expeditions";
                        LPrestTrans: Record "Shipping Agent Services";
                        LCust: Record Customer;
                    begin
                        Rec.TESTFIELD("Campaign No.");

                        Rec.VALIDATE("Vérification VPC OK", TRUE);

                        //MODIFY;
                        CurrPage.UPDATE(TRUE);
                        //NEXT;

                        // AD Le 06-01-2016
                        //ShowBillToShipToTab := ("Sell-to Customer No." <> "Bill-to Customer No.") OR ("Sell-to Address" <> "Ship-to Address");
                        ShowBillToShipToTab := (Rec."Sell-to Customer No." <> Rec."Bill-to Customer No.") OR (Rec."Sell-to Address" <> Rec."Ship-to Address")
                           OR (Rec."Sell-to Address 2" <> Rec."Ship-to Address 2") OR (Rec."Sell-to Customer Name" <> Rec."Ship-to Name") OR (Rec."Sell-to County" <> Rec."Ship-to County");
                    end;
                }
            }
            group(View)
            {
                Caption = 'View';
                action("Bill-to and Ship-to Address")
                {
                    Caption = 'Ship-to and Bill-to Address';
                    Image = ShipAddress;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    ToolTip = 'Show fields for the customer''s shipping and billing addresses. You can specify a different address where the item or service is delivered or specify a different address where the document is sent.';
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        ShowBillToShipToTab := NOT ShowBillToShipToTab;
                        ShowBillToShipToTabForce := ShowBillToShipToTab;
                    end;
                }
                action(InvoiceDetails)
                {
                    Caption = 'Invoice Details';
                    Image = TaxDetail;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    ToolTip = 'Show fields for invoice details, such as currency, shipment date, and payment terms. You can specify a currency that is different than your local currency for amounts on this sales document.';
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        ShowDetailsTab := NOT ShowDetailsTab;
                    end;
                }
                action("Image LAD")
                {
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Rec.OuvrirFichierLAD; // AD Le 28-12-2015
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        ShowBillToShipToTab := (Rec."Sell-to Customer No." <> Rec."Bill-to Customer No.") OR (Rec."Sell-to Address" <> Rec."Ship-to Address")
           OR (Rec."Sell-to Address 2" <> Rec."Ship-to Address 2") OR (Rec."Sell-to Customer Name" <> Rec."Ship-to Name") OR (Rec."Sell-to County" <> Rec."Ship-to County") OR ShowBillToShipToTabForce;


        // MessageCde;// AD Le 23-07-2015 => AD Le 12-07-2016 => Décablé car trop intrusif
    end;

    trigger OnAfterGetRecord()
    var
        lcuFonctionPresta: Codeunit "Requete REST Prestashop";
    begin
        CustomerSelected := Rec."Sell-to Customer No." <> '';

        // AD Le 21-10-2015
        // AD Le 12-07-2016 => Trop Intrusif
        //CommentManagement.ShowComment(Rec);
        Rec.CommentairesALire(CommentaireExistant, CommentaireExistantFrm);
        // FIN AD Le 12-07-2016
        AdresseWebVisible := Rec."Canal Création VPC" = Rec."Canal Création VPC"::Web;
        // FBO le 28-07-2017 => Afficher les téléphone NAV pour les factures non WEB
        TelNAVVisible := Rec."Canal Création VPC" <> Rec."Canal Création VPC"::Web;

        Rec."Phone No." := lcuFonctionPresta.FormatPhoneNumber(Rec."Phone No.");
        Rec."GSM No." := lcuFonctionPresta.FormatPhoneNumber(Rec."GSM No.");

        Tel := Rec."Phone No.";
        GSM := Rec."GSM No.";
        // FIN FBO le 28-07-2017

        // ANI Le 30-03-2016 : FE20160316
        IF SelltoCust.GET(Rec."Sell-to Customer No.") THEN;
        SelltoCust."Phone No." := lcuFonctionPresta.FormatPhoneNumber(SelltoCust."Phone No.");
        SelltoCust."GSM No." := lcuFonctionPresta.FormatPhoneNumber(SelltoCust."GSM No.");

        IF AdresseWebVisible THEN BEGIN
            gbDiffTelFixe := Tel <> SelltoCust."Phone No.";
            gbDiffTelPort := GSM <> SelltoCust."GSM No.";
            gbDiffEmail := Rec."E-Mail" <> SelltoCust."E-Mail";
            gbDiffCodePostal := Rec."Sell-to Post Code" <> Rec."Code Postal Livraison Web";
            gbDiffVille := Rec."Sell-to City" <> Rec."Ville Livraison Web";
        END;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SAVERECORD;
        EXIT(Rec.ConfirmDeletion);
    end;

    trigger OnInit()
    begin
        ShowDetailsTab := FALSE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Responsibility Center" := UserSetupManagement.GetSalesFilter;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        Outcome: Integer;
    begin

        Outcome := Rec.NEXT(Steps);
        IF Outcome <> 0 THEN
            // AD Le 06-01-2016
            //ShowBillToShipToTab := ("Sell-to Customer No." <> "Bill-to Customer No.") OR ("Sell-to Address" <> "Ship-to Address");
            ShowBillToShipToTab := (Rec."Sell-to Customer No." <> Rec."Bill-to Customer No.") OR (Rec."Sell-to Address" <> Rec."Ship-to Address")
             OR (Rec."Sell-to Address 2" <> Rec."Ship-to Address 2") OR (Rec."Sell-to Customer Name" <> Rec."Ship-to Name") OR (Rec."Sell-to County" <> Rec."Ship-to County");

        //CPH 03/08/2016 - ticket 14001
        IF Outcome <> 0 THEN Rec.MessageCde(FALSE, NvClient, NvClientFrm, ContientFromageFrm);
        //IF Outcome <> 0 THEN MessageCde;// AD Le 23-07-2015

        EXIT(Outcome);
    end;

    trigger OnOpenPage()
    var
        FileManagement: Codeunit "File Management";
    begin

        // AD Le 06-01-2016
        //ShowBillToShipToTab := ("Sell-to Customer No." <> "Bill-to Customer No.") OR ("Sell-to Address" <> "Ship-to Address");
        ShowBillToShipToTab := (Rec."Sell-to Customer No." <> Rec."Bill-to Customer No.") OR (Rec."Sell-to Address" <> Rec."Ship-to Address")
           OR (Rec."Sell-to Address 2" <> Rec."Ship-to Address 2") OR (Rec."Sell-to Customer Name" <> Rec."Ship-to Name") OR (Rec."Sell-to County" <> Rec."Ship-to County");


        //CPH 03/08/2016 - ticket 14001
        Rec.MessageCde(FALSE, NvClient, NvClientFrm, ContientFromageFrm);
        //MessageCde;// AD Le 23-07-2015
        IF UserSetupManagement.GetSalesFilter <> '' THEN BEGIN
            Rec.FILTERGROUP(2);
            Rec.SETRANGE("Responsibility Center", UserSetupManagement.GetSalesFilter);
            Rec.FILTERGROUP(0);
        END;

        //TODO  AllowDotNetAddIn := FileManagement.CanRunDotNetOnClient;
    end;

    var
        CopySalesDoc: Report "Copy Sales Document";
        UserSetupManagement: Codeunit "User Setup Management";
        //TODO  SalesCalcDiscByType: Codeunit 1300;
        MiniCustomerMgt: Codeunit "Customer Mgt.";
        MiniLinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
        ChangeExchangeRate: Page "Change Exchange Rate";
        ShowBillToShipToTab: Boolean;
        ShowDetailsTab: Boolean;
        OpenPostedSalesInvQst: Label 'The invoice has been posted and moved to the Posted Sales Invoice list.\\Do you want to open the posted invoice?';
        ChangeCustomerAndUpdateLineQst: Label 'If you change %1, the existing sales lines will be deleted and new sales lines based on the new information on the header will be created.\\Do you want to change %1?';

        AllowDotNetAddIn: Boolean;
        CustomerSelected: Boolean;
        CustomerTxt: Label 'Customer';
        PostAndPrintQst: Label 'Do you want to post and print the invoice?';
        NvClient: Code[20];
        ESK003: Label 'Il existe déja %2 facture(s) enregistrée(s) entre depuis le %1 !';
        ESK004: Label 'Il existe déja des documents en cours pour ce client !';
        AdresseWebVisible: Boolean;
        ContientFromageFrm: Boolean;
        NvClientFrm: Boolean;
        ShowBillToShipToTabForce: Boolean;
        SelltoCust: Record Customer;
        CommentaireExistant: Text;
        CommentaireExistantFrm: Boolean;
        ESK005: Label 'Encours ou commande récente !';
        TelNAVVisible: Boolean;
        Tel: Text;
        GSM: Text;
        gbDiffTelFixe: Boolean;
        gbDiffTelPort: Boolean;
        gbDiffEmail: Boolean;
        gbDiffCodePostal: Boolean;
        gbDiffVille: Boolean;

    local procedure Post(PostingCodeunitID: Integer)
    begin
        MiniLinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);
        Rec.SendToPosting(PostingCodeunitID);
        ShowPostedConfirmationMessage;
    end;

    local procedure PostAndPrint(PostingCodeunitID: Integer)
    var
        SalesInvHeader: Record "Sales Invoice Header";
    begin
        MiniLinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);

        IF NOT CONFIRM(PostAndPrintQst, FALSE) THEN
            EXIT;

        Rec.SendToPosting(PostingCodeunitID);
        IF SalesInvHeader.GET(Rec."Last Posting No.") THEN BEGIN
            SalesInvHeader.SETRECFILTER;
            COMMIT();
            SalesInvHeader.PrintRecords(NOT AllowDotNetAddIn); // AD Le 11-07-2016
            ShowPostedConfirmationMessage;
        END;
    end;

    local procedure ShowPostedConfirmationMessage()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        SalesInvoiceHeader.SETFILTER("Pre-Assigned No.", Rec."No.");
        /*TODO  IF SalesInvoiceHeader.FINDFIRST() THEN
             IF DIALOG.CONFIRM(OpenPostedSalesInvQst, FALSE) THEN
                 PAGE.RUN(PAGE::"Mini Posted Sales Invoice", SalesInvoiceHeader); */
    end;

    procedure "--- FctESKAPE ---"()
    begin
    end;

    procedure MessageCdeOLD(_pHiddenMsg: Boolean): Boolean
    var
        LCust: Record Customer;
        LCustEcr: Record "Cust. Ledger Entry";
        LSalesSetup: Record "Sales & Receivables Setup";
        LSalesHeader: Record "Sales Header";
    begin
        NvClient := '';
        NvClientFrm := FALSE;
        ContientFromageFrm := FALSE;
        IF Rec."Sell-to Customer No." = '' THEN EXIT;
        IF LCust.GET(Rec."Sell-to Customer No.") THEN BEGIN
            IF LCust."Lot Intégration LAD" = Rec."Lot Intégration LAD" THEN
                NvClient := Rec."Lot Intégration LAD";

            LCustEcr.SETCURRENTKEY("Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code");
            LCustEcr.SETRANGE("Document Type", LCustEcr."Document Type"::Invoice);
            LCustEcr.SETRANGE("Customer No.", LCust."No.");
            IF LCustEcr.ISEMPTY THEN
                NvClient := 'PREMIERE CDE';
            IF NvClient <> '' THEN
                // AD Le 08-01-2016 => Changement d'avis de FA
                // MESSAGE(ESK001, NvClient);
                NvClientFrm := TRUE;

        END;

        /*AD Le 04-01-2015 => Changement d'avis de FA -> Plus utile
        CALCFIELDS("Contient Article fromage");
        IF "Contient Article fromage" THEN
          MESSAGE(ESK002);
        */

        // AD Le 22-10-2015
        LSalesSetup.GET();
        LSalesSetup.TESTFIELD("Période Vérif. dernier Doc");
        CLEAR(LCustEcr);
        LCustEcr.SETCURRENTKEY("Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code");
        LCustEcr.SETRANGE("Document Type", LCustEcr."Document Type"::Invoice);
        LCustEcr.SETRANGE("Customer No.", LCust."No.");
        LCustEcr.SETRANGE("Posting Date", CALCDATE(LSalesSetup."Période Vérif. dernier Doc", WORKDATE()), WORKDATE());
        IF NOT LCustEcr.ISEMPTY THEN BEGIN
            IF _pHiddenMsg THEN EXIT(TRUE);
            MESSAGE(ESK003, CALCDATE(LSalesSetup."Période Vérif. dernier Doc", WORKDATE()), LCustEcr.COUNT);
        END;

        CLEAR(LSalesHeader);
        LSalesHeader.SETFILTER("No.", '<>%1', Rec."No.");
        LSalesHeader.SETRANGE("Sell-to Customer No.", LCust."No.");
        IF NOT LSalesHeader.ISEMPTY THEN BEGIN
            IF _pHiddenMsg THEN EXIT(TRUE);
            MESSAGE(ESK004);
        END

        //CommentManagement.ShowComment(Rec);

    end;

    procedure CommentairesALireOLD()
    var
        LsalesCommentLine: Record "Sales Comment Line";
    begin
        CommentaireExistant := '';
        CommentaireExistantFrm := FALSE;
        LsalesCommentLine.RESET();
        LsalesCommentLine.SETRANGE("Document Type", Rec."Document Type");
        LsalesCommentLine.SETRANGE("No.", Rec."No.");
        LsalesCommentLine.SETRANGE("Show in Input", TRUE);
        IF NOT LsalesCommentLine.ISEMPTY THEN BEGIN
            LsalesCommentLine.FINDFIRST();
            CommentaireExistant := COPYSTR(LsalesCommentLine.Comment, 1, 30);
            CommentaireExistantFrm := TRUE;
            EXIT;
        END;

        IF Rec.MessageCde(TRUE, NvClient, NvClientFrm, ContientFromageFrm) THEN BEGIN
            CommentaireExistant := ESK005;
            CommentaireExistantFrm := TRUE;
            EXIT;
        END;
    end;
}

