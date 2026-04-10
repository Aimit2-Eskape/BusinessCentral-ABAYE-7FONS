page 50008 "Date Limite"
{
    PageType = StandardDialog;
    Caption = 'INPUT';
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(DatGDateLimite; DatGDateLimite)
                {
                    ApplicationArea = All;
                    Caption = 'Date Limite :';
                }
            }
        }
    }

    var
        DatGDateLimite: date;

    procedure GetDate(): Date
    begin
        EXIT(DatGDateLimite);
    end;
}
