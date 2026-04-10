page 50001 "Nombre d'étiquette"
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
                field("Nombre d''étiquette"; IntGNombreétiquette)
                {
                    ApplicationArea = All;
                    Caption = 'Nombre d''étiquette';
                }
            }
        }
    }

    var
        IntGNombreétiquette: Integer;

    procedure GetNumber(): Integer
    begin
        EXIT(IntGNombreétiquette);
    end;
}
