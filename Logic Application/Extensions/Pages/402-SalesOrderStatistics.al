pageextension 50095 "Sales Order Statistics" extends "Sales Order Statistics" //402
{
    layout
    {
        addafter("TotalSalesLine[1].""Unit Volume""")
        {
            field(GetNbRef; GetNbRef())
            {
                Caption = 'Nb References';
                Editable = false;
                ApplicationArea = All;
            }
        }
    }



    procedure GetNbRef(): Integer
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SETRANGE("Document Type", Rec."Document Type");
        SalesLine.SETRANGE("Document No.", Rec."No.");
        SalesLine.SETFILTER(Quantity, '>0');
        EXIT(SalesLine.COUNT);
    end;
}

