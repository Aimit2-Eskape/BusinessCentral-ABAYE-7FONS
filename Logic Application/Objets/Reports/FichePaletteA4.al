report 50026 "Fiche Palette A4"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Fiche Palette A4.rdlc';

    dataset
    {
        dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
        {
            column(NoArticle; "Purch. Rcpt. Line"."No.")
            {
            }
            column(DescArticle; "Purch. Rcpt. Line".Description)
            {
            }
            column(Desc2Article; "Purch. Rcpt. Line"."Description 2")
            {
            }
            column("QtyCommandée"; "Purch. Rcpt. Line".Quantity)
            {
            }
            column(LotCaption; LotCaption)
            {
            }
            column(DLUOCaption; DLUOCaption)
            {
            }
            column("QtyCdéCaption"; QtyCdéCaption)
            {
            }
            column(QtyRcptCaption; QtyRcptCaption)
            {
            }
            column(FournisseurCaption; FournisseurCaption)
            {
            }
            column(DateRcptCaption; DateRcptCaption)
            {
            }
            column("DateRéception"; FORMAT(recPurchReceiptHeader."Posting Date"))
            {
            }
            column(Fournisseur; recPurchaseHeader."Pay-to Name")
            {
            }
            dataitem("Item Ledger Entry"; "Item Ledger Entry")
            {
                DataItemLink = "Document No." = FIELD("Document No."),
                               "Document Line No." = FIELD("Line No.");
                column(NoLot; "Item Ledger Entry"."Lot No.")
                {
                }
                column(DLUO; FORMAT("Item Ledger Entry"."Expiration Date", 0, '<Day,2>/<Month,2>/<Year4>'))
                {
                }
                column("QtyRéceptionnée"; Quantity)
                {
                    DecimalPlaces = 0 : 5;
                }

                trigger OnAfterGetRecord()
                begin

                    recTracking.RESET();
                    recTracking.SETRANGE("Source ID", "Purch. Rcpt. Line"."Order No.");
                    recTracking.SETRANGE("Source Ref. No.", "Purch. Rcpt. Line"."Order Line No.");
                    recTracking.SETRANGE("Lot No.", "Item Ledger Entry"."Lot No.");
                    IF recTracking.FINDFIRST() THEN
                        Quantity := recTracking."Quantity (Base)";
                end;
            }

            trigger OnAfterGetRecord()
            begin
                recPurchaseHeader.GET(recPurchaseHeader."Document Type"::Order, "Purch. Rcpt. Line"."Order No.");

                Quantity := "Purch. Rcpt. Line".Quantity;

                recPurchReceiptHeader.GET("Document No.");
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        LotCaption: Label 'Lot :';
        DLUOCaption: Label 'DLUO :';
        "QtyCdéCaption": Label 'Quantité commandée :';
        QtyRcptCaption: Label 'Quantité Réceptionnée :';
        FournisseurCaption: Label 'Fournisseur :';
        DateRcptCaption: Label 'Date réception :';
        recPurchReceiptHeader: Record "Purch. Rcpt. Header";
        recTracking: Record "Tracking Specification";
        recPurchaseHeader: Record "Purchase Header";
        quantity: Decimal;
        datDLUO: Date;
}

