codeunit 50040 "Export ecommerce"
{

    trigger OnRun()
    begin
        Execution();
    end;

    var
        CheminExport: Text[1024];
        sep: Code[1];
        FichierExport: File;
        Ansi2ascii: Codeunit "ANSI  <->  ASCII";
        Window: Dialog;
        chr13: Char;
        chr10: Char;
        AFS: Codeunit AfsMgt;
        FichierExportInStr: InStream;
        FichierExportOutStr: OutStream;
        FichierExportTxtFileContent: Text;

    procedure Execution()
    begin
        // Repertoire d'export à mettre en place
        CheminExport := '\\192.168.3.206\public\navision';
        sep := ';';
        chr13 := 13;
        chr10 := 10;

        ExportFamily();
        ExportItem();
        MESSAGE('done');
    end;

    procedure ExportFamily()
    var
        NomFichier: Text[1024];
        CheminFichier: Text[1024];
        CheminFichierTmp: Text[1024];
        Ligne: Text[1024];
        ItemCategory: Record "Item Category";
        // ProductGroup: Record 5723;
        TempBlob: Codeunit "Temp Blob";
    begin

        // Affectation des variables
        NomFichier := 'Famille.csv';
        CheminFichier := CheminExport + '\' + NomFichier;
        CheminFichierTmp := CheminFichier + '_tmp';
        // Ouverture du fichier
        // Si fichier existe, on sort
        //IF FILE.EXISTS(CheminFichier) THEN EXIT;
        // IF FILE.EXISTS(CheminFichier) THEN FILE.ERASE(CheminFichier);
        IF AFS.FileExistsInAzure(CheminFichier) THEN AFS.DeleteFile(CheminFichier);
        // IF FILE.EXISTS(CheminFichierTmp) THEN FILE.ERASE(CheminFichierTmp);
        IF AFS.FileExistsInAzure(CheminFichierTmp) THEN AFS.DeleteFile(CheminFichierTmp);
        // FichierExport.TEXTMODE(TRUE);
        // FichierExport.WRITEMODE(TRUE);


        // FichierExport.CREATE(CheminFichierTmp);
        FichierExportTxtFileContent := '';

        // Gestion des en-têtes de colonnes
        WriteFamilyHeader();

        // Lecture des données

        // Code catégories

        CLEAR(ItemCategory);
        IF NOT ItemCategory.FINDSET() then EXIT;
        REPEAT
            WriteFamilyLine(ItemCategory, Ligne);
            // FichierExport.WRITE(Ligne);
            FichierExportTxtFileContent += Ligne;
        UNTIL ItemCategory.NEXT() = 0;


        /*CLEAR(ProductGroup);
        IF NOT ProductGroup.FINDSET() then EXIT;
        REPEAT
          WriteFamily2Line(ProductGroup, Ligne);
          FichierExport.WRITE(Ligne);
        UNTIL ProductGroup.NEXT() = 0;
        */

        // Fermeture du fichier
        // FichierExport.CLOSE;

        TempBlob.CreateOutStream(FichierExportOutStr);
        FichierExportOutStr.WriteText(FichierExportTxtFileContent);
        TempBlob.CreateInStream(FichierExportInStr);

        // RENAME(CheminFichierTmp, CheminFichier);
        AFS.CreateFile(CheminFichier, FichierExportInStr);
    end;

    procedure WriteFamilyHeader()
    var
        LChamp: array[1000] of Text[1024];
    begin
        LChamp[1] := 'Parent';
        LChamp[2] := 'Code';
        LChamp[3] := 'description';

        // FichierExport.WRITE(
        //     LChamp[1] + ';' +
        //     LChamp[2] + ';' +
        //     LChamp[3]
        // );
        FichierExportTxtFileContent += (
            LChamp[1] + ';' +
            LChamp[2] + ';' +
            LChamp[3]
        );
    end;

    procedure WriteFamilyLine(ItemCategory: Record "Item Category"; var pLigne: Text[1024])
    begin

        pLigne := '';
        pLigne += '' + sep;
        pLigne += ItemCategory.Code + sep;
        pLigne += Ansi2ascii.Ascii2Ansi(ItemCategory.Description) + sep;
    end;

    // procedure WriteFamily2Line(ProductGroup: Record 5723; var pLigne: Text[1024])
    // begin

    //     pLigne := '';
    //     pLigne += ProductGroup."Item Category Code" + sep;
    //     pLigne += ProductGroup.Code + sep;
    //     pLigne += Ansi2ascii.Ascii2Ansi(ProductGroup.Description) + sep;
    // end;

    procedure ExportItem()
    var
        LItem: Record Item;
        NomFichier: Text[1024];
        CheminFichier: Text[1024];
        CheminFichierTmp: Text[1024];
        Ligne: Text[1024];
        TempBlob: Codeunit "Temp Blob";
    begin
        /*
        // Initialisation du champ ...
        LItem.INIT();
        LItem.SETFILTER(Gencod,'<>%1', '');
        LItem.FINDSET();
        REPEAT
           LItem."Publiable site B2B" := TRUE;
           LITem.MODIFY();
        UNTIL LItem.NEXT() = 0;
        */


        // Affectation des variables
        NomFichier := 'Article.csv';
        CheminFichier := CheminExport + '\' + NomFichier;
        CheminFichierTmp := CheminFichier + '_tmp';

        // Ouverture du fichier
        // Si fichier existe, on sort
        //IF FILE.EXISTS(CheminFichier) THEN EXIT;
        // IF FILE.EXISTS(CheminFichier) THEN FILE.ERASE(CheminFichier);
        IF AFS.FileExistsInAzure(CheminFichier) THEN AFS.DeleteFile(CheminFichier);

        // IF FILE.EXISTS(CheminFichierTmp) THEN FILE.ERASE(CheminFichierTmp);
        IF AFS.FileExistsInAzure(CheminFichierTmp) THEN AFS.DeleteFile(CheminFichierTmp);

        // FichierExport.TEXTMODE(TRUE);
        // FichierExport.WRITEMODE(TRUE);

        // FichierExport.CREATE(CheminFichierTmp);
        FichierExportTxtFileContent := '';

        // Gestion des en-têtes
        WriteItemHeader();

        LItem.INIT();
        LItem.SETFILTER(GTIN, '<>%1', '');
        LItem.SETFILTER("Publiable site B2B", '%1', TRUE);
        LItem.FINDSET();

        REPEAT
            WriteItemLine(LItem, Ligne);
            // FichierExport.WRITE(Ligne);
            FichierExportTxtFileContent += Ligne;

        UNTIL LItem.NEXT() = 0;

        // Fermeture du fichier
        // FichierExport.CLOSE;
        // RENAME(CheminFichierTmp, CheminFichier);
        TempBlob.CreateOutStream(FichierExportOutStr);
        FichierExportOutStr.WriteText(FichierExportTxtFileContent);
        TempBlob.CreateInStream(FichierExportInStr);

        // RENAME(CheminFichierTmp, CheminFichier);
        AFS.CreateFile(CheminFichier, FichierExportInStr);
    end;

    procedure WriteItemHeader()
    var
        LChamp: array[1000] of Text[1024];
    begin
        LChamp[1] := 'Code';
        LChamp[2] := 'EAN13';
        LChamp[3] := 'Designation';
        LChamp[4] := 'Designation 2';
        LChamp[5] := 'Stock';
        LChamp[6] := 'Poids';
        LChamp[7] := 'Code Categorie';
        LChamp[8] := 'Sous Famille';
        LChamp[9] := 'Colisage';
        LChamp[10] := 'Cout unitaire';
        LChamp[11] := 'Code TVA';

        // FichierExport.WRITE(
        FichierExportTxtFileContent += (

            LChamp[1] + ';' +
            LChamp[2] + ';' +
            LChamp[3] + ';' +
            LChamp[4] + ';' +
            LChamp[5] + ';' +
            LChamp[6] + ';' +
            LChamp[7] + ';' +
            LChamp[8] + ';' +
            LChamp[9] + ';' +
            LChamp[10] + ';' +
            LChamp[11] + ';'
        );
    end;

    procedure WriteItemLine(pItem: Record Item; var pLigne: Text[1024])
    var
        txt_photos: Text[1024];
        ItemCategory: Record "Item Category";
    begin
        pItem.CALCFIELDS(Inventory);

        pLigne := '';
        pLigne += pItem."No." + sep;
        pLigne += pItem.GTIN + sep;
        pLigne += Ansi2ascii.Ascii2Ansi(pItem.Description) + sep;
        pLigne += Ansi2ascii.Ascii2Ansi(pItem."Description 2") + sep;
        pLigne += Ansi2ascii.Ascii2Ansi(FORMAT(pItem.Inventory)) + sep;
        pLigne += FORMAT(pItem."Gross Weight") + sep;
        pLigne += pItem."Item Category Code" + sep;
        //:IF ItemCategory.GET(pItem."Item Category Code") THEN
        // pLigne += ItemCategory.Description + sep
        //ELSE
        // pLigne +='';
        // pLigne += pItem."Product Group Code" + sep;
        pLigne += pItem."Item Category Code" + sep;
        pLigne += FORMAT(pItem."Sales multiple") + sep;
        pLigne += FORMAT(pItem."Unit Cost") + sep;
        pLigne += pItem."VAT Prod. Posting Group" + sep;
    end;

    procedure UpdateWindows(_pNoBarre: Integer; _pNb: Integer; _pTot: Integer)
    begin
        // IF ISSERVICETIER THEN
        //     EXIT;

        Window.UPDATE(_pNoBarre, ROUND((_pNb * 10000 / _pTot), 1));
    end;

    procedure RemoveBadChars(_param: Text[250]): Text[250]
    var
        Ch: Text[3];
        i: Integer;
    begin

        Ch[1] := 9;   // TAB
        Ch[2] := 10;  // LF
        Ch[3] := 13;  // CR
        FOR i := 1 TO STRLEN(_param) DO BEGIN
            IF (_param[i] = Ch[1]) OR (_param[i] = Ch[2]) OR (_param[i] = Ch[3]) THEN BEGIN
                _param[i] := ' ';
            END;
        END;

        EXIT(_param);
        //DELCHR(_param, '=', Ch));
    end;
}

