report 50066 "Ligne EDI"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Ligne EDI.rdlc';

    dataset
    {
        dataitem("Sales Line"; "Sales Line")
        {
            DataItemTableView = SORTING("Document Type", "Document No.", Type, "No.")
                                ORDER(Descending)
                                WHERE("Document Type" = CONST(Order),
                                      "EDI Line No." = FILTER(<> 0),
                                      Type = CONST(Item));
            RequestFilterFields = "No.", "Sell-to Customer No.", "Requested Delivery Date";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Item_TABLECAPTION__________ItemFilter; TABLECAPTION)
            {
            }
            column(CurrReportPageNoCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(NoDocument; "Sales Line"."Document No.")
            {
            }
            column(NoClient; "Sales Line"."Sell-to Customer No.")
            {
            }
            column(NoArticle; "Sales Line"."No.")
            {
            }
            column(CodeVariante; "Sales Line"."Variant Code")
            {
            }
            column(ArticleVariante; "Sales Line"."No." + '-' + "Sales Line"."Variant Code")
            {
            }
            column(Designation1; "Sales Line".Description)
            {
            }
            column(Designation2; "Sales Line"."Description 2")
            {
            }
            column(Quantite; "Sales Line"."Outstanding Quantity")
            {
            }
            column(AdresseLivraison; "Sales Header"."Ship-to Name")
            {
            }
            column(QtePrepa; QtePrepa)
            {
            }
            column(DateCde; FORMAT("Sales Header"."Order Date", 0, 0))
            {
            }
            column(DateLivr; FORMAT("Sales Header"."Requested Delivery Date", 0, 0))
            {
            }

            trigger OnAfterGetRecord()
            var
                LWhseLine: Record "Warehouse Shipment Line";
            begin
                "Sales Header".GET("Sales Line"."Document Type", "Sales Line"."Document No.");

                QtePrepa := 0;
                CLEAR(LWhseLine);
                LWhseLine.SETRANGE("Source Type", 37);
                LWhseLine.SETRANGE("Source Subtype", "Sales Header"."Document Type");
                LWhseLine.SETRANGE("Source No.", "Sales Header"."No.");
                LWhseLine.SETRANGE("Source Line No.", "Sales Line"."Line No.");
                IF LWhseLine.FINDFIRST() THEN
                    REPEAT
                        QtePrepa += LWhseLine."Qty. to Ship"
                    UNTIL LWhseLine.NEXT() = 0;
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
        "Sales Header": Record "Sales Header";
        Item___ListCaptionLbl: Label 'Customer - List';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        QtePrepa: Decimal;
}

