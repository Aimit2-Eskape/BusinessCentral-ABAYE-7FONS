report 50003 "Remittance LCR"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Remittance LCR.rdlc';
    Caption = 'Remittance';

    dataset
    {
        dataitem("Payment Lines1"; "Payment Line")
        {
            DataItemTableView = SORTING("No.", "Line No.");
            MaxIteration = 1;
            PrintOnlyIfDetail = true;
            column(LogoNAvi; CompanyInformation.Picture)
            {
            }
            column(Payment_Lines1_No_; "No.")
            {
            }
            column(Payment_Lines1_Line_No_; "Line No.")
            {
            }
            dataitem(CopyLoop; Integer)
            {
                DataItemTableView = SORTING(Number);
                dataitem(PageLoop; Integer)
                {
                    DataItemTableView = SORTING(Number)
                                        WHERE(Number = CONST(1));
                    column(PaymtHeader__No__; PaymtHeader."No.")
                    {
                    }
                    column(STRSUBSTNO_Text001_CopyText_; STRSUBSTNO(Text001, CopyText))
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
                    column(FORMAT_PostingDate_0_4_; FORMAT(PostingDate, 0, 4))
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
                        DataItemLink = "No." = FIELD("No.");
                        DataItemLinkReference = "Payment Lines1";
                        DataItemTableView = SORTING("No.", "Due Date");
                        column(ABS_Amount_; ABS(Amount))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120060; PrintCurrencyCode())
                        {
                        }
                        column(ExternalDocumentNo_PaymentLines; "Payment Lines"."External Document No.")
                        {
                        }
                        column(Payment_Lines__Bank_Branch_No__; "Bank Branch No.")
                        {
                        }
                        column(ABS_Amount__Control1120031; ABS(Amount))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(AppliestoDocType_PaymentLines; "Payment Lines"."Applies-to Doc. Type")
                        {
                        }
                        column(Payment_Lines__Bank_Account_Name_; "Bank Account Name")
                        {
                        }
                        column(Payment_Lines__Account_No__; "Account No.")
                        {
                        }
                        column(PrintCurrencyCode_Control1120061; PrintCurrencyCode())
                        {
                        }
                        column(Payment_Lines__Agency_Code_; "Agency Code")
                        {
                        }
                        column(Payment_Lines__Bank_Account_No__; "Bank Account No.")
                        {
                        }
                        column(Payment_Lines__SWIFT_Code_; "SWIFT Code")
                        {
                        }
                        column(Payment_Lines_IBAN; IBAN)
                        {
                        }
                        column(ABS_Amount__Control1120036; ABS(Amount))
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrintCurrencyCode_Control1120063; PrintCurrencyCode())
                        {
                        }
                        column(DraftAmount; DraftAmount)
                        {
                            AutoFormatExpression = "Currency Code";
                            AutoFormatType = 1;
                        }
                        column(PrintDraftCounting; PrintDraftCounting())
                        {
                            //  DecimalPlaces = 0 : 0;
                        }
                        column(PrintCurrencyCode_Control1120064; PrintCurrencyCode())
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
                        column(RefTirer; "Drawee Reference")
                        {
                        }
                        column(CpBanque; "Bank Account No.")
                        {
                        }
                        column(DueDate; FORMAT("Due Date"))
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            IF client.GET("Account No.") THEN;
                            NoLigne := NoLigne + 1;
                            DraftAmount := ABS(Amount);
                            DraftCounting := 1;
                        end;
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    IF Number > 1 THEN BEGIN
                        CopyText := Text006;
                        OutputNo := OutputNo + 1;
                    END;

                    NoLigne := 0;
                end;

                trigger OnPreDataItem()
                begin
                    OutputNo := 1;
                    LoopsNumber := ABS(CopiesNumber) + 1;
                    CopyText := '';
                    SETRANGE(Number, 1, LoopsNumber);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                PaymtHeader.GET("No.");
                PaymtHeader.CALCFIELDS(Amount);
                TotalENtete := ABS(PaymtHeader.Amount);

                PostingDate := PaymtHeader."Posting Date";

                PaymentBankAcc(BankAccountAddr, PaymtHeader);
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE("No.", TransfertNo);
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
                    field(CopiesNumber; CopiesNumber)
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
        LabelDateecheance = 'Date d''échèance';
        LabelDateCompta = 'Date de comptabilisation';
        LabelNdeCompte = 'N° de compte';
        LabelMontant = 'Montant';
        LabelTotal = 'Total';
        LabelMontantFac = 'Montant du Document';
        LabelMontantLettrer = 'Montant Lettrage';
        LabelNom = 'Nom';
        LabelIBAN = 'IBAN';
        LabelSWIFT = 'Swift';
        LabelTypeDoc = 'Type Document';
        LabelNoDocument = 'N° de document';
        LabelRefTire = 'Référence tiré';
        LabelCpBanque = 'Compte Bancaire';
        LabelDate = 'Date d''échéance';
    }

    trigger OnPreReport()
    begin
        TransfertNo := "Payment Lines1".GETFILTER("No.");
        IF TransfertNo = '' THEN
            ERROR(Text000);

        CompanyInformation.GET();
        FormatAddress.Company(CompanyAddr, CompanyInformation);
        // IF gestionMultiSoc.CodeSociétéEnCours <> '' THEN BEGIN
        //    CompanyNav.GET(gestionMultiSoc.CodeSociétéEnCours);
        //    CompanyNav.CALCFIELDS(Picture);
        // END
        // ELSE BEGIN
        CompanyInformation.CALCFIELDS(Picture);
        // END;
    end;

    var
        CompanyInformation: Record "Company Information";
        Vendor: Record Vendor;
        FormatAddress: Codeunit "Format Address";
        BankAccountAddr: array[8] of Text[50];
        CompanyAddr: array[8] of Text[50];
        LoopsNumber: Integer;
        CopiesNumber: Integer;
        CopyText: Text[30];
        DraftAmount: Decimal;
        DraftCounting: Decimal;
        GLSetup: Record "General Ledger Setup";
        TransfertNo: Code[20];
        PaymtHeader: Record "Payment Header";
        PostingDate: Date;
        Text000: Label 'You must specify a transfer number.';
        Text002: Label 'Vendor %1 does not exist.';
        Text006: Label 'COPY';
        Text001: Label 'Draft Recapitulation %1';
        PaymtManagt: Codeunit "Payment Management";
        OutputNo: Integer;
        Text007: Label 'Page %1';
        PaymtHeader__No__CaptionLbl: Label 'Draft No.';
        CompanyInformation__Phone_No__CaptionLbl: Label 'Phone No.';
        CompanyInformation__Fax_No__CaptionLbl: Label 'Fax No.';
        CompanyInformation__VAT_Registration_No__CaptionLbl: Label 'VAT Registration No.';
        PrintCurrencyCodeCaptionLbl: Label 'Currency Code';
        PaymtHeader__Bank_Branch_No__CaptionLbl: Label 'Bank Branch No.';
        PaymtHeader__Agency_Code_CaptionLbl: Label 'Agency Code';
        PaymtHeader__Bank_Account_No__CaptionLbl: Label 'Bank Account No.';
        PaymtHeader__RIB_Key_CaptionLbl: Label 'RIB Key';
        PaymtHeader__National_Issuer_No__CaptionLbl: Label 'National Issuer No.';
        PaymtHeader_IBANCaptionLbl: Label 'IBAN', Comment = 'Loc={UniqueInNameSpace=T10865} ';
        PaymtHeader__SWIFT_Code_CaptionLbl: Label 'SWIFT Code';
        Text004Lbl: Label ' DRAFT';
        Text005Lbl: Label ' DRAFTS';
        Vendor_NameCaptionLbl: Label 'Name';
        Payment_Lines__Bank_Account_Name_CaptionLbl: Label 'Bank Account Name';
        ABS_Amount__Control1120031CaptionLbl: Label 'Amount';
        Bank_AccountCaptionLbl: Label 'Bank Account';
        Payment_Lines__SWIFT_Code_CaptionLbl: Label 'Swift Code';
        Payment_Lines_IBANCaptionLbl: Label 'IBAN', Comment = 'Loc={UniqueInNameSpace=T10865} ';
        ReportCaptionLbl: Label 'Report';
        ReportCaption_Control1120015Lbl: Label 'Report';
        TotalCaptionLbl: Label 'Total';
        Done_at__CaptionLbl: Label 'Done at :';
        On__CaptionLbl: Label 'On :';
        Signature__CaptionLbl: Label 'Signature :';
        TotalENtete: Decimal;
        client: Record Customer;
        Formatdec: Label '<Precision,2:2><Standard Format,2>';
        NoLigne: Integer;
    /*     gestionMultiSoc: Codeunit 60021;
        CompanyNav: Record "NAViNégoce : Company"; */

    procedure PrintDraftCounting(): Text[30]
    begin
        IF DraftCounting > 1 THEN
            EXIT(FORMAT(DraftCounting) + Text005Lbl);

        EXIT(FORMAT(DraftCounting) + Text004Lbl);
    end;

    procedure InitRequest(InitDraftNo: Code[20]; InitCopies: Integer)
    begin
        TransfertNo := InitDraftNo;
        CopiesNumber := InitCopies;
    end;

    procedure PrintCurrencyCode(): Code[10]
    begin
        IF "Payment Lines1"."Currency Code" = '' THEN BEGIN
            GLSetup.GET();
            EXIT(GLSetup."LCY Code");
        END;
        EXIT("Payment Lines1"."Currency Code");
    end;

    procedure PaymentBankAcc(var AddrArray: array[8] of Text[100]; BankAcc: Record "Payment Header")
    var
        FormatAddress: Codeunit "Format Address";
    begin
        FormatAddress.FormatAddr(
              AddrArray, BankAcc."Bank Name", BankAcc."Bank Name 2", BankAcc."Bank Contact", BankAcc."Bank Address", BankAcc."Bank Address 2",
              BankAcc."Bank City", BankAcc."Bank Post Code", BankAcc."Bank County", BankAcc."Bank Country/Region Code");
    end;
}

