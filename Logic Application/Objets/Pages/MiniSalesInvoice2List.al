page 50006 "Mini Sales Invoice 2 List"
{

    Caption = 'Sales Invoices';
    CardPageID = "Mini Sales Invoice 2";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Invoice,Posting';
    SourceTable = "Sales Header";
    SourceTableView = WHERE("Document Type" = CONST(Invoice));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = all;
                }
                field("Canal Création VPC"; Rec."Canal Création VPC")
                {
                    ApplicationArea = all;
                }
                field("Lot Intégration LAD"; Rec."Lot Intégration LAD")
                {
                    ApplicationArea = all;
                }
                field("Campaign No."; Rec."Campaign No.")
                {
                    ApplicationArea = all;
                }
                field("<GSM No.>"; lcuFonctionPresta.FormatPhoneNumber(Rec."GSM No."))
                {
                    Caption = 'N° Portable';
                    ApplicationArea = all;
                }
                field("<Phone No.>"; lcuFonctionPresta.FormatPhoneNumber(Rec."Phone No."))
                {
                    Caption = 'N° téléphone';
                    ApplicationArea = all;
                }
                field("Lot Validation VPC"; Rec."Lot Validation VPC")
                {
                    ApplicationArea = all;
                }
                field("Vérification VPC OK"; Rec."Vérification VPC OK")
                {
                    ApplicationArea = all;
                }
                field("On Hold"; Rec."On Hold")
                {
                    ToolTip = 'Specifies the number of the sales header you are setting up: a quote, order, invoice, or credit memo.';
                    ApplicationArea = all;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    Caption = 'Customer Name';
                    ToolTip = 'Specifies the name of the customer that the items on the invoice will be shipped to.';
                    ApplicationArea = all;
                }
                field("Sell-to Contact"; Rec."Sell-to Contact")
                {
                    Caption = 'Contact';
                    ToolTip = 'Specifies the name of the person to contact at the customer that the items on the invoice will be shipped to.';
                    ApplicationArea = all;
                }
                field("Sell-to Post Code"; Rec."Sell-to Post Code")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = all;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = all;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the date when the posting of the sales document will be recorded. By default, today''s date is entered.';
                    ApplicationArea = All;
                }
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies when the sales invoice must be paid. By default, the field is calculated as the date in the Shipment Date field plus the period defined in the Payment Terms Code field.';
                    ApplicationArea = All;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the sum of amounts in the Line Amount field on the sales order lines. It is used to calculate the invoice discount of the sales order.';
                    ApplicationArea = All;
                }
                field("Montant paiement"; Rec."Montant paiement")
                {
                    ApplicationArea = all;
                }
                field("Contient Article fromage"; Rec."Contient Article fromage")
                {
                    ApplicationArea = all;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = all;
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = all;
                }
                field("Groupe 1 Impression Facture"; Rec."Groupe 1 Impression Facture")
                {
                    ApplicationArea = all;
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = all;
                }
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
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "Pmt. Rec. Undo Statement";
                    RunPageLink = "Bank Account No." = FIELD("Sell-to Customer No.");
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'View or edit detailed information about the customer on the selected sales document.';
                    ApplicationArea = All;
                }
            }
            group(Posting)
            {
                Caption = 'P&osting';
                Image = Post;
                action(Bloquer)
                {
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        LFac: Record "Sales Header";
                    begin
                        GestionEnAttente(TRUE);
                    end;
                }
                action("Débloquer")
                {
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        GestionEnAttente(FALSE);
                    end;
                }
                action(PostAction)
                {
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';
                    ToolTip = 'Finalize the selected sales document. Posting updates the books with the document''s amounts and quantities.';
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
                    ApplicationArea = All;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ToolTip = 'Finalize and print the selected sales document.';

                    trigger OnAction()
                    begin
                        PostAndPrint(CODEUNIT::"Sales-Post");
                    end;
                }
                action("Email as PDF")
                {
                    Caption = 'Send PDF by Email';
                    Ellipsis = true;
                    Image = SendEmailPDF;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    ToolTip = 'Finalize and attach the selected sales document to an email to the customer.';
                    Visible = AllowDotNetAddIn;
                    ApplicationArea = All;
                    trigger OnAction()
                    begin
                        Post(CODEUNIT::"Sales-Post + Email");
                    end;
                }
                action(SaveCopy)
                {
                    Caption = '&Save PDF Document';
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
                action("Générer Lot V.P.C.")
                {
                    Image = Continue;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunPageOnRec = false;
                    ApplicationArea = All;
                    trigger OnAction()
                    var
                        lSalesHeader: Record "Sales Header";
                    begin
                        // ANI Le 23-03-2016 : FE20160316 => sélection manuelle des factures VPC à valider
                        CurrPage.SETSELECTIONFILTER(lSalesHeader);

                        IF lSalesHeader.FINDFIRST() THEN
                            REPEAT
                                lSalesHeader.MARK := TRUE;
                            UNTIL lSalesHeader.NEXT() = 0;
                        CODEUNIT.RUN(CODEUNIT::"Générer Lot VPC", lSalesHeader);
                    end;
                }
            }
            group(Reports)
            {
                Caption = 'Reports';
                group(SalesReports)
                {
                    Caption = 'Sales Reports';
                    Image = "Report";
                    action("Customer - Top 10 List")
                    {
                        Caption = 'Customer - Top 10 List';
                        Image = "Report";
                        RunObject = Report "Customer - Top 10 List";
                        ToolTip = 'View, print, or save an overview of the customers that purchase the most or that owe the most in a selected period. Only customers that have either purchases during the period or a balance at the end of the period will be included.';
                        ApplicationArea = All;
                    }
                    action("Customer - Sales List")
                    {
                        Caption = 'Customer - Sales List';
                        Image = "Report";
                        RunObject = Report "Customer - Sales List";
                        ToolTip = 'View, print, or save customer sales in a period, for example, to report sales activity to customs and tax authorities.';
                        ApplicationArea = All;
                    }
                    action("Sales Statistics")
                    {
                        Caption = 'Sales Statistics';
                        Image = "Report";
                        RunObject = Report "Sales Statistics";
                        ToolTip = 'View, print, or save the customer''s total cost, sale, and profit over time, for example, to analyze earnings trends. The report shows amounts for original and adjusted cost, sales, profit, invoice discount, payment discount, and profit percentage in three adjustable periods.';
                        ApplicationArea = All;
                    }
                }
                group(FinanceReports)
                {
                    Caption = 'Finance Reports';
                    Image = "Report";
                    action(Statement)
                    {
                        Caption = 'Statement';
                        Image = "Report";
                        RunObject = Report Statement;
                        ToolTip = 'View, print, or save a list of a customer''s transactions for a selected period, for example, to send to the customer at the close of an accounting period. You can choose to have all overdue balances displayed regardless of the period specified, or you can choose to include an aging band.';
                        ApplicationArea = All;
                    }
                    action("Customer - Balance to Date")
                    {
                        Caption = 'Customer - Balance to Date';
                        Image = "Report";
                        RunObject = Report "Customer - Balance to Date";
                        ToolTip = 'View, print, or save customers'' balances on a certain date. You can use the report to extract your total sales income at the close of an accounting period or fiscal year.';
                        ApplicationArea = All;
                    }
                    action("Customer - Trial Balance")
                    {
                        Caption = 'Customer - Trial Balance';
                        Image = "Report";
                        RunObject = Report "Customer - Trial Balance";
                        ToolTip = 'View, print, or save the beginning and ending balance for customers with entries within a specified period. The report can be used to verify that the balance for a customer posting group is equal to the balance on the corresponding general ledger account on a certain date.';
                        ApplicationArea = All;
                    }
                    action("Customer - Detail Trial Bal.")
                    {
                        Caption = 'Customer - Detail Trial Bal.';
                        Image = "Report";
                        RunObject = Report "Customer - Detail Trial Bal.";
                        ToolTip = 'View, print, or save the balance for customers with balances on a specified date. For example, the report can be used at the close of an accounting period or for an audit.';
                        ApplicationArea = All;
                    }
                    action("Customer - Summary Aging")
                    {
                        Caption = 'Customer - Summary Aging';
                        Image = "Report";
                        RunObject = Report "Customer - Summary Aging";
                        ToolTip = 'View, print, or save a summary of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                        ApplicationArea = All;
                    }
                    action("Customer - Detailed Aging")
                    {
                        Caption = 'Customer - Detailed Aging';
                        Image = "Report";
                        RunObject = Report "Customer Detailed Aging";
                        ToolTip = 'View, print, or save a detailed list of each customer''s total payments due, divided into three time periods. The report can be used to decide when to issue reminders, to evaluate a customer''s creditworthiness, or to prepare liquidity analyses.';
                        ApplicationArea = All;
                    }
                    action("Aged Accounts Receivable")
                    {
                        Caption = 'Aged Accounts Receivable';
                        Image = "Report";
                        RunObject = Report "Aged Accounts Receivable";
                        ToolTip = 'View, print, or save an overview of when customer payments are due or overdue, divided into four periods. You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                        ApplicationArea = All;
                    }
                    action("Customer - Payment Receipt")
                    {
                        Caption = 'Customer - Payment Receipt';
                        Image = "Report";
                        RunObject = Report "Customer - Payment Receipt";
                        ToolTip = 'View, print, or save a document showing which customer ledger entries that a payment has been applied to. This report can be used as a payment receipt that you send to the customer.';
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        FileManagement: Codeunit "File Management";
    begin
        Rec.SetSecurityFilterOnRespCenter;

        //TODO  AllowDotNetAddIn := FileManagement.CanRunDotNetOnClient;
    end;

    var
        MiniLinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
        AllowDotNetAddIn: Boolean;
        OpenPostedSalesInvQst: Label 'The invoice has been posted and moved to the Posted Sales Invoice list.\\Do you want to open the posted invoice?';
        PostAndPrintQst: Label 'Do you want to post and print the invoice?';
        lcuFonctionPresta: Codeunit "Requete REST Prestashop";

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
            SalesInvHeader.PrintRecords(NOT AllowDotNetAddIn);  // AD Le 29-08-2016 => Ajout du second parametre
            ShowPostedConfirmationMessage;
        END;
    end;

    local procedure ShowPostedConfirmationMessage()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        SalesInvoiceHeader.SETFILTER("Pre-Assigned No.", Rec."No.");
        /*TODO   IF SalesInvoiceHeader.FINDFIRST() THEN
              IF DIALOG.CONFIRM(OpenPostedSalesInvQst, FALSE) THEN
                  PAGE.RUN(PAGE::"Mini Posted Sales Invoice", SalesInvoiceHeader); */
    end;

    procedure "--- FctESKAPE ---"()
    begin
    end;

    procedure GestionEnAttente(_pBloquer: Boolean)
    var
        LTxt: Code[3];
        //TODO   Window: DotNet Interaction;
        LFac: Record "Sales Header";
    begin
        CurrPage.SETSELECTIONFILTER(LFac);
        LTxt := '';
        IF _pBloquer THEN BEGIN
            //TODO    LTxt := Window.InputBox('Motif :', 'INPUT', '', 100, 100);
            IF LTxt = '' THEN EXIT;
            IF STRLEN(LTxt) > 3 THEN ERROR('3 Caractères maxi.');
            IF NOT CONFIRM('Voulez vous bloquer %1 facture(s) avec le code %2', TRUE, LFac.COUNT, LTxt) THEN EXIT;
        END ELSE IF NOT CONFIRM('Voulez vous débloquer %1 facture(s)', TRUE, LFac.COUNT) THEN EXIT;

        LFac.MODIFYALL("On Hold", LTxt);

        MESSAGE('%1 Facture(s) Traitée(s) !', LFac.COUNT);
    end;
}

