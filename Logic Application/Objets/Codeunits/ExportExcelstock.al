codeunit 50080 "Export Excel stock"
{
    trigger OnRun()
    begin
    end;

    var
        excelBuf: Record "Excel Buffer" temporary;
        CellType: Option Nombre,Texte,Date,Heure;
        TypeEdition: Option ProduitFini,composant;
        NombreIndefinit: Decimal;
        Filtre_article: Report "Filtre article";
        Item2: Record Item;

    procedure Produitfinit()
    begin
        Filtre_article.RUNMODAL;
        Filtre_article.Recup_filtre(Item2);

        TypeEdition := TypeEdition::ProduitFini;
        MakeExcelDataHeader;
        MakeExcelDataBody;
        CreateExcelbook;
    end;

    procedure ProduitMP()
    begin
        Filtre_article.RUNMODAL;
        Filtre_article.Recup_filtre(Item2);

        TypeEdition := TypeEdition::composant;
        MakeExcelDataHeader;
        MakeExcelDataBody;
        CreateExcelbook;
    end;

    procedure MakeExcelDataHeader()
    begin
        excelBuf.NewRow;
        excelBuf.AddColumn('N° article', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
        excelBuf.AddColumn('Désignation', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
        excelBuf.AddColumn('Stock', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
        excelBuf.AddColumn('Unité de base', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);

        IF TypeEdition = TypeEdition::ProduitFini THEN BEGIN
            excelBuf.AddColumn('Ventes 15 jours', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 15 J', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Ventes derniers 3 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 3 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Ventes derniers 6 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 6 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Ventes derniers 12 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 12 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('délai de re-appro en mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
        END ELSE BEGIN
            excelBuf.AddColumn('Sorties 30 jours', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 30 jours', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Sorties 3 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 3 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Sorties 6 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois pour 6 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Sorties derniers 12 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('Nb de mois de stock pour 12 mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('consommation  moyenne', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn('délai de re-appro en mois', FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
        END
    end;

    procedure MakeExcelDataBody()
    var
        item: Record Item;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Sortie15J: Decimal;
        Sortie30J: Decimal;
        Sortie3M: Decimal;
        Sortie6M: Decimal;
        Sortie12M: Decimal;
        Date_debut: Date;
        Date_fin: Date;
        Re_approMois: Decimal;
        tmpnombre: Decimal;
        Gras: Boolean;
        italique: Boolean;
        window: Dialog;
        "Texte filtre": Text[250];
    begin
        NombreIndefinit := 999999;

        item.COPYFILTERS(Item2);

        IF item.GETFILTER("Gen. Prod. Posting Group") = '' THEN BEGIN
            IF TypeEdition = TypeEdition::ProduitFini THEN
                item.SETFILTER("Gen. Prod. Posting Group", 'PF*')
            ELSE
                item.SETFILTER("Gen. Prod. Posting Group", 'MP*|EM*');
        END
        ELSE BEGIN
            IF TypeEdition = TypeEdition::ProduitFini THEN BEGIN
                "Texte filtre" := '(' + item.GETFILTER("Gen. Prod. Posting Group") + ')' + ' & (PF*)';
            END
            ELSE BEGIN
                "Texte filtre" := '(' + item.GETFILTER("Gen. Prod. Posting Group") + ')' + ' & (MP*|EM*)';
            END;
            item.SETFILTER("Gen. Prod. Posting Group", "Texte filtre");
        END;


        IF item.GETFILTER("Product Status") = '' THEN // AD Le 03-04-2020 =< Ticket 51135
            item.SETFILTER("Product Status", '<>HS');

        item.SETCURRENTKEY("Gen. Prod. Posting Group");
        window.OPEN('Article #1#########');
        item.FINDFIRST();
        REPEAT
            window.UPDATE(1, item."No.");
            excelBuf.NewRow;
            Date_fin := WORKDATE();
            item.CALCFIELDS(Inventory);
            ItemLedgerEntry.SETRANGE("Item No.", item."No.");
            ItemLedgerEntry.SETRANGE(Positive, FALSE);
            //modification 13/11/2024 20241024-26 demande FrŠre Alexis
            ItemLedgerEntry.SETFILTER("Entry Type", '<>%1', ItemLedgerEntry."Entry Type"::Purchase);
            /*
             IF TypeEdition = TypeEdition::ProduitFini THEN
             ItemLedgerEntry.SETRANGE("Entry Type",ItemLedgerEntry."Entry Type"::Sale)
            ELSE
             ItemLedgerEntry.SETRANGE("Entry Type",ItemLedgerEntry."Entry Type"::Consumption);
             */

            // AD Le 01-04-2020 => Je ne sais pas pourquoi c'est en commentaire mais c'est indispendsable sinon on prend les factures négative ex : 19-1298
            IF TypeEdition = TypeEdition::ProduitFini THEN BEGIN
                ItemLedgerEntry.SETRANGE("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
                //fbrun le 08/06/2022 ticket 66943
                ItemLedgerEntry.SETRANGE(Positive);
            END;


            Date_debut := CALCDATE('<-15D>', Date_fin);
            ItemLedgerEntry.SETRANGE("Posting Date", Date_debut, Date_fin);
            ItemLedgerEntry.CALCSUMS(ItemLedgerEntry.Quantity);
            Sortie15J := ABS(ItemLedgerEntry.Quantity);

            Date_debut := CALCDATE('<-30D>', Date_fin);
            ItemLedgerEntry.SETRANGE("Posting Date", Date_debut, Date_fin);
            ItemLedgerEntry.CALCSUMS(ItemLedgerEntry.Quantity);
            Sortie30J := ABS(ItemLedgerEntry.Quantity);

            Date_debut := CALCDATE('<-3M>', Date_fin);
            ItemLedgerEntry.SETRANGE("Posting Date", Date_debut, Date_fin);
            ItemLedgerEntry.CALCSUMS(ItemLedgerEntry.Quantity);
            Sortie3M := ABS(ItemLedgerEntry.Quantity);

            Date_debut := CALCDATE('<-6M>', Date_fin);
            ItemLedgerEntry.SETRANGE("Posting Date", Date_debut, Date_fin);
            ItemLedgerEntry.CALCSUMS(ItemLedgerEntry.Quantity);
            Sortie6M := ABS(ItemLedgerEntry.Quantity);

            Date_debut := CALCDATE('<-12M>', Date_fin);
            ItemLedgerEntry.SETRANGE("Posting Date", Date_debut, Date_fin);
            ItemLedgerEntry.CALCSUMS(ItemLedgerEntry.Quantity);
            Sortie12M := ABS(ItemLedgerEntry.Quantity);

            IF FORMAT(item."Lead Time Calculation") = '' THEN
                Re_approMois := 0
            ELSE BEGIN
                Date_debut := WORKDATE();
                Date_fin := CALCDATE(item."Lead Time Calculation", Date_debut);
                Re_approMois := (Date_fin - Date_debut) / 30;
                Re_approMois := ROUND(Re_approMois, 0.1);
            END;

            excelBuf.AddColumn(item."No.", FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn(item.Description, FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);
            excelBuf.AddColumn(item.Inventory, FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
            excelBuf.AddColumn(item."Base Unit of Measure", FALSE, '', FALSE, FALSE, TRUE, '', CellType::Texte);

            IF TypeEdition = TypeEdition::ProduitFini THEN BEGIN
                excelBuf.AddColumn(FORMAT(Sortie15J), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie15J = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie15J / 15)) / 30, 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Sortie3M), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie3M = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie3M / 3)), 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Sortie6M), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie6M = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie6M / 6)), 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Sortie12M), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie12M = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie12M / 12)), 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Re_approMois), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
            END
            ELSE BEGIN
                excelBuf.AddColumn(FORMAT(Sortie30J), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie30J = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND(item.Inventory / Sortie30J, 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Sortie3M), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie3M = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie3M / 3)), 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Sortie6M), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie6M = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie6M / 6)), 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);

                excelBuf.AddColumn(FORMAT(Sortie12M), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
                IF Sortie12M = 0 THEN
                    tmpnombre := NombreIndefinit
                ELSE
                    tmpnombre := ROUND((item.Inventory / (Sortie12M / 12)), 0.01);
                IF tmpnombre < Re_approMois THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;

                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);
                tmpnombre := ROUND(Sortie12M / 12, 0.01);
                IF tmpnombre > item.Inventory THEN BEGIN
                    Gras := TRUE;
                    italique := TRUE;
                END
                ELSE BEGIN
                    Gras := FALSE;
                    italique := FALSE;
                END;
                excelBuf.AddColumn(FORMAT(tmpnombre), FALSE, '', Gras, italique, TRUE, '', CellType::Nombre);     //Q
                excelBuf.AddColumn(FORMAT(Re_approMois), FALSE, '', FALSE, FALSE, TRUE, '', CellType::Nombre);
            END;

        UNTIL item.NEXT() = 0;
        window.CLOSE;

    end;

    procedure CreateExcelbook()
    var
        Nom_feuille: Text[50];
    begin
        //excelBuf.CreateBook;
        //excelBuf.CreateSheet('Stock','Stock',COMPANYNAME,USERID);
        //excelBuf.GiveUserControl;
        IF TypeEdition = TypeEdition::ProduitFini THEN
            Nom_feuille := 'Produits finis'
        ELSE
            Nom_feuille := 'composants';

        // excelBuf.CreateBook(Nom_feuille);
        ExcelBuf.CreateNewBook(Nom_feuille);
        excelBuf.WriteSheet(Nom_feuille, Nom_feuille, USERID);

        excelBuf.CloseBook;
        excelBuf.SetFriendlyFilename(STRSUBSTNO('%1-%2', 'Stock', 'Stock'));
        excelBuf.OpenExcel;
        // excelBuf.GiveUserControl;
        MESSAGE('Export Terminé');
    end;
}

