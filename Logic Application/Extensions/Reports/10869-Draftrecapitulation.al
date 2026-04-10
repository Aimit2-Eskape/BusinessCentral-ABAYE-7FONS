reportextension 50020 "Draft recapitulation" extends "Draft recapitulation"//10869
{

    RDLCLayout = 'Extensions\Reports\RDLC\Draft recapitulation.rdlc';
    dataset
    {
        modify("Payment Lines1")
        {
            trigger OnAfterAfterGetRecord()
            begin
                PaymtHeader.CALCFIELDS(Amount);
                TotalENtete := PaymtHeader.Amount;
            end;
        }
        add(PageLoop)
        {
            column(MontantTotal; FORMAT(TotalENtete, 0, '<Precision,2:2><Standard Format,2>'))
            { }
        }
        add("Payment Lines")
        {
            Column(AppliestoID_PaymentLines; "Payment Lines"."Applies-to ID") { }

            Column(Payment_Lines__Due_date; FORMAT("Due Date"))
            { }
        }
        addlast("Payment Lines")
        {
            DataItem(VendorLedgerEntry; "Vendor Ledger Entry")
            {

                DataItemTableView = SORTING("Vendor No.", "Applies-to ID")
                                 WHERE("Applies-to ID" = FILTER(<> ''));
                CalcFields = "Remaining Amount";
                DataItemLink = "Vendor No." = FIELD("Account No."),
                            "Applies-to ID" = FIELD("Applies-to ID");

                Column(PaiementNumeroDeDocument; "Payment Lines"."No.") { }

                Column(PaiementNoLigne; "Payment Lines"."Line No.") { }
                //Column(Vendor_NameCaption; Vendor_NameCaptionLbl) {}

                //Column(Vendor_Name; Vendor.Name) {}

                Column(PaiementID; "Payment Lines"."Applies-to ID") { }

                Column(PaiementNoCompte; "Payment Lines"."Account No.") { }

                Column(EcritureNoFournisseur; "Vendor No.") { }

                Column(EcritureID; "Applies-to ID") { }

                Column(EcritureDateCompta; FORMAT("Posting Date")) { }

                Column(EcritureDateEch; FORMAT("Due Date")) { }

                Column(EcritureTypeDocument; "Document Type") { }

                Column(EcritureNoDocument; "Document No.") { }

                Column(EcritureMontantInitial; FORMAT("Remaining Amount", 0, '<Precision,2:2><Standard Format,2>')) { }

                Column(EcritureMontantApaye; FORMAT("Amount to Apply", 0, '<Precision,2:2><Standard Format,2>')) { }
            }
            DataItem(PaimentSansLettrage; "Payment Line")
            {
                DataItemTableView = SORTING("No.", "Line No.")
                                 WHERE("Applies-to ID" = FILTER(''));


                DataItemLink = "No." = FIELD("No."),
                            "Line No." = FIELD("Line No.");

                Column(FourSansLettrageLineNo; "Line No.") { }

                Column(FourSansLettrageAccountNo; "Account No.") { }


                Column(FourSansLettrageDueDate; FORMAT("Due Date")) { }

                Column(FourSansLettrageAmountLCY; FORMAT(PaimentSansLettrage."Amount (LCY)", 0, '<Precision,2:2><Standard Format,2>')) { }

                Column(FourSansLettrageAmount_dec; PaimentSansLettrage."Amount (LCY)") { }

                Column(FourSansLettrageIBAN; PaimentSansLettrage.IBAN) { }

                Column(FourSansLettrageSWIFTCode; PaimentSansLettrage."SWIFT Code") { }


                Column(FourSansLettrageNomFournisseur; FourSansLettrage.Name) { }
                trigger OnAfterGetRecord()
                BEGIN
                    IF FourSansLettrage.GET(PaimentSansLettrage."Account No.") THEN;
                END;
            }
        }
    }
    LABELS
    {
        LabelDateecheance = 'Date d''échéance';
        LabelDateCompta = 'Date de comptabilisation';
        LabelNdeCompte = 'Nø de compte';
        LabelMontant = 'Montant';
        LabelTotal = 'Total';
        LabelMontantFac = 'Montant du Document';
        LabelMontantLettrer = 'Montant Lettrage';
        LabelNom = 'Nom';
        LabelIBAN = 'IBAN';
        LabelSWIFT = 'Swift';
        LabelTypeDoc = 'Type Document';
        LabelNoDocument = 'Nø de document';
    }

    var
        PaymtHeader: Record "Payment Header";
        TotalENtete: Decimal;
        FourSansLettrage: Record 23;
        LabelDateecheance: Label 'Date d''échéance';
        LabelDateCompta: Label 'Date de comptabilisation';

        LabelNdeCompte: Label 'Nø de compte';
        LabelMontant: Label 'Montant';
        LabelTotal: Label 'Total';
        LabelMontantFac: Label 'Montant du Document';
        LabelMontantLettrer: Label 'Montant Lettrage';

        LabelNom: Label 'Nom';
        LabelIBAN: Label 'IBAN';
        LabelSWIFT: Label 'Swift';
        LabelTypeDoc: Label 'Type Document';
        LabelNoDocument: Label 'Nø de document';

    // gestionMultiSoc : Codeunit 60021;
    //  CompanyNav : Record 60030;

}