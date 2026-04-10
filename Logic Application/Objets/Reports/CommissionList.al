report 50021 "Commission List"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Commission List.rdlc';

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
            column(FiltreVendeur; "Salesperson/Purchaser".GETFILTERS)
            {
            }
            dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
            {
                PrintOnlyIfDetail = true;
                RequestFilterFields = "Code", "Date Filter";
                column(SalespersonCode; "Salesperson/Purchaser".Code)
                {
                }
                column(SalespersonName; "Salesperson/Purchaser".Name)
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
                column(SalespersonCodeCptn_SalesInvHdr; "Sales Invoice Header".FIELDCAPTION("Salesperson Code"))
                {
                }
                dataitem("Sales Invoice Header"; "Sales Invoice Header")
                {
                    DataItemLink = "Salesperson Code" = FIELD(Code);
                    DataItemTableView = SORTING("No.")
                                        ORDER(Ascending);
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
                    column(Amt2Cptn_SalesInvHdr; Amount2CaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        LInvLine: Record "Sales Invoice Line";
                    begin
                        Amount2 := 0;
                        LInvLine.SETRANGE("Document No.", "Sales Invoice Header"."No.");
                        REPEAT
                            Amount2 += LInvLine.Amount * (LInvLine."Sales Commission" / 100);
                        UNTIL LInvLine.NEXT() = 0;

                        IF Amount2 = 0 THEN
                            CurrReport.SKIP();
                    end;

                    trigger OnPreDataItem()
                    begin
                        "Sales Invoice Header".SETFILTER("Posting Date", "Salesperson/Purchaser".GETFILTER("Date Filter"));
                    end;
                }
                dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
                {
                    DataItemLink = "Salesperson Code" = FIELD(Code);
                    DataItemTableView = SORTING("No.")
                                        ORDER(Ascending);
                    column(No_SalesCreHdr; "No.")
                    {
                    }
                    column(CustNo_SalesCreHdr; "Sales Cr.Memo Header"."Sell-to Customer No.")
                    {
                    }
                    column(CustName_SalesCreHdr; "Sales Cr.Memo Header"."Sell-to Customer Name")
                    {
                    }
                    column(Amt_SalesCreHdr; "Sales Cr.Memo Header".Amount)
                    {
                    }
                    column(Amt2_SalesCreHdr; Amount2)
                    {
                    }
                    column(Amt2Cptn_SalesCreHdr; Amount2CaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        LCredLine: Record "Sales Cr.Memo Line";
                    begin
                        Amount2 := 0;
                        LCredLine.SETRANGE("Document No.", "Sales Cr.Memo Header"."No.");
                        REPEAT
                            Amount2 += (LCredLine.Amount * -1) * (LCredLine."Sales Commission" / 100);
                        UNTIL LCredLine.NEXT() = 0;

                        IF Amount2 = 0 THEN
                            CurrReport.SKIP();
                    end;

                    trigger OnPreDataItem()
                    begin
                        "Sales Cr.Memo Header".SETFILTER("Posting Date", "Salesperson/Purchaser".GETFILTER("Date Filter"));
                    end;
                }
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

