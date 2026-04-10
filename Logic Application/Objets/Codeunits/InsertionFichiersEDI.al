codeunit 50018 "Insertion Fichiers EDI"
{
    trigger OnRun()
    var
        CompanyInfo: Record "Company Information";
        FicEntete: Text[1024];
        FicLigne: Text[1024];
        FicAdr: Text[1024];
    begin
        CompanyInfo.GET();
        FicEntete := CompanyInfo."Import EDI Folder" + '\ENT_CDE.TXT';
        FicLigne := CompanyInfo."Import EDI Folder" + '\LIG_CDE.TXT';
        FicAdr := CompanyInfo."Import EDI Folder" + '\ADR_CDE.TXT';

        IF CduLAFS.FileExistsInAzure(FicEntete) THEN
            InsertHeader(FicEntete)
        ELSE BEGIN
            IF GUIALLOWED THEN
                MESSAGE(Text003, FicEntete);
        END;
        IF CduLAFS.FileExistsInAzure(FicLigne) THEN
            InsertLine(FicLigne);

        // AD Le 25-03-2013 => Gestion des adresses
        IF CduLAFS.FileExistsInAzure(FicAdr) THEN
            InsertAdr(FicAdr);
    end;

    var
        "CU-EDI": Codeunit "EDI Integration ORDERS";
        CduLAFS: Codeunit AfsMgt;

        Text001: Label 'No de document %1-%2 déja existant.';
        Text002: Label 'Ligne %3 du No de document %1-%2 déja existante.';
        Text003: Label 'Aucun fichier à intégrer !  (%1)';
        Text004: Label 'Adresse %3 du No de document %1-%2 déja existante.';

    local procedure InsertHeader(NomFic: Text[1024])
    var
        TabEnrg: array[20000, 50] of Text[1024];
        EdiHeader: Record "EDI Ordes Header__";
        EnteteEx: Record "EDI Ordes Header__";
        NbEnrg: Integer;
        j: Integer;
    begin

        CLEAR(TabEnrg);
        LoadFile(NomFic, TabEnrg, NbEnrg);

        FOR j := 1 TO NbEnrg DO BEGIN
            CLEAR(EdiHeader);
            EVALUATE(EdiHeader."EDI Document Type", 'ORDERS');
            EVALUATE(EdiHeader."EDI Document No", TabEnrg[j] [1]);

            // AD Le 07-06-2013 =>
            IF (STRPOS(EdiHeader."EDI Document No", 'ANN-') <> 0) OR
               (STRPOS(EdiHeader."EDI Document No", 'MOD-') <> 0) THEN BEGIN
                EdiHeader."EDI Document Type" := EdiHeader."EDI Document Type" + '-' + COPYSTR(EdiHeader."EDI Document No", 1, 3);
                EdiHeader."EDI Document No" := COPYSTR(EdiHeader."EDI Document No", 5);
            END;
            // FIN AD Le 07-06-2013

            EVALUATE(EdiHeader."EDI Document Date", TabEnrg[j] [2]);
            EVALUATE(EdiHeader."Sell-To Customer EDI Code", TabEnrg[j] [3]);
            EVALUATE(EdiHeader."Ship-To Customer EDI Code", TabEnrg[j] [4]);
            EVALUATE(EdiHeader."Delivery Date", TabEnrg[j] [5]);
            //EVALUATE(EdiHeader."Delivery instructions 1", TabEnrg[j][9]);
            //EVALUATE(EdiHeader."Delivery instructions 2", TabEnrg[j][10]);
            //EVALUATE(EdiHeader."Delivery instructions 3", TabEnrg[j][11]);
            //EVALUATE(EdiHeader."Delivery instructions 4", TabEnrg[j][12]);
            //EVALUATE(EdiHeader."Delivery instructions 5", TabEnrg[j][11]);
            //EVALUATE(EdiHeader."Delivery instructions 6", TabEnrg[j][12]);
            //EVALUATE(EdiHeader."Shipping Agent Code", TabEnrg[j][13]);
            //EVALUATE(EdiHeader."Shipping Agent Name", TabEnrg[j][14]);
            //EVALUATE(EdiHeader."Delivery Term 1", TabEnrg[j][17]);
            //EVALUATE(EdiHeader."Delivery Term 2", TabEnrg[j][18]);
            //EVALUATE(EdiHeader."Currency Code", TabEnrg[j][19]);

            //IF TabEnrg[j][21] = '' THEN TabEnrg[j][21] := '0';
            //EVALUATE(EdiHeader."Discount Amount", TabEnrg[j][21]);

            //IF TabEnrg[j][22] = '' THEN TabEnrg[j][22] := '0';
            //EVALUATE(EdiHeader."Discount %", TabEnrg[j][22]);

            //IF TabEnrg[j][24] = '' THEN TabEnrg[j][24] := '0';
            //EVALUATE(EdiHeader.Amount, TabEnrg[j][24]);

            EVALUATE(EdiHeader."Comment 1", TabEnrg[j] [7]);
            EVALUATE(EdiHeader."Comment 2", TabEnrg[j] [8]);
            EVALUATE(EdiHeader."Comment 3", TabEnrg[j] [9]);
            EVALUATE(EdiHeader."Comment 4", TabEnrg[j] [10]);
            //EVALUATE(EdiHeader."Comment 5", TabEnrg[j][11]);

            IF EnteteEx.GET(EdiHeader."EDI Document Type", EdiHeader."EDI Document No") THEN
                "CU-EDI".LogErr(EdiHeader."EDI Document Type", EdiHeader."EDI Document No", STRSUBSTNO(Text001,
                                EdiHeader."EDI Document Type", EdiHeader."EDI Document No"))
            ELSE
                EdiHeader.INSERT;
        END;
    end;

    local procedure InsertLine(NomFic: Text[1024])
    var
        TabEnrg: array[20000, 50] of Text[1024];
        EdiLine: Record "EDI Orders Line___";
        LigneEx: Record "EDI Orders Line___";
        NbEnrg: Integer;
        j: Integer;
    begin
        CLEAR(TabEnrg);
        LoadFile(NomFic, TabEnrg, NbEnrg);

        FOR j := 1 TO NbEnrg DO BEGIN
            CLEAR(EdiLine);
            EVALUATE(EdiLine."EDI Document Type", 'ORDERS');

            //EVALUATE(EdiLine."EDI Document Line No.", TabEnrg[j][2]);
            EVALUATE(EdiLine."EDI Document Line No.", FORMAT(j));

            EVALUATE(EdiLine."EDI Document No", TabEnrg[j] [1]);

            // AD Le 07-06-2013 =>
            IF (STRPOS(EdiLine."EDI Document No", 'ANN-') <> 0) OR
               (STRPOS(EdiLine."EDI Document No", 'MOD-') <> 0) THEN BEGIN
                EdiLine."EDI Document Type" := EdiLine."EDI Document Type" + '-' + COPYSTR(EdiLine."EDI Document No", 1, 3);
                EdiLine."EDI Document No" := COPYSTR(EdiLine."EDI Document No", 5);
            END;
            // FIN AD Le 07-06-2013

            EVALUATE(EdiLine."Item ean", TabEnrg[j] [2]);
            EVALUATE(EdiLine."Item No", TabEnrg[j] [3]);
            //EVALUATE(EdiLine."Description 1", TabEnrg[j][9]);
            //EVALUATE(EdiLine."Description 2", TabEnrg[j][10]);
            //EVALUATE(EdiLine.Vat, TabEnrg[j][10]);

            //IF TabEnrg[j][11] = '' THEN TabEnrg[j][11] := '0';
            //EVALUATE(EdiLine."Discount 1", TabEnrg[j][11]);

            IF TabEnrg[j] [5] = '' THEN TabEnrg[j] [5] := '0';

            // CJ 14-08-2013 EVALUATE(EdiLine.Quantity, TabEnrg[j][7]);
            IF NOT EVALUATE(EdiLine.Quantity, TabEnrg[j] [5]) THEN EdiLine.Quantity := 0;

            IF DELCHR(FORMAT(TabEnrg[j] [8]), '=', ' ') = '' THEN TabEnrg[j] [8] := '0';
            // AD Le 02-10-2009 => Pour gérer tous les format (. ou ;)
            IF NOT EVALUATE(EdiLine."Net price", TabEnrg[j] [8]) THEN BEGIN
                TabEnrg[j] [9] := CONVERTSTR(TabEnrg[j] [8], '.', ',');
                IF NOT EVALUATE(EdiLine."Net price", TabEnrg[j] [9]) THEN BEGIN
                    TabEnrg[j] [9] := CONVERTSTR(TabEnrg[j] [8], ',', '.');
                    EVALUATE(EdiLine."Net price", TabEnrg[j] [9]);
                END;
            END;

            EVALUATE(EdiLine."Comment 1", TabEnrg[j] [10]);
            EVALUATE(EdiLine."Comment 2", TabEnrg[j] [11]);
            EVALUATE(EdiLine."Comment 3", TabEnrg[j] [12]);
            EVALUATE(EdiLine."Comment 4", TabEnrg[j] [13]);
            //    EVALUATE(EdiLine."Comment 5", TabEnrg[j][23]);

            IF LigneEx.GET(EdiLine."EDI Document Type", EdiLine."EDI Document No", EdiLine."EDI Document Line No.") THEN
                "CU-EDI".LogErr(EdiLine."EDI Document Type", EdiLine."EDI Document No",
                                STRSUBSTNO(Text002, EdiLine."EDI Document Type", EdiLine."EDI Document No", EdiLine."EDI Document Line No.")
         )
            ELSE
                EdiLine.INSERT;

        END;
    end;

    local procedure InsertAdr(NomFic: Text[1024])
    var
        TabEnrg: array[3000, 50] of Text[1024];
        EdiAdr: Record "EDI Orders Adress___";
        AdrEx: Record "EDI Orders Adress___";
        NbEnrg: Integer;
        j: Integer;
    begin
        CLEAR(TabEnrg);
        LoadFile(NomFic, TabEnrg, NbEnrg);

        FOR j := 1 TO NbEnrg DO BEGIN
            CLEAR(EdiAdr);
            EVALUATE(EdiAdr."EDI Document Type", 'ORDERS');


            EVALUATE(EdiAdr."EDI Document No", TabEnrg[j] [1]);

            // AD Le 07-06-2013 =>
            IF (STRPOS(EdiAdr."EDI Document No", 'ANN-') <> 0) OR
               (STRPOS(EdiAdr."EDI Document No", 'MOD-') <> 0) THEN BEGIN
                EdiAdr."EDI Document Type" := EdiAdr."EDI Document Type" + '-' + COPYSTR(EdiAdr."EDI Document No", 1, 3);
                EdiAdr."EDI Document No" := COPYSTR(EdiAdr."EDI Document No", 5);
            END;
            // FIN AD Le 07-06-2013


            EVALUATE(EdiAdr."EDI Adress Type", TabEnrg[j] [2]);
            EVALUATE(EdiAdr.Name, TabEnrg[j] [6]);
            EVALUATE(EdiAdr."Name 2", TabEnrg[j] [7]);
            EVALUATE(EdiAdr.Contact, TabEnrg[j] [8]);
            EVALUATE(EdiAdr.Address, TabEnrg[j] [9]);
            EVALUATE(EdiAdr."Address 2", TabEnrg[j] [10]);
            EVALUATE(EdiAdr.City, TabEnrg[j] [11]);
            EVALUATE(EdiAdr."Post Code", TabEnrg[j] [12]);
            EVALUATE(EdiAdr.County, TabEnrg[j] [13]);
            EVALUATE(EdiAdr."Phone No.", TabEnrg[j] [14]);
            EVALUATE(EdiAdr."Fax No.", TabEnrg[j] [15]);
            EVALUATE(EdiAdr."E-Mail", TabEnrg[j] [16]);
            EVALUATE(EdiAdr."Country Code", TabEnrg[j] [17]);

            //EVALUATE(EdiAdr."Comment 1", TabEnrg[j][18]);
            //EVALUATE(EdiAdr."Comment 2", TabEnrg[j][19]);
            //EVALUATE(EdiAdr."Comment 3", TabEnrg[j][20]);
            //EVALUATE(EdiAdr."Comment 4", TabEnrg[j][21]);
            //EVALUATE(EdiAdr."Comment 5", TabEnrg[j][22]);

            IF AdrEx.GET(EdiAdr."EDI Document Type", EdiAdr."EDI Document No", EdiAdr."EDI Adress Type") THEN
                "CU-EDI".LogErr(EdiAdr."EDI Document Type", EdiAdr."EDI Document No",
                                STRSUBSTNO(Text002, EdiAdr."EDI Document Type", EdiAdr."EDI Document No", EdiAdr."EDI Adress Type")
         )
            ELSE
                EdiAdr.INSERT;

        END;
    end;

    local procedure LoadFile(NomFic: Text[1024]; var TabVar: array[20000, 50] of Text[1024]; var Enrg: Integer)
    var
        HeaderFile: File;
        LineFile: BigText;
        i: Integer;
        Champ: Integer;
        Char: Text[1];
        Lstream: InStream;
        Char13: Char;
        Char10: Char;
        Separateur: Text[1];
    begin
        Separateur := '|';
        Char13 := 13;
        Char10 := 10;
        Enrg := 1;
        Champ := 1;
        CLEAR(TabVar);

        // HeaderFile.TEXTMODE(TRUE);
        // HeaderFile.OPEN(NomFic);

        CduLAFS.GetFile(NomFic, Lstream);

        // HeaderFile.CREATEINSTREAM(Lstream);
        LineFile.READ(Lstream);

        IF LineFile.LENGTH <> 0 THEN BEGIN
            FOR i := 1 TO LineFile.LENGTH DO BEGIN
                LineFile.GETSUBTEXT(Char, i, 1);
                IF (Char <> FORMAT(Char13)) AND (Char <> FORMAT(Char10)) THEN BEGIN
                    IF Char = Separateur THEN
                        Champ += 1
                    ELSE
                        TabVar[Enrg] [Champ] += Char
                END
                ELSE
                    IF (Char = FORMAT(Char13)) THEN BEGIN
                        Champ := 1;
                        Enrg += 1;
                    END;
            END;
        END;

        Enrg -= 1;
    end;

    procedure ArchiveFichier()
    var
        DateFic: Text[50];
        CompanyInfo: Record "Company Information";
    begin
        DateFic := '-' + FORMAT(TODAY, 0, '<day,2>-<month,2>-<Year4>') + '_' + FORMAT(TIME, 0, '<Hours24>-<Minutes,2>');
        CompanyInfo.GET();

        IF CduLAFS.FileExistsInAzure(CompanyInfo."Import EDI Folder" + '\ENT_CDE.TXT') THEN begin
            // RENAME(CompanyInfo."Import EDI Folder" + '\ENT_CDE.TXT', CompanyInfo."Import EDI Folder" + '\SAVE\ENT_CDE' + DateFic + '.TXT');
            CduLAFS.CopyFile(CompanyInfo."Import EDI Folder" + '\ENT_CDE.TXT', CompanyInfo."Import EDI Folder" + '\SAVE\ENT_CDE' + DateFic + '.TXT');
            CduLAFS.DeleteFile(CompanyInfo."Import EDI Folder" + '\ENT_CDE.TXT');
        end;

        IF CduLAFS.FileExistsInAzure(CompanyInfo."Import EDI Folder" + '\LIG_CDE.TXT') THEN begin
            // RENAME(CompanyInfo."Import EDI Folder" + '\LIG_CDE.TXT', CompanyInfo."Import EDI Folder" + '\SAVE\LIG_CDE' + DateFic + '.TXT');
            CduLAFS.CopyFile(CompanyInfo."Import EDI Folder" + '\LIG_CDE.TXT', CompanyInfo."Import EDI Folder" + '\SAVE\LIG_CDE' + DateFic + '.TXT');
            CduLAFS.DeleteFile(CompanyInfo."Import EDI Folder" + '\LIG_CDE.TXT');
        end;

        IF CduLAFS.FileExistsInAzure(CompanyInfo."Import EDI Folder" + '\ADR_CDE.TXT') THEN begin
            // RENAME(CompanyInfo."Import EDI Folder" + '\ADR_CDE.TXT', CompanyInfo."Import EDI Folder" + '\SAVE\ADR_CDE' + DateFic + '.TXT');
            CduLAFS.CopyFile(CompanyInfo."Import EDI Folder" + '\ADR_CDE.TXT', CompanyInfo."Import EDI Folder" + '\SAVE\ADR_CDE' + DateFic + '.TXT');
            CduLAFS.DeleteFile(CompanyInfo."Import EDI Folder" + '\ADR_CDE.TXT');
        end;
    end;
}

