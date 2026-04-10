page 50620 "Séléction Bordreau"
{
    PageType = Worksheet;
    SourceTable = Integer;

    layout
    {
        area(content)
        {
            field("Montant Min. de la selection"; "select min")
            {
                Caption = 'Montant Min. de la selection';
                ApplicationArea = all;
            }
            field("Montant Max. de la selection"; "select max")
            {
                ApplicationArea = all;
            }
            field("Montant Min. de l'effet"; "effet min")
            {
                Caption = 'Montant Min. de l''effet';
                ApplicationArea = all;
            }
            field("Montant Max. de l'effet"; "effet max")
            {
                Caption = 'Montant Max. de l''effet';
                ApplicationArea = all;
            }
            field("Echeance Maximun"; "date ech")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        "date ech" := WORKDATE();
        "select max" := 999999;
        "effet max" := 999999;
    end;

    var
        "select min": Decimal;
        "select max": Decimal;
        "effet min": Decimal;
        "effet max": Decimal;
        "date ech": Date;

    procedure Recup_variable(var "_select min": Decimal; var "_select max": Decimal; var "_effet min": Decimal; var "_effet max": Decimal; var "_date ech": Date)
    begin
        "_select min" := "select min";
        "_select max" := "select max";
        "_effet min" := "effet min";
        "_effet max" := "effet max";
        "_date ech" := "date ech";
    end;
}

