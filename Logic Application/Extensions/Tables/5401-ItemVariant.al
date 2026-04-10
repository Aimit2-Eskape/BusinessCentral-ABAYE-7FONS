tableextension 50501 "Item Variant Logic" extends "Item Variant" //5401
{
    procedure GetInfoSKU(_pType: Code[10]): Decimal
    var
        LInfo: Record "Company Information";
        LSKU: Record "Stockkeeping Unit";
    begin
        // AD Le 18-12-2014
        // Chargement du magasin principal
        LInfo.Get();

        // Chargement du SKU
        if not LSKU.Get(LInfo."Location Code", "Item No.", Code) then exit(0);

        case _pType of
            'COUT':
                exit(LSKU."Unit Cost");
            'STOCK':
                begin
                    LSKU.CalcFields(Inventory);
                    exit(LSKU.Inventory);
                end;
        end;
    end;

    procedure GetDernierCoutAvecFrais(): Decimal
    var
        LItem: Record Item;
    begin
        // AD Le 18-12-2014
        LItem.Get("Item No.");
        exit(LItem.GetDernierCoutAvecFrais(Code, 0D));
    end;

    procedure "GetDernierCoutValidé"(): Boolean
    var
        LItem: Record Item;
    begin
        // AD Le 29-01-2015
        LItem.Get("Item No.");
        exit(LItem.GetDernierCoutValidé(Code));
    end;

    procedure GetQteDernierArrivage(): Decimal
    var
        LItem: Record Item;
    begin
        // AD Le 30-03-2015
        LItem.Get("Item No.");
        exit(LItem.GetQteDernierArrivage(Code, 0D));
    end;
}

