page 50617 "Saisi Port Document vente"
{
    PageType = Document;
    SourceTable = "Sales Header";

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = all;
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = all;
                }
                field("Transport Sector Code"; Rec."Transport Sector Code")
                {
                    ApplicationArea = all;
                }
                field("Net Weight"; TotalSalesLine[1]."Net Weight")
                {
                    Caption = 'Net Weight';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Gross Weight"; TotalSalesLine[1]."Gross Weight")
                {
                    Caption = 'Gross Weight';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ApplicationArea = all;
                }
                field("True Weight"; Rec."True Weight")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        SalesLine: Record "Sales Line";
        TempSalesLine: Record "Sales Line" temporary;
    begin

        Rec.FILTERGROUP(2);
        Rec.SETRANGE("No.", Rec."No.");
        Rec.FILTERGROUP(0);


        SalesPost.GetSalesLines(Rec, TempSalesLine, 0);

        SalesPost.SumSalesLinesTemp(
          Rec, TempSalesLine, 0, TotalSalesLine[1], TotalSalesLineLCY[1],
          VATAmount[1], VATAmountText[1], ProfitLCY[1], ProfitPct[1], TotalAdjCostLCY[1]);
    end;

    trigger OnClosePage()
    var
        toSalesLine: Record "Sales Line";
        TEXT0001: Label 'Une ligne de port existe pour %1 euro, remplacer la ligne ?';
        OriginePort: Option Quote,"Order",Ship;
    begin
        // IF GestionTransporteur.GetLinePortCommande(Rec, toSalesLine) THEN BEGIN
        //     IF NOT CONFIRM(TEXT0001, FALSE, toSalesLine."Unit Price") THEN
        //         EXIT;
        // END;

        IF Rec."Document Type" = Rec."Document Type"::Order THEN
            OriginePort := OriginePort::Order
        ELSE
            OriginePort := OriginePort::Quote;

        // GestionTransporteur.InsertionLigneVente(Rec, OriginePort);
    end;

    var
        SalesPost: Codeunit "Sales-Post";
        TotalSalesLine: array[3] of Record "Sales Line";
        TotalSalesLineLCY: array[3] of Record "Sales Line";
        VATAmount: array[3] of Decimal;
        VATAmountText: array[3] of Text[30];
        ProfitLCY: array[3] of Decimal;
        TotalAdjCostLCY: array[3] of Decimal;
        ProfitPct: array[3] of Decimal;
}

