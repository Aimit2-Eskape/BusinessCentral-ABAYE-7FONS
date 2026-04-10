tableextension 50533 "Packing List EDI" extends "Packing List EDI" //50633
{

    fields
    {
        modify("Quantité Dans le colis")
        {
            trigger OnAfterValidate()
            begin
                CalculPoids;
            end;
        }
    }
    trigger OnInsert()
    begin
        CalculPoids;
    end;

    trigger OnModify()
    begin
        CalculPoids;
    end;

    var
        Esk001: Label 'Impossible le bl est validé !';

    procedure DupliquerLigne()
    var
        LLigneTmp: Record "Packing List EDI";
        LShipLine: Record "Warehouse Shipment Line";
        LNumLigne: Integer;
        "quantité_tmp": Decimal;
    begin

        //calcul quantité saisi
        LLigneTmp.SETRANGE("N° expedition magasin", "N° expedition magasin");
        LLigneTmp.SETRANGE("N° Ligne B.P.", "N° Ligne B.P.");
        LLigneTmp.CALCSUMS("Quantité Dans le colis");

        LShipLine.GET("N° expedition magasin", "N° Ligne B.P.");

        quantité_tmp := LShipLine."Qty. to Ship" - LLigneTmp."Quantité Dans le colis";


        CLEAR(LLigneTmp);
        LLigneTmp := Rec;

        IF LLigneTmp.FIND('>') THEN
            LNumLigne := (LLigneTmp."N° Ligne" - "N° Ligne") / 2
        ELSE
            LNumLigne := 10000;

        LNumLigne := ROUND(LNumLigne, 1, '=');

        LLigneTmp := Rec;
        LLigneTmp."N° Ligne" := LLigneTmp."N° Ligne" + LNumLigne;
        LLigneTmp."Quantité Dans le colis" := quantité_tmp;
        LLigneTmp."Numero de Colis" := '';

        LLigneTmp.INSERT;
    end;

    procedure CalculPoids()
    begin

        "Line Weight" := "Quantité Dans le colis" * "Unit Weight";
    end;
}

