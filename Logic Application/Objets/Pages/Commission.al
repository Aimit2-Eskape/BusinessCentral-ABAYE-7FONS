page 50017 "Commission"
{
    PageType = StandardDialog;
    Caption = 'Commission';
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Nouvelle Commission"; DecGNouvelleCommission)
                {
                    ApplicationArea = All;
                    Caption = 'Nouvelle Commission';
                }
            }
        }
    }

    var
        DecGNouvelleCommission: Decimal;

    procedure GetNouvelleCommission(): Decimal
    begin
        EXIT(DecGNouvelleCommission);
    end;
}
