report 50039 "Remittance ESK" //10867
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Remittance.rdlc';
    Caption = 'Remittance';

    dataset
    {
        dataitem("Payment Lines1"; "Payment Line")
        {
            DataItemTableView = sorting("No.", "Line No.");
            MaxIteration = 1;
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Payment lines';

            column(LogoNAvi; CompanyInformation.Picture)
            {
            }
            column(Payment_Lines1_No_; "No.")
            {
            }
            column(Payment_Lines1_Line_No_; "Line No.")
            {
            }
            dataitem(CopyLoop; "Integer")
            {
                DataItemTableView = sorting(Number);
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = sorting(Number) where(Number = const(1));
                    column(Operation; Operation)
                    {
                    }
                    column(PaymtHeader__No__; PaymtHeader."No.")
                    {
                    }

                    column(STRSUBSTNO_Text001_CopyText_; STRSUBSTNO(Text001, CopyText))
                    {
                    }
                    column(STRSUBSTNO_Text003____1__CopyText_; StrSubstNo(Text003Lbl + ' %1', CopyText))
                    {
                    }
                    column(CompanyAddr_1_; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr_2_; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr_3_; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr_4_; CompanyAddr[4])
                    {
                    }
                    column(CompanyAddr_5_; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr_6_; CompanyAddr[6])
                    {
                    }
                    column(CompanyInformation__Phone_No__; CompanyInformation."Phone No.")
                    {
                    }
                    column(CompanyInformation__Fax_No__; CompanyInformation."Fax No.")
                    {
                    }
                    column(CompanyInformation__VAT_Registration_No__; CompanyInformation."VAT Registration No.")
                    {
                    }
                    column(FORMAT_PostingDate_0_4_; Format(PostingDate, 0, 4))
                    {
                    }
                    column(BankAccountAddr_4_; BankAccountAddr[4])
                    {
                    }
                    column(BankAccountAddr_5_; BankAccountAddr[5])
                    {
                    }
                    column(BankAccountAddr_6_; BankAccountAddr[6])
                    {
                    }
                    column(BankAccountAddr_7_; BankAccountAddr[7])
                    {
                    }
                    column(BankAccountAddr_3_; BankAccountAddr[3])
                    {
                    }
                    column(BankAccountAddr_2_; BankAccountAddr[2])
                    {
                    }
                    column(BankAccountAddr_1_; BankAccountAddr[1])
                    {
                    }
                    column(PrintCurrencyCode; PrintCurrencyCode())
                    {
                    }
                    column(PaymtHeader__Bank_Branch_No__; PaymtHeader."Bank Branch No.")
                    {
                    }
                    column(PaymtHeader__Agency_Code_; PaymtHeader."Agency Code")
                    {
                    }
                    column(PaymtHeader__Bank_Account_No__; PaymtHeader."Bank Account No.")
                    {
                    }

                    column(PaymtHeader__RIB_Key_; PaymtHeader."RIB Key")
                    {
                    }
                    column(PaymtHeader__National_Issuer_No__; PaymtHeader."National Issuer No.")
                    {
                    }

                    column(OutputNo; OutputNo)
                    {
                    }
                    // column(Text003; Text003Lbl)
                    // {
                    // }
                    // column(Text000; Text000Lbl)
                    // {
                    // }
                    column(PaymtHeader_IBAN; PaymtHeader.IBAN)
                    {
                    }
                    column(PaymtHeader__SWIFT_Code_; PaymtHeader."SWIFT Code")
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(PaymtHeader__No__Caption; PaymtHeader__No__CaptionLbl)
                    {
                    }
                    column(CompanyInformation__Phone_No__Caption; CompanyInformation__Phone_No__CaptionLbl)
                    {
                    }
                    column(CompanyInformation__Fax_No__Caption; CompanyInformation__Fax_No__CaptionLbl)
                    {
                    }
                    column(CompanyInformation__VAT_Registration_No__Caption; CompanyInformation__VAT_Registration_No__CaptionLbl)
                    {
                    }
                    column(PrintCurrencyCodeCaption; PrintCurrencyCodeCaptionLbl)
                    {
                    }
                    column(PaymtHeader__Bank_Branch_No__Caption; PaymtHeader__Bank_Branch_No__CaptionLbl)
                    {
                    }
                    column(PaymtHeader__Agency_Code_Caption; PaymtHeader__Agency_Code_CaptionLbl)
                    {
                    }
                    column(PaymtHeader__Bank_Account_No__Caption; PaymtHeader__Bank_Account_No__CaptionLbl)
                    {
                    }

                    column(PaymtHeader__RIB_Key_Caption; PaymtHeader__RIB_Key_CaptionLbl)
                    {
                    }
                    column(PaymtHeader__National_Issuer_No__Caption; PaymtHeader__National_Issuer_No__CaptionLbl)
                    {
                    }

                    column(PaymtHeader_IBANCaption; PaymtHeader_IBANCaptionLbl)
                    {
                    }
                    column(PaymtHeader__SWIFT_Code_Caption; PaymtHeader__SWIFT_Code_CaptionLbl)
                    {
                    }
                    column(MontantTotal; FORMAT(TotalENtete, 0, Formatdec))
                    {
                    }
                    dataitem("Payment Lines"; "Payment Line")
                    {
                        DataItemLink = "No." = field("No.");
                        DataItemLinkReference = "Payment Lines1";
                        DataItemTableView = sorting("No.", "Line No.");

                        column(ABS_Amount_; ABS(Amount))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }

                        column(PrintAmountInLCYCode; PrintAmountInLCYCode)
                        {
                        }
                        column(StatementAmount; StatementAmount)
                        {
                            AutoFormatExpression = ExtrCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120060; PrintCurrencyCode())
                        {
                        }
                        column(DraftAmount; DraftAmount)
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrintDraftCounting; PrintDraftCounting())
                        {
                        }

                        // column(Cust_Name; Cust.Name)
                        // {
                        // }
                        column(StatementAmount_Control1120031; StatementAmount)
                        {
                            AutoFormatExpression = ExtrCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120061; PrintCurrencyCode())
                        {
                        }
                        column(Payment_Line__Due_Date_; Format("Due Date"))
                        {
                        }
                        column(Payment_Line__No__; "No.")
                        {
                        }
                        column(Payment_Line__Account_No__; "Account No.")
                        {
                        }
                        column(Payment_Line__Drawee_Reference_; "Drawee Reference")
                        {
                        }
                        column(Payment_Line__Bank_Branch_No__; "Bank Branch No.")
                        {
                        }
                        column(Payment_Line__Agency_Code_; "Agency Code")
                        {
                        }
                        column(Payment_Line__Bank_Account_No__; "Bank Account No.")
                        {
                        }
                        column(Payment_Line__SWIFT_Code_; "SWIFT Code")
                        {
                        }
                        column(Payment_Line_IBAN; IBAN)
                        {
                        }
                        column(StatementAmount_Control1120036; StatementAmount)
                        {
                            AutoFormatExpression = ExtrCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120063; PrintCurrencyCode())
                        {
                        }
                        column(StatementAmount_Control1120039; StatementAmount)
                        {
                            AutoFormatExpression = ExtrCurrencyCode();
                            AutoFormatType = 1;
                        }
                        column(PrintCountingDelivery; PrintCountingDelivery())
                        {
                        }
                        column(PrintCurrencyCode_Control1120064; PrintCurrencyCode())
                        {
                        }
                        column(Payment_Line_Line_No_; "Line No.")
                        {
                        }
                        column(All_amounts_are_in_company_currencyCaption; All_amounts_are_in_company_currencyCaptionLbl)
                        {
                        }
                        column(Cust_NameCaption; Cust_NameCaptionLbl)
                        {
                        }
                        column(StatementAmount_Control1120031Caption; StatementAmount_Control1120031CaptionLbl)
                        {
                        }
                        column(Payment_Line__Drawee_Reference_Caption; FieldCaption("Drawee Reference"))
                        {
                        }
                        column(Payment_Line__No__Caption; Payment_Line__No__CaptionLbl)
                        {
                        }

                        column(FORMAT_PostingDate_0_4__Control1120034; FORMAT(PostingDate, 0, 4))
                        {
                        }
                        column(CompanyInformation_City; CompanyInformation.City)
                        {
                        }
                        column(Text004; Text004Lbl)
                        {
                        }
                        column(Text005; Text005Lbl)
                        {
                        }
                        column(Payment_Lines_No_; "No.")
                        {
                        }
                        column(Payment_Lines_Line_No_; "Line No.")
                        {
                        }


                        column(Payment_Line__Due_Date_Caption; Payment_Line__Due_Date_CaptionLbl)
                        {
                        }
                        column(Payment_Line__Bank_Branch_No__Caption; FieldCaption("Bank Branch No."))
                        {
                        }
                        column(Payment_Line__Agency_Code_Caption; FieldCaption("Agency Code"))
                        {
                        }

                        column(Payment_Lines__Account_No__Caption; FIELDCAPTION("Account No."))
                        {
                        }
                        column(Payment_Lines__Bank_Account_Name_Caption; Payment_Lines__Bank_Account_Name_CaptionLbl)
                        {
                        }
                        column(ABS_Amount__Control1120031Caption; ABS_Amount__Control1120031CaptionLbl)
                        {
                        }

                        column(Bank_AccountCaption; Bank_AccountCaptionLbl)
                        {
                        }
                        column(Payment_Lines__SWIFT_Code_Caption; Payment_Lines__SWIFT_Code_CaptionLbl)
                        {
                        }
                        column(Payment_Lines_IBANCaption; Payment_Lines_IBANCaptionLbl)
                        {
                        }
                        column(ReportCaption; ReportCaptionLbl)
                        {
                        }

                        column(ReportCaption_Control1120015; ReportCaption_Control1120015Lbl)
                        {
                        }
                        column(TotalCaption; TotalCaptionLbl)
                        {
                        }

                        column(Done_at__Caption; Done_at__CaptionLbl)
                        {
                        }
                        column(On__Caption; On__CaptionLbl)
                        {
                        }
                        column(Signature__Caption; Signature__CaptionLbl)
                        {
                        }
                        column(AppliestoID_PaymentLines; "Payment Lines"."Applies-to ID")
                        {
                        }
                        column(NodeLigneremise; NoLigne)
                        {
                        }
                        column(FourSansLettrageLineNo; "Line No.")
                        {
                        }
                        column(FourSansLettrageAccountNo; "Account No.")
                        {
                        }
                        column(FourSansLettrageDueDate; FORMAT("Due Date"))
                        {
                        }
                        column(FourSansLettrageAmountLCY; FORMAT(ABS("Amount (LCY)"), 0, Formatdec))
                        {
                        }
                        column(FourSansLettrageAmount_dec; "Amount (LCY)")
                        {
                        }
                        column(FourSansLettrageIBAN; IBAN)
                        {
                        }
                        column(FourSansLettrageSWIFTCode; "SWIFT Code")
                        {
                        }
                        column(FourSansLettrageNomFournisseur; client.Name)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF client.GET("Account No.") THEN;
                            NoLigne := NoLigne + 1;
                            DraftAmount := ABS(Amount);
                            DraftCounting := 1;
                        end;

                        trigger OnPreDataItem()
                        begin
                            Clear(StatementAmount);
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then begin
                        CopyText := Text006;
                        OutputNo := OutputNo + 1;
                    end;
                    NoLigne := 0;
                end;

                trigger OnPreDataItem()
                begin
                    OutputNo := 1;
                    LoopsNumber := Abs(CopiesNumber) + 1;
                    CopyText := '';
                    SetRange(Number, 1, LoopsNumber);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PaymtHeader.Get("No.");
                PaymtHeader.CALCFIELDS(Amount);
                TotalENtete := ABS(PaymtHeader.Amount);

                PostingDate := PaymtHeader."Posting Date";
                PaymentBankAcc(BankAccountAddr, PaymtHeader);

                PaymtHeader.CalcFields("No. of Lines");
                // CountStatement := PaymtHeader."No. of Lines";

                // PaymtHeader.TestField("Account Type", PaymtHeader."Account Type"::"Bank Account");

                // FormatAddress.FormatAddr(
                //   BankAccAddr, PaymtHeader."Bank Name", PaymtHeader."Bank Name 2", '', PaymtHeader."Bank Address", PaymtHeader."Bank Address 2",
                //   PaymtHeader."Bank City", PaymtHeader."Bank Post Code", '', '');
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get();
                FormatAddress.Company(CompanyAddr, CompanyInformation);
                SETRANGE("No.", TransfertNo);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(CopiesNumber; CopiesNumber)
                    {
                        ApplicationArea = Basic, Suite;
                        Caption = 'Number of Copies';
                        ToolTip = 'Specifies the number of copies to print.';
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
    }

    trigger OnPreReport()
    BEGIN
        TransfertNo := "Payment Lines1".GETFILTER("No.");
        IF TransfertNo = '' THEN
            ERROR(Text000);

        CompanyInformation.GET();
        FormatAddress.Company(CompanyAddr, CompanyInformation);
        /* IF gestionMultiSoc.CodeSociétéEnCours <> '' THEN BEGIN
            CompanyNav.GET(gestionMultiSoc.CodeSociétéEnCours);
            CompanyNav.CALCFIELDS(Picture); */
        // END
        // ELSE BEGIN
        CompanyInformation.CALCFIELDS(Picture);
        // END;
    END;

    var
        CompanyInformation: Record "Company Information";
        Vendor: Record Vendor;
        FormatAddress: Codeunit "Format Address";
        BankAccountAddr: ARRAY[8] OF Text[50];
        CompanyAddr: array[8] of Text[100];
        LoopsNumber: Integer;
        CopiesNumber: Integer;
        CopyText: Text[30];
        DraftAmount: Decimal;
        DraftCounting: Decimal;
        GLSetup: Record "General Ledger Setup";
        TransfertNo: Code[20];
        PaymtHeader: Record "Payment Header";
        PostingDate: Date;
        Text000: Label 'You must specify a transfer number.', comment = 'Vous devez spécifier un numéro de virement.';
        Text002: Label 'Vendor %1 does not exist.', comment = 'Le fournisseur %1 n''existe pas.';
        Text006: Label 'COPY', comment = 'COPIE';
        Text001: Label 'Draft Recapitulation %1', comment = 'Récapitulatif de remise %1';
        PaymtManagt: Codeunit "Payment Management";
        OutputNo: Integer;
        Text007: Label 'Page %1', comment = 'Page %1';
        PaymtHeader__No__CaptionLbl: Label 'Draft No.', comment = 'Nø remise';
        CompanyInformation__Phone_No__CaptionLbl: Label 'Phone No.', comment = 'N° téléphone';
        CompanyInformation__Fax_No__CaptionLbl: Label 'Fax No.', comment = 'N° téléphone';
        CompanyInformation__VAT_Registration_No__CaptionLbl: Label 'VAT Registration No.', comment = 'N° identif. intracomm.';
        PrintCurrencyCodeCaptionLbl: Label 'Currency Code', Comment = 'Code devise';
        PaymtHeader__Bank_Branch_No__CaptionLbl: Label 'Bank Branch No.', comment = 'Code établissement';
        PaymtHeader__Agency_Code_CaptionLbl: Label 'Agency Code', comment = 'Code agence';
        PaymtHeader__Bank_Account_No__CaptionLbl: Label 'Bank Account No.', comment = 'N° compte bancaire';
        PaymtHeader__RIB_Key_CaptionLbl: Label 'RIB Key', comment = 'Clé RIB';
        PaymtHeader__National_Issuer_No__CaptionLbl: Label 'National Issuer No.', comment = 'N° émetteur national';
        PaymtHeader_IBANCaptionLbl: Label 'IBAN', Locked = true;
        PaymtHeader__SWIFT_Code_CaptionLbl: Label 'SWIFT Code';

        Text004Lbl: Label '" DRAFT"', comment = 'REMISE';
        Text005Lbl: Label '" DRAFTS"', comment = 'REMISES';
        Vendor_NameCaptionLbl: Label 'Name', comment = 'Nom';
        Payment_Lines__Bank_Account_Name_CaptionLbl: Label 'Bank Account Name', comment = 'Nom compte bancaire';
        ABS_Amount__Control1120031CaptionLbl: Label 'Amount', comment = 'Montant';
        Bank_AccountCaptionLbl: Label 'Bank Account', comment = 'Compte bancaire';
        Payment_Lines__SWIFT_Code_CaptionLbl: Label 'Swift Code', comment = 'Code SWIFT';
        Payment_Lines_IBANCaptionLbl: Label 'IBAN', comment = 'N° compte international (IBAN)';
        ReportCaptionLbl: Label 'Report';
        ReportCaption_Control1120015Lbl: Label 'Report';
        TotalCaptionLbl: Label 'Total';
        Done_at__CaptionLbl: Label 'Done at :', comment = 'Fait … :';
        On__CaptionLbl: Label 'On :', comment = 'Le :';
        Signature__CaptionLbl: label 'Signature :', comment = 'Signature :';
        TotalENtete: Decimal;
        client: Record Customer;
        Formatdec: Label '<Precision,2:2><Standard Format,2>';
        NoLigne: Integer;
        // gestionMultiSoc: Codeunit 60021;
        // CompanyNav: Record 60030;




        Operation: Text[80];
        PrintAmountInLCYCode: Boolean;
        StatementAmount: Decimal;
        CountStatement: Integer;
        Text003Lbl: Label 'Remittance';
        Text000Lbl: Label 'COPY';

        All_amounts_are_in_company_currencyCaptionLbl: Label 'All amounts are in company currency';
        Cust_NameCaptionLbl: Label 'Name';
        StatementAmount_Control1120031CaptionLbl: Label 'Remaining Amount';
        Payment_Line__No__CaptionLbl: Label 'Document No.';
        Payment_Line__Due_Date_CaptionLbl: Label 'Due Date';
        Payment_Line_IBANCaptionLbl: Label 'IBAN', Locked = true;


        LabelDateecheance: Label 'Date d''échéance';
        LabelDateCompta: Label 'Date de comptabilisation';
        LabelNdeCompte: Label 'N° de compte';
        LabelMontant: Label 'Montant';
        LabelTotal: Label 'Total';
        LabelMontantFac: Label 'Montant du Document';
        LabelMontantLettrer: Label 'Montant Lettrage';
        LabelNom: Label 'Nom';
        LabelIBAN: Label 'IBAN';
        LabelSWIFT: Label 'Swift';
        LabelTypeDoc: Label 'Type Document';
        LabelNoDocument: Label 'N° de document';

    procedure ExtrCurrencyCode(): Code[10]
    begin
        if PrintAmountInLCYCode then
            exit('');

        exit("Payment Lines1"."Currency Code");
    end;

    procedure PrintCurrencyCode(): Code[10]
    begin
        if ("Payment Lines1"."Currency Code" = '') or PrintAmountInLCYCode then begin
            GLSetup.Get();
            exit(GLSetup."LCY Code");
        end;
        exit("Payment Lines1"."Currency Code");
    end;

    procedure PrintCountingDelivery(): Text[30]
    begin
        if CountStatement > 1 then
            exit(Format(CountStatement) + Text002);

        exit(Format(CountStatement) + Text001);
    end;

    procedure InitRequest(InitCopies: Integer; InitAmountInLCYCode: Boolean)
    begin
        CopiesNumber := InitCopies;
        PrintAmountInLCYCode := InitAmountInLCYCode;
    end;


    PROCEDURE PrintDraftCounting(): Text[30];
    BEGIN
        IF DraftCounting > 1 THEN
            EXIT(FORMAT(DraftCounting) + Text005Lbl);

        EXIT(FORMAT(DraftCounting) + Text004Lbl);
    END;

    PROCEDURE InitRequest(InitDraftNo: Code[20]; InitCopies: Integer);
    BEGIN
        TransfertNo := InitDraftNo;
        CopiesNumber := InitCopies;
    END;

    procedure PaymentBankAcc(var AddrArray: array[8] of Text[100]; BankAcc: Record "Payment Header")
    var
        FormatAddress: Codeunit "Format Address";
    begin
        FormatAddress.FormatAddr(
              AddrArray, BankAcc."Bank Name", BankAcc."Bank Name 2", BankAcc."Bank Contact", BankAcc."Bank Address", BankAcc."Bank Address 2",
              BankAcc."Bank City", BankAcc."Bank Post Code", BankAcc."Bank County", BankAcc."Bank Country/Region Code");
    end;
}

