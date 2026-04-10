report 50022 "Articles Defectueux"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Articles Defectueux.rdlc';

    dataset
    {
        dataitem(Logo; Integer)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = CONST(1));
            column(CompanyInfoPicture; CompanyInfo.Picture)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReportPageNoCapt; CurrReportPageNoCaptLbl)
            {
            }
            column(FiltreHeader; "Value Entry".GETFILTERS)
            {
            }
            dataitem("Value Entry"; "Value Entry")
            {
                DataItemTableView = SORTING("Document No.")
                                    ORDER(Ascending)
                                    WHERE("Item Ledger Entry Type" = FILTER('Sale|Negative Adjmt.'),
                                          Defectueux = CONST(true),
                                          "Invoiced Quantity" = FILTER(<> 0));
                RequestFilterFields = "Posting Date", "Item No.";
                column(NoArticle; "Value Entry"."Item No.")
                {
                }
                column(Description; Descr)
                {
                }
                column(NoDocument; "Value Entry"."Document No.")
                {
                }
                column(DateCompta; FORMAT("Value Entry"."Posting Date"))
                {
                }
                column(QtyFact; "Value Entry"."Invoiced Quantity")
                {
                }
                column(MontantFact; "Value Entry"."Sales Amount (Actual)")
                {
                }

                trigger OnAfterGetRecord()
                var
                    LVariant: Record "Item Variant";
                    LItem: Record Item;
                    LLfac: Record "Sales Invoice Line";
                    LLavo: Record "Sales Cr.Memo Line";
                begin
                    CASE "Value Entry"."Document Type" OF
                        "Value Entry"."Document Type"::"Sales Invoice":
                            BEGIN
                                LLfac.GET("Value Entry"."Document No.", "Value Entry"."Document Line No.");
                                Descr := LLfac.Description + ' ' + LLfac."Description 2";
                            END;
                        "Value Entry"."Document Type"::"Sales Credit Memo":
                            BEGIN
                                LLavo.GET("Value Entry"."Document No.", "Value Entry"."Document Line No.");
                                Descr := LLavo.Description + ' ' + LLavo."Description 2";
                            END;
                        ELSE
                            IF LVariant.GET("Value Entry"."Item No.", "Variant Code") THEN
                                Descr := LVariant.Description + ' ' + LVariant."Description 2"
                            ELSE BEGIN
                                LItem.GET("Value Entry"."Item No.");
                                Descr := LItem.Description + ' ' + LItem."Description 2"
                            END;
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                CLEAR(CompanyInfo.Picture);
                CompanyInfo.GET();
                CompanyInfo.CALCFIELDS(Picture);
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
        CompanyInfo: Record "Company Information";
        CurrReportPageNoCaptLbl: Label 'Page';
        Amount2CaptionLbl: Label 'Comm.';
        Item___ListCaptionLbl: Label 'Customer - List';
        Descr: Text;
}

