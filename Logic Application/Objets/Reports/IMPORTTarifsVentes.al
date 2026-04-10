report 50104 "IMPORT Tarifs Ventes"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = SORTING(Number)
                                ORDER(Ascending);

            trigger OnPreDataItem()
            begin

                ExcelBuf.FINDLAST();
                Integer.SETRANGE(Number, 2, ExcelBuf."Row No.");
                LineNo := 1;
            end;

            trigger OnAfterGetRecord()
            var
                Item: Record Item;
                VarDec: Decimal;
                CArticle: Code[20];
                CustPriceGroup: Record "Customer Price Group";
                TarifClient: Record "Sales Price ESK";
                DateDeb: Date;
                DateFin: Date;
                QteMini: Integer;
                Prix: Decimal;
                Currency: Record Currency;
                CDevise: Code[20];
                LCampagne: Record Campaign;
                LCustomer: Record Customer;
            begin

                LineNo := LineNo + 1;

                GetDonneesExcel;

                // Lecture de l'article
                EVALUATE(CArticle, Excel_CArticle);
                IF NOT Item.GET(CArticle) THEN
                    ERROR('Article %1 introuvable', CArticle);

                // MCO Le 30-10-2014 => FE20141029 -> Devise
                // Lecteur de la devise
                CDevise := '';
                IF Excel_Devise <> '' THEN BEGIN
                    EVALUATE(CDevise, Excel_Devise);
                    IF NOT Currency.GET(CDevise) THEN
                        ERROR('Devise %1 introuvable', CDevise);
                END;

                // Lecture du tarif
                CASE Excel_CTypeTarif OF
                    'TOUSCLIENT':
                        IF Excel_CTarif <> '' THEN
                            ERROR('Le code tarif doit être vide si le type est TOUS CLIENT !');
                    'CLIENT':
                        IF NOT LCustomer.GET(Excel_CTarif) THEN
                            ERROR('Client %1 introuvable !', Excel_CTarif);
                    'GROUPECLIENT':
                        IF NOT CustPriceGroup.GET(Excel_CTarif) THEN
                            ERROR('Groupe client %1 introuvable !', Excel_CTarif);
                    'CAMPAGNE':
                        IF NOT LCampagne.GET(Excel_CTarif) THEN
                            ERROR('Campagne %1 introuvable !', Excel_CTarif);
                END;


                EVALUATE(DateDeb, Excel_DateDebut);
                IF DateDeb = 0D THEN DateDeb := WORKDATE();
                EVALUATE(QteMini, Excel_QteMini);
                IF QteMini <= 1 THEN QteMini := 0;
                EVALUATE(Prix, Excel_Prix);
                Prix := ROUND(Prix, 0.01);

                TarifClient.INIT();
                TarifClient.VALIDATE("Item No.", Item."No.");
                CASE Excel_CTypeTarif OF
                    'TOUSCLIENT':
                        TarifClient.VALIDATE("Sales Type", TarifClient."Sales Type"::"All Customers");
                    'CLIENT':
                        TarifClient.VALIDATE("Sales Type", TarifClient."Sales Type"::Customer);
                    'GROUPECLIENT':
                        TarifClient.VALIDATE("Sales Type", TarifClient."Sales Type"::"Customer Price Group");
                    'CAMPAGNE':
                        TarifClient.VALIDATE("Sales Type", TarifClient."Sales Type"::Campaign);
                END;


                TarifClient.VALIDATE("Sales Code", Excel_CTarif);
                TarifClient.VALIDATE("Starting Date", DateDeb);
                TarifClient.VALIDATE("Ending Date", DateFin);
                TarifClient.VALIDATE("Minimum Quantity", QteMini);

                // MCO Le 30-10-2014 => FE20141029 -> Devise
                TarifClient.VALIDATE("Currency Code", CDevise);
                // FIN MCO Le 30-10-2014 => FE20141029 -> Devise

                TarifClient.VALIDATE("Unit Price", Prix);
                TarifClient.VALIDATE("Price Includes VAT", CustPriceGroup."Price Includes VAT");
                TarifClient.VALIDATE("Allow Invoice Disc.", CustPriceGroup."Allow Invoice Disc.");
                TarifClient.VALIDATE("Allow Line Disc.", CustPriceGroup."Allow Line Disc.");
                TarifClient.INSERT(TRUE);


                CloturerAncienPrix(TarifClient);
            end;


        }
    }

    requestpage
    {

        trigger OnQueryClosePage(CloseAction: Action): Boolean
        var
            FileMgt: Codeunit "File Management";
        begin
            IF CloseAction = ACTION::OK THEN BEGIN
                UploadIntoStream(Text006, '', ExcelExtensionTok, FileName, InStr);
                IF ServerFileName = '' THEN
                    EXIT(FALSE);

                SheetName := ExcelBuf.SelectSheetsNameStream(InStr);
                IF SheetName = '' THEN
                    EXIT(FALSE);

            END;
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        MESSAGE('Mise à jour terminée \Fichier traité : %1', ServerFileName);
    end;

    trigger OnPreReport()
    begin

        // ------------------------------------------------------------
        //
        // ------------------------------------------------------------



        // -------------------------
        // Lecture des données Excel
        // -------------------------

        ExcelBuf.LOCKTABLE;
        ExcelBuf.RESET();
        ExcelBuf.DELETEALL();
        ReadExcelSheet;
        COMMIT();
    end;

    var
        "----- Excel -----": Integer;
        ExcelBuf: Record "Excel Buffer" temporary;
        ServerFileName: Text;
        SheetName: Text[250];
        LineNo: Integer;
        "----- Donnees Excel -----": Integer;
        Excel_CArticle: Text[20];
        Excel_CTypeTarif: Code[20];
        Excel_CTarif: Text[10];
        Excel_QteMini: Text[10];
        Excel_Prix: Text[20];
        Excel_DateDebut: Text[10];
        Excel_DateFin: Text[10];
        Excel_Devise: Text[20];
        Text001: Label 'Mise à jour du fichier ''%1'' terminée';
        Text006: Label 'Import Excel File';
        "AVOIR CLIENT": Label 'AVOIC';
        "FACTURE CLIENT": Label 'FACTC';
        Error000: Label 'L''utilisateur %1 n''est pas responsable du client %2.';
        ExcelExtensionTok: Label '.xlsx', Locked = true;
        FileName: Text;
        InStr: InStream;

    local procedure ReadExcelSheet()
    var
        TempBlob: Codeunit "Temp Blob";

    begin
        TempBlob.CreateInStream(InStr);
        ExcelBuf.OpenBookStream(InStr, SheetName);
        //   ExcelBuf.OpenBook(ServerFileName, SheetName);
        ExcelBuf.ReadSheet
    end;

    procedure GetDonneesExcel()
    begin

        // -----------
        // C_Article
        // -----------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'A');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_CArticle := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_CArticle := '';

        // -----------
        // Type Tarif
        // -----------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'B');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_CTypeTarif := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_CTypeTarif := '';


        // -----------
        // Tarif
        // -----------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'C');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_CTarif := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_CTarif := '';

        // ----------------
        // QteMini
        // ----------------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'D');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_QteMini := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_QteMini := '';

        // -------
        // Prix
        // -------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'E');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_Prix := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_Prix := '';

        // -------
        // date Debut
        // -------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'F');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_DateDebut := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_DateDebut := '';

        // -------
        // date fin
        // -------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'G');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_DateFin := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_DateFin := '';


        // MCO Le 30-10-2014 => FE20141029 -> Devise
        // -------
        // devise
        // -------
        ExcelBuf.SETRANGE("Row No.", LineNo);
        ExcelBuf.SETRANGE(xlColID, 'H');
        IF ExcelBuf.FINDFIRST() THEN
            Excel_Devise := ExcelBuf."Cell Value as Text"
        ELSE
            Excel_Devise := '';
        // FIN MCO Le 30-10-2014 => FE20141029 -> Devise
    end;

    procedure CloturerAncienPrix(NvPrix: Record "Sales Price ESK")
    var
        AncPrix: Record "Sales Price ESK";
    begin

        //    MESSAGE('Item=' + NvPrix."Item No."  + ' SalCode=' + NvPrix."Sales Code" + ' StDate=' + FORMAT( NvPrix."Starting Date"));

        AncPrix.RESET();
        AncPrix.SETRANGE("Item No.", NvPrix."Item No.");
        AncPrix.SETRANGE("Sales Type", NvPrix."Sales Type");
        AncPrix.SETRANGE("Sales Code", NvPrix."Sales Code");
        AncPrix.SETRANGE("Starting Date", 0D, CALCDATE('<-1D>', NvPrix."Starting Date"));
        AncPrix.SETRANGE("Currency Code", NvPrix."Currency Code");
        AncPrix.SETRANGE("Variant Code", NvPrix."Variant Code");
        AncPrix.SETRANGE("Unit of Measure Code", NvPrix."Unit of Measure Code");
        AncPrix.SETRANGE("Minimum Quantity", NvPrix."Minimum Quantity");
        AncPrix.SETFILTER("Ending Date", '%1|>=%2', 0D, NvPrix."Starting Date");

        AncPrix.MODIFYALL("Ending Date", CALCDATE('<-1D>', NvPrix."Starting Date"));
    end;
}

