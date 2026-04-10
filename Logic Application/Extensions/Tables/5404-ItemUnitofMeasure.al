tableextension 50522 "Item Unit of Measure Logic" extends "Item Unit of Measure" //5404
{
    procedure ModifArticle()
    var
        Item: Record Item;
    begin
        // ESKVN1.0 -> Mise a jour des infos de la fiche articles
        Item.Get("Item No.");
        if Code = Item."Base Unit of Measure" then begin
            Item."Gross Weight" := Weight;
            Item."Net Weight" := Weight;
            Item."Unit Volume" := Cubage;
            Item.Modify();
        end;
        // FIN ESKVN1.0 -> Mise a jour des infos de la fiche articles
    end;
}

