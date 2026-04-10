tableextension 50423 "Production Order Logic" extends "Production Order" //5405
{
    fields
    {
        modify("Source No.")
        {
            trigger OnAfterValidate()
            begin
                // AD Le  18-02-2015
                "Variant Code" := '';
            end;
        }

        modify("Délai de production (SSAA)")
        {
            trigger OnAfterValidate()
            var
                "DélaiSemaine": Integer;
                "DélaiAnnée": Integer;
                "AnnéeEnCours": Integer;
                LSetup: Record "Manufacturing Setup";
            begin

                IF "Délai de production (SSAA)" = '' THEN
                    ERROR('Vous ne pouvez pas saisir un délai nul.');
                EVALUATE(DélaiSemaine, COPYSTR("Délai de production (SSAA)", 1, 2));
                EVALUATE(DélaiAnnée, COPYSTR("Délai de production (SSAA)", 3, 4));
                EVALUATE(AnnéeEnCours, COPYSTR(FORMAT(DATE2DMY(TODAY, 3)), 3, 4));

                IF DélaiAnnée = 0 THEN
                    DélaiAnnée := 2000;
                IF DélaiSemaine < 1 THEN
                    ERROR('le numéro de semaine n''est pas valide.');
                IF DélaiSemaine > 52 THEN
                    ERROR('le numéro de semaine n''est pas valide.');
                // <<<<< Avant  le  26/10/2000 >>>>>
                // IF ((DélaiSemaine - DATE2DWY(TODAY,2))<-1) AND (DélaiAnnée<=DATE2DMY(TODAY,3))THEN
                // <<<<< Maintenant >>>>>
                IF ((DélaiSemaine - DATE2DWY(TODAY, 2)) < -1) AND (((DélaiAnnée - AnnéeEnCours) < -1) OR ((DélaiAnnée - AnnéeEnCours) > 1)) THEN
                    ERROR('Le n° de semaine que vous saisissez est %1 alors que nous sommes dans la semaine %2', DélaiSemaine, DATE2DWY(TODAY, 2));

                // AD Le 18-12-2014 => SAVEBAG
                LSetup.GET();
                VALIDATE("Due Date", CALCDATE(LSetup."Délai Production -> échéance", DWY2DATE(2, DélaiSemaine, 2000 + DélaiAnnée)));
            end;
        }


        /*
        field(50040; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Description = 'AD Le 18-02-2015 => SAVEBAG -> OF - Utilisé pour imprimer un coloris en entête du bon d''atelier';
            TableRelation = IF ("Source Type" = CONST(Item)) "Item Variant".Code WHERE("Item No." = FIELD("Source No."));

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
                Item: Record Item;
            begin
                IF "Variant Code" <> '' THEN BEGIN
                    ItemVariant.GET("Source No.", "Variant Code");
                    Description := ItemVariant.Description;
                    "Description 2" := ItemVariant."Description 2";
                END ELSE BEGIN
                    Item.GET("Source No.");
                    Description := Item.Description;
                    "Description 2" := Item."Description 2";
                END;
            end;
        }
        */
    }

    procedure ActualiserOF()
    var
        LRpt: Report "Refresh Production Order";
        LProdHeader: Record "Production Order";
    begin
        SETRECFILTER;
        COMMIT();
        LRpt.SETTABLEVIEW(Rec);
        LRpt.USEREQUESTPAGE(FALSE);
        LRpt.InitializeRequest(1, TRUE, TRUE, TRUE, FALSE);
        LRpt.RUNMODAL;
    end;

    procedure AnnulerMES()
    begin
        TESTFIELD("Envoyé MES", TRUE);
        IF NOT CONFIRM(ESK001, FALSE) THEN
            EXIT;

        VALIDATE("Envoyé MES", FALSE);
        VALIDATE("Date Envoi MES", 0D);
        VALIDATE("Heure Envoi MES", 0T);
        MODIFY;
    end;

    var
        ESK001: Label 'Annuler le transfert MES ? (Vous devez annuler manuellement dans MES !)';
}

