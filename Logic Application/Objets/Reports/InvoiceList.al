report 50020 "Invoice List"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Invoice List.rdlc';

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
            dataitem("Sales Invoice Header"; "Sales Invoice Header")
            {
                RequestFilterFields = "No.", "Posting Date", "Salesperson Code";
                column(No_SalesInvHdr; "No.")
                {
                }
                column(CustNo_SalesInvHdr; "Sales Invoice Header"."Sell-to Customer No.")
                {
                }
                column(CustName_SalesInvHdr; "Sales Invoice Header"."Sell-to Customer Name")
                {
                }
                column(Amt_SalesInvHdr; Amount)
                {
                }
                column(Amt2_SalesInvHdr; Amount2)
                {
                }
                column(SalespersonCode_SalesInvHdr; "Salesperson Code")
                {
                }
                column(SalespersonName; Salesperson.Name)
                {
                }
                column(CurrReportPageNoCapt; CurrReportPageNoCaptLbl)
                {
                }
                column(NoCptn_SalesInvHdr; "Sales Invoice Header".FIELDCAPTION("No."))
                {
                }
                column(CustNoCptn_SalesInvHdr; "Sales Invoice Header".FIELDCAPTION("Bill-to Customer No."))
                {
                }
                column(CustNameCptn_SalesInvHdr; "Sales Invoice Header".FIELDCAPTION("Bill-to Name"))
                {
                }
                column(AmtCptn_SalesInvHdr; "Sales Invoice Header".FIELDCAPTION(Amount))
                {
                }
                column(Amt2Cptn_SalesInvHdr; Amount2CaptionLbl)
                {
                }
                column(SalespersonCodeCptn_SalesInvHdr; "Sales Invoice Header".FIELDCAPTION("Salesperson Code"))
                {
                }

                trigger OnAfterGetRecord()
                var
                    LInvLine: Record "Sales Invoice Line";
                begin
                    CLEAR(Salesperson);
                    IF ("Salesperson Code" <> '') AND Salesperson.GET("Salesperson Code") THEN;

                    Amount2 := 0;
                    LInvLine.SETRANGE("Document No.", "Sales Invoice Header"."No.");
                    REPEAT
                        Amount2 += LInvLine.Amount * (LInvLine."Sales Commission" / 100);
                    UNTIL LInvLine.NEXT() = 0;

                    IF Amount2 = 0 THEN
                        CurrReport.SKIP();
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
        Salesperson: Record "Salesperson/Purchaser";
        Amount2: Decimal;
        Item___ListCaptionLbl: Label 'Customer - List';
}

