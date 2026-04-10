report 50043 "Withdraw notice ESK"
{
    //  ABS__Remaining_Amount___Control1120031
    // ABS("Remaining Amount")
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Withdraw notice.rdlc';

    Caption = 'Withdraw notice';

    dataset
    {
        dataitem(Logo; Integer)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = CONST(1));
            /*   column(LogoNavi;CompanyNav.Picture)
              {
              } */
            column(LogoSoc; CompanyInformation.Picture)
            {
            }
        }
        dataitem("Payment Lines1"; "Payment Line")
        {
            DataItemTableView = SORTING("No.", "Line No.")
                                WHERE(Marked = CONST(true));
            column(Payment_Lines1_No_; "No.")
            {
            }
            column(Payment_Lines1_Line_No_; "Line No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                PaymtHeader.GET("No.");
                PaymtHeader.CALCFIELDS("Payment Class Name");
                PostingDate := PaymtHeader."Posting Date";

                BankAccountBuffer."Customer No." := "Account No.";
                BankAccountBuffer."Bank Branch No." := "Bank Branch No.";
                BankAccountBuffer."Agency Code" := "Agency Code";
                BankAccountBuffer."Bank Account No." := "Bank Account No.";
                IF NOT BankAccountBuffer.INSERT THEN;
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE("No.", "Payment Lines1"."No.");
                SETRANGE("Line No.", "Payment Lines1"."Line No.");
            end;
        }
        dataitem(Customer; Customer)
        {
            // DataItemLinkReference = "Payment Lines1";
            DataItemTableView = SORTING("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            column(Customer_No_; "No.")
            {
            }
            column(FORMAT_PostingDate_0_4_; FORMAT(PostingDate, 0, 4))
            {
            }
            column(FooterLineContact; FooterLineContact)
            {
            }
            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = SORTING(Number);
                dataitem("Payment Line"; "Payment Line")
                {
                    // DataItemLinkReference = "Payment Line";
                    DataItemTableView = SORTING("No.", "Account No.", "Bank Branch No.", "Agency Code", "Bank Account No.", "Payment Address Code");
                    column(Bank_Account_Buffer_Customer_No_; BankAccountBuffer."Customer No.")
                    {
                    }
                    column(Bank_Account_Buffer_Bank_Branch_No_; BankAccountBuffer."Bank Branch No.")
                    {
                    }
                    column(Bank_Account_Buffer_Agency_Code; BankAccountBuffer."Agency Code")
                    {
                    }
                    column(Bank_Account_Buffer_Bank_Account_No_; BankAccountBuffer."Bank Account No.")
                    {
                    }
                    column(Payment_Lines1___No__; "Payment Lines1"."No.")
                    {
                    }
                    column(PaymtHeader__Bank_Account_No__; PaymtHeader."Bank Account No.")
                    {
                    }
                    column(PaymtHeader__Agency_Code_; PaymtHeader."Agency Code")
                    {
                    }
                    column(CustAddr_7_; CustAddr[7])
                    {
                    }
                    column(PaymtHeader__Bank_Branch_No__; PaymtHeader."Bank Branch No.")
                    {
                    }
                    column(CustAddr_6_; CustAddr[6])
                    {
                    }
                    column(CompanyInformation__VAT_Registration_No__; CompanyInformation."VAT Registration No.")
                    {
                    }
                    column(CustAddr_5_; CustAddr[5])
                    {
                    }
                    column(CompanyInformation__Fax_No__; CompanyInformation."Fax No.")
                    {
                    }
                    column(CustAddr_4_; CustAddr[4])
                    {
                    }
                    column(CompanyInformation__Phone_No__; CompanyInformation."Phone No.")
                    {
                    }
                    column(CustAddr_3_; CustAddr[3])
                    {
                    }
                    column(CompanyAddr_6_; CompanyAddr[6])
                    {
                    }
                    column(CustAddr_2_; CustAddr[2])
                    {
                    }
                    column(CompanyAddr_5_; CompanyAddr[5])
                    {
                    }
                    column(CustAddr_1_; CustAddr[1])
                    {
                    }
                    column(CompanyAddr_4_; CompanyAddr[4])
                    {
                    }
                    column(CompanyAddr_3_; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr_2_; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr_1_; CompanyAddr[1])
                    {
                    }
                    column(STRSUBSTNO__Page__1__FORMAT_CurrReport_PAGENO__; Text005)
                    {
                    }
                    column(STRSUBSTNO_Text003_CopyText_; STRSUBSTNO(Text003, CopyText))
                    {
                    }
                    column(PrintCurrencyCode; PrintCurrencyCode())
                    {
                    }
                    column(CustomerNO; Customer."No.")
                    {
                    }
                    column(PageCaption; STRSUBSTNO(Text005, ' '))
                    {
                    }
                    column(OutputNo; OutputNo)
                    {
                    }
                    column(CopyLoop_Number; CopyLoop.Number)
                    {
                    }
                    column(HeaderText1; HeaderText1)
                    {
                    }
                    column(Payment_Line___No__; "No.")
                    {
                    }
                    column(TotalWithdrawAmount; TotalWithdrawAmount)
                    {
                    }
                    column(PrintCurrencyCode_Control1120000; PrintCurrencyCode())
                    {
                    }
                    column(ABS_Amount_; ABS(Amount))
                    {
                        AutoFormatExpression = "Currency Code";
                        AutoFormatType = 1;
                    }
                    column(Payment_Line__Due_Date_; FORMAT("Due Date"))
                    {
                    }
                    column(PostingDate; FORMAT(PostingDate))
                    {
                    }
                    column(Payment_Line__External_Document_No__; "External Document No.")
                    {
                    }
                    column(PaymtHeader__Payment_Class_Name_; PaymtHeader."Payment Class Name")
                    {
                    }
                    column(Payment_Line__Document_No__; "Document No.")
                    {
                    }
                    column(WithdrawAmount; WithdrawAmount)
                    {
                        AutoFormatExpression = "Currency Code";
                        AutoFormatType = 1;
                    }
                    column(PrintCurrencyCode_Control1120019; PrintCurrencyCode())
                    {
                    }
                    column(Payment_Line_Line_No_; "Line No.")
                    {
                    }
                    column(Payment_Line_Payment_Address_Code; "Payment Address Code")
                    {
                    }
                    column(Payment_Line_Account_No_; "Account No.")
                    {
                    }
                    column(Payment_Line_Bank_Branch_No_; "Bank Branch No.")
                    {
                    }
                    column(Payment_Line_Agency_Code; "Agency Code")
                    {
                    }
                    column(Payment_Line_Bank_Account_No_; "Bank Account No.")
                    {
                    }
                    column(Payment_Line_Applies_to_ID; "Applies-to ID")
                    {
                    }
                    column(Payment_Lines1___No__Caption; Payment_Lines1___No__CaptionLbl)
                    {
                    }
                    column(PaymtHeader__Bank_Account_No__Caption; PaymtHeader__Bank_Account_No__CaptionLbl)
                    {
                    }
                    column(PaymtHeader__Agency_Code_Caption; PaymtHeader__Agency_Code_CaptionLbl)
                    {
                    }
                    column(PaymtHeader__Bank_Branch_No__Caption; PaymtHeader__Bank_Branch_No__CaptionLbl)
                    {
                    }
                    column(CompanyInformation__VAT_Registration_No__Caption; CompanyInformation__VAT_Registration_No__CaptionLbl)
                    {
                    }
                    column(CompanyInformation__Fax_No__Caption; CompanyInformation__Fax_No__CaptionLbl)
                    {
                    }
                    column(CompanyInformation__Phone_No__Caption; CompanyInformation__Phone_No__CaptionLbl)
                    {
                    }
                    column(PrintCurrencyCodeCaption; PrintCurrencyCodeCaptionLbl)
                    {
                    }
                    column(Withdraw_Notice_AmountCaption; Withdraw_Notice_AmountCaptionLbl)
                    {
                    }
                    dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
                    {
                        CalcFields = "Remaining Amount";
                        DataItemLink = "Customer No." = FIELD("Account No."),
                                       "Applies-to ID" = FIELD("Applies-to ID");
                        DataItemLinkReference = "Payment Line";
                        DataItemTableView = SORTING("Document No.");
                        column(HeaderText2; HeaderText2)
                        {
                        }
                        column(ABS__Remaining_Amount__; ABS("Remaining Amount"))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120060; PrintCurrencyCode())
                        {
                        }
                        column(Cust__Ledger_Entry__Currency_Code_; "Currency Code")
                        {
                        }
                        column(ABS__Remaining_Amount___Control1120031; ABS("Cust. Ledger Entry"."Amount to Apply"))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(Cust__Ledger_Entry__Due_Date_; FORMAT("Due Date"))
                        {
                        }
                        column(Cust__Ledger_Entry__Posting_Date_; FORMAT("Posting Date"))
                        {
                        }
                        column(Cust__Ledger_Entry__External_Document_No__; "External Document No.")
                        {
                        }
                        column(Cust__Ledger_Entry_Description; Description)
                        {
                        }
                        column(Cust__Ledger_Entry__Document_No__; "Document No.")
                        {
                        }
                        column(Cust__Led_Entry___Entry_No__; ABS("Cust. Ledger Entry"."Amount to Apply"))
                        {
                        }
                        column(ABS__Remaining_Amount___Control1120036; ABS("Remaining Amount"))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120063; PrintCurrencyCode())
                        {
                        }
                        column(Cust__Ledger_Entry_Customer_No_; "Customer No.")
                        {
                        }
                        column(Cust__Ledger_Entry_Applies_to_ID; "Applies-to ID")
                        {
                        }
                        column(Cust__Ledger_Entry_DescriptionCaption; FIELDCAPTION(Description))
                        {
                        }
                        column(Cust__Ledger_Entry__External_Document_No__Caption; FIELDCAPTION("External Document No."))
                        {
                        }
                        column(Cust__Ledger_Entry__Posting_Date_Caption; Cust__Ledger_Entry__Posting_Date_CaptionLbl)
                        {
                        }
                        column(Cust__Ledger_Entry__Due_Date_Caption; Cust__Ledger_Entry__Due_Date_CaptionLbl)
                        {
                        }
                        column(ABS__Remaining_Amount___Control1120031Caption; ABS__Remaining_Amount___Control1120031CaptionLbl)
                        {
                        }
                        column(Cust__Ledger_Entry__Document_No__Caption; FIELDCAPTION("Document No."))
                        {
                        }
                        column(ReportCaption; ReportCaptionLbl)
                        {
                        }
                        column(ReportCaption_Control1120015; ReportCaption_Control1120015Lbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF "Payment Line"."Applies-to ID" = '' THEN
                                CurrReport.SKIP
                                ;
                            IF "Currency Code" = '' THEN
                                "Currency Code" := GLSetup."LCY Code";

                            WithdrawCounting := WithdrawCounting + 1;
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        PaymtManagt: Codeunit "Payment Management";
                        PaymtAddr: Record 10870;
                    begin
                        HeaderText1 := STRSUBSTNO(Text004, "Bank Account Name", "Bank Branch No.",
                            "Agency Code", "Bank Account No.", PostingDate);

                        IF PaymentAddressCodeOld <> "Payment Address Code" THEN BEGIN
                            WithdrawCounting := 0;
                            PaymentAddressCodeOld := "Payment Address Code";
                        END;

                        TotalWithdrawAmount += ABS(Amount);

                        IF "Payment Address Code" = '' THEN
                            FormatAddress.Customer(CustAddr, Customer)
                        ELSE
                            IF PaymtAddr.GET("Account Type"::Customer, "Account No.", "Payment Address Code") THEN
                                PaymentAddr(CustAddr, PaymtAddr);

                        WithdrawAmount := ABS(Amount);
                    end;

                    trigger OnPreDataItem()
                    begin
                        SETRANGE("No.", WithdrawNo);
                        SETRANGE("Account No.", Customer."No.");

                        TotalWithdrawAmount := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := Text001;
                        OutputNo += 1;
                    END;
                end;

                trigger OnPreDataItem()
                begin
                    LoopsNumber := ABS(CopiesNumber) + 1;
                    CopyText := '';
                    SETRANGE(Number, 1, LoopsNumber);

                    OutputNo := 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PaymtLine.RESET();
                PaymtLine.SETRANGE("No.", WithdrawNo);
                PaymtLine.SETRANGE("Account No.", "No.");
                IF NOT PaymtLine.FINDFIRST() THEN
                    CurrReport.SKIP();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NumberOfCopies; CopiesNumber)
                    {
                        Caption = 'Number of copies';
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        LabelDateCompta = 'Date de piéce';
        LabelCustomer_No_ = 'N° Client';
    }

    trigger OnPostReport()
    begin
        BankAccountBuffer.DELETEALL();
    end;

    trigger OnPreReport()
    var
        "--- LVarESKAPE ---": Integer;
        LUser: Record 2000000120;
    begin
        WithdrawNo := "Payment Lines1".GETFILTER("No.");
        IF WithdrawNo = '' THEN
            ERROR(Text000);

        CompanyInformation.GET();
        //FormatAddress.Company(CompanyAddr,CompanyInformation);
        GLSetup.GET();

        //  IF gestionMultiSoc.CodeSociétéEnCours<>'' THEN
        //   BEGIN
        //   CompanyNav.GET(gestionMultiSoc.CodeSociétéEnCours);
        //    CompanyNav.CALCFIELDS(Picture);

        //  END
        // ELSE
        // BEGIN
        CompanyInformation.CALCFIELDS(Picture);
        // END;

        // AD Le 06-01-2013
        LUser.SETRANGE("User Name", USERID);
        LUser.FINDFIRST();
        FooterLineContact := STRSUBSTNO(ESK001, LUser."Full Name");
    end;

    procedure PaymentAddr(var AddrArray: array[8] of Text[100]; PaymentAddress: Record "Payment Address")
    var
        FormatAddress: Codeunit "Format Address";
    begin
        FormatAddress.FormatAddr(
              AddrArray, PaymentAddress.Name, PaymentAddress."Name 2", PaymentAddress.Contact, PaymentAddress.Address, PaymentAddress."Address 2",
              PaymentAddress.City, PaymentAddress."Post Code", PaymentAddress.County, PaymentAddress."Country/Region Code");
    end;

    var
        CompanyInformation: Record 79;
        FormatAddress: Codeunit 365;
        CustAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        LoopsNumber: Integer;
        CopiesNumber: Integer;
        OutputNo: Integer;
        CopyText: Text[30];
        PaymentAddressCodeOld: Code[10];
        WithdrawAmount: Decimal;
        TotalWithdrawAmount: Decimal;
        WithdrawCounting: Decimal;
        GLSetup: Record 98;
        WithdrawNo: Code[20];
        HeaderText1: Text[250];
        PaymtHeader: Record 10865;
        PostingDate: Date;
        PaymtLine: Record 10866;
        Text000: Label 'You must specify a withdraw number.';
        Text001: Label 'COPY';
        Text003: Label 'Withdraw ';
        Text004: Label 'A withdraw on your bank account %1 (RIB : %2 %3 %4) has been done on %5.';
        HeaderText2: Label 'This withdraw is related to these invoices :';
        BankAccountBuffer: Record 10869;
        Text005: Label 'Page %1';
        Payment_Lines1___No__CaptionLbl: Label 'Withdraw No.';
        PaymtHeader__Bank_Account_No__CaptionLbl: Label 'Bank Account No.';
        PaymtHeader__Agency_Code_CaptionLbl: Label 'Agency Code';
        PaymtHeader__Bank_Branch_No__CaptionLbl: Label 'Bank Branch No.';
        CompanyInformation__VAT_Registration_No__CaptionLbl: Label 'VAT Registration No.';
        CompanyInformation__Fax_No__CaptionLbl: Label 'FAX No.';
        CompanyInformation__Phone_No__CaptionLbl: Label 'Phone No.';
        PrintCurrencyCodeCaptionLbl: Label 'Currency Code';
        Withdraw_Notice_AmountCaptionLbl: Label 'Withdraw Notice Amount';
        Cust__Ledger_Entry__Posting_Date_CaptionLbl: Label 'Posting Date';
        Cust__Ledger_Entry__Due_Date_CaptionLbl: Label 'Due Date';
        ABS__Remaining_Amount___Control1120031CaptionLbl: Label 'Amount';
        ReportCaptionLbl: Label 'Report';
        ReportCaption_Control1120015Lbl: Label 'Report';
        /*    gestionMultiSoc: Codeunit "60021";
           CompanyNav: Record "60030"; */
        ESK001: Label 'Votre contact : %1.';
        FooterLineContact: Text[100];

    procedure PrintCurrencyCode(): Code[10]
    begin
        IF "Payment Lines1"."Currency Code" = '' THEN
            EXIT(GLSetup."LCY Code");

        EXIT("Payment Lines1"."Currency Code");
    end;
}

