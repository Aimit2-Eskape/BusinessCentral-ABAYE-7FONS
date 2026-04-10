pageextension 50013 "Item Ledger Entries" extends "Item Ledger Entries" //38
{
    layout
    {
        addafter("Cost Amount (Expected)")
        {
            field("Cout Unitaire"; CalcUnitCost())
            {
                ApplicationArea = All;
                DecimalPlaces = 2 : 6;
                ToolTip = 'Specifies the value of the CalcUnitCost() field.';
                Caption = 'Cout Unitaire';
            }
        }
        addafter("Cost Amount (Actual)")
        {
            field("Recept. Closed"; Rec."Recept. Closed")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Closed field.';
            }
        }
    }

    procedure CalcUnitCost(): Decimal;
    begin
        exit(Rec.CalcCoutUnitaire());
    end;

}