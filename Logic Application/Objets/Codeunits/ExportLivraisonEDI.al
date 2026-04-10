codeunit 50023 "Export Livraison EDI"
{
    Permissions = TableData "Sales Shipment Header" = rimd;

    trigger OnRun()
    var
        Client: Record Customer;
    begin

        ExportDesadvEDI(0, 20160929D, 20160929D, '');
    end;

    var
        Text001: Label 'Voulez vous exporter les livraisons EDI ?';
        FichierEdiInStr: InStream;
        FichierEdiOutStr: OutStream;
        FichierEdiTxtFileContent: Text;

        "--- Variable Générales ---": Integer;
        sep: Code[1];
        CodeFraisDEEE: Code[10];
        Ligne: Text[1024];
        i: Integer;
        InfoComptabilite: Record "General Ledger Setup";
        "InfoSociété": Record "Company Information";
        TabCommentaire: array[5] of Text[250];
        Text002: Label 'La date de début doit être > à la date de fin !';
        Text003: Label 'Les date des début et fin doivent être renseignées !';
        Text004: Label 'Code Exportation Obligatoire !';
        Text009: Label 'ATTENTION ! Plusieurs Bl pour la facture %1, ligne %2 ! Risque de problème coté EDI client !';
        Text010: Label 'Type adresse %1 non géré !';
        Window: Dialog;
        Text011: Label 'Lecture du frais annexe %1 impossible.';
        Text100: Label 'Type Livraison EDI ################1#\\';
        Text101: Label 'Code Client               ################2#\\';
        Text102: Label 'No Facture                ################3#\\';
        FctEDI: Codeunit "Fonction EDI";
        AFS: Codeunit AfsMgt;
        NomFichier: Text[254];

    procedure ExportDesadvEDI(TypeExportation: Option "Génération","Re-Génération",Maintenance; "DateDébut": Date; DateFin: Date; CodeExportation: Code[10])
    var
        Param: Record "VN Generals Parameters";
        EnteteLivraison: Record "Sales Shipment Header";
        Customer: Record Customer;
    begin
        sep := ';';
        CodeFraisDEEE := 'DEEE';            // Correspond au code du frais annexe de l'éco contribution

        // Lecture des informations générales
        // ----------------------------------
        InfoComptabilite.GET();
        InfoSociété.GET();

        // Test des paramétres
        // -------------------
        CASE TypeExportation OF
            TypeExportation::Génération:
                BEGIN
                END;
            TypeExportation::"Re-Génération":

                BEGIN
                    IF (DateDébut = 0D) OR (DateFin = 0D) THEN
                        ERROR(Text003);

                    IF (DateDébut > DateFin) THEN
                        ERROR(Text002);

                    IF (CodeExportation = '') THEN
                        ERROR(Text004);
                END;
            TypeExportation::Maintenance:
                BEGIN
                    ERROR('Pas codé');
                END;
        END;

        IF NOT CONFIRM(Text001, TRUE) THEN
            EXIT;

        Window.OPEN(Text100 + Text101 + Text102);
        //Ajout le 15/07/2019 -> Ticket 45861
        Param.SETRANGE(Type, 'FIC_EDI');
        IF CodeExportation <> '' THEN
            Param.SETRANGE(Code, CodeExportation);
        //FIN 15/07/2019

        IF Param.FINDFIRST() THEN
            REPEAT
                Window.UPDATE(1, Param.Code);

                // Rechcerche si des clients avec ce no
                // ------------------------------------
                Customer.RESET();
                Customer.SETCURRENTKEY("Code Livraison EDI");
                Customer.SETRANGE("Code Livraison EDI", Param.Code);
                //IF UPPERCASE(USERID) = 'NAVABBAYE\ADMINISTRATEUR' THEN Customer.SETFILTER("No.", '%1', 'C_10150');
                IF Customer.FINDFIRST() THEN
                    REPEAT

                        Window.UPDATE(2, Customer."No.");

                        // Pose des filtres
                        // ----------------
                        Customer.TESTFIELD("Date Début Export Livr. EDI");
                        EnteteLivraison.RESET();
                        EnteteLivraison.SETFILTER("Posting Date", '%1..', Customer."Date Début Export Livr. EDI");
                        EnteteLivraison.SETRANGE("Sell-to Customer No.", Customer."No.");
                        EnteteLivraison.SETRANGE("EDI Document", TRUE);
                        //FBRUN LE 11/07/2019 -> Gestion de l'option "Re-Génération"
                        IF TypeExportation = TypeExportation::"Re-Génération" THEN BEGIN
                            EnteteLivraison.SETRANGE("EDI Exportation", TRUE);
                            IF Customer."Date Début Export Facture EDI" > DateDébut THEN
                                EnteteLivraison.SETRANGE("Posting Date", Customer."Date Début Export Facture EDI", DateFin)
                            ELSE
                                EnteteLivraison.SETRANGE("Posting Date", DateDébut, DateFin);
                        END
                        ELSE
                            EnteteLivraison.SETRANGE("EDI Exportation", FALSE);


                        IF Customer."No. Récépissé obligatoire" THEN
                            EnteteLivraison.SETFILTER("Package Tracking No.", '<>%1', '');

                        IF UPPERCASE(USERID) = 'NAVABBAYE\ADMINISTRATEUR' THEN BEGIN
                            EnteteLivraison.SETFILTER("No.", '%1|%2', 'BLV-17065258', 'B');
                            EnteteLivraison.SETRANGE("EDI Exportation");
                            //                  EnteteLivraison.SETRANGE("Document Code");
                        END;

                        // Exportation des données pour les filtres
                        // ----------------------------------------
                        RechercheLivraison(Customer."Code Livraison EDI", EnteteLivraison);
                    UNTIL Customer.NEXT() = 0;
            UNTIL Param.NEXT() = 0;


        /*
        CASE TypeExportation OF
          // #################################################
          // Génrétaion de toutes les factures avoirs non émis
          // #################################################
          TypeExportation::Génération :
            BEGIN
              // Lecture des <> paramètres
              // -------------------------
              Param.RESET();
              Param.SETRANGE(Type, 'FIC_EDI');
              IF Param.FIND('-') THEN
                REPEAT
                  Window.UPDATE(1, Param.Code);
        
                  // Rechcerche si des clients avec ce no
                  // ------------------------------------
                  Customer.RESET();
                  Customer.SETCURRENTKEY("Code Livraison EDI");
                  Customer.SETRANGE("Code Livraison EDI", Param.Code);
                  //IF UPPERCASE(USERID) = 'NAVABBAYE\ADMINISTRATEUR' THEN Customer.SETFILTER("No.", '%1', 'C_10150');
                  IF Customer.FIND('-') THEN
                    REPEAT
        
                      Window.UPDATE(2, Customer."No.");
        
                      // Pose des filtres
                      // ----------------
                      Customer.TESTFIELD("Date Début Export Livr. EDI");
                      EnteteLivraison.RESET();
                      EnteteLivraison.SETFILTER("Posting Date", '%1..', Customer."Date Début Export Livr. EDI");
                      EnteteLivraison.SETRANGE("Sell-to Customer No.", Customer."No.");
                      EnteteLivraison.SETRANGE("EDI Document", TRUE);
                      EnteteLivraison.SETRANGE("EDI Exportation", FALSE);
                      IF Customer."N° Récépissé obligatoire" THEN
                        EnteteLivraison.SETFILTER("Package Tracking No.", '<>%1','');
        
                       IF UPPERCASE(USERID) = 'NAVABBAYE\ADMINISTRATEUR' THEN
                        BEGIN
                          EnteteLivraison.SETFILTER("No.",'%1|%2', 'BLV-17065258', 'B');
                          EnteteLivraison.SETRANGE("EDI Exportation");
        //                  EnteteLivraison.SETRANGE("Document Code");
                        END;
        
                      // Exportation des données pour les filtres
                      // ----------------------------------------
                      RechercheLivraison(Customer."Code Livraison EDI", EnteteLivraison);
                    UNTIL Customer.NEXT() = 0;
                UNTIL Param.NEXT() = 0;
        
        
        
        
            END;
          // ##########################################
          // Re-Génrétaion des factures avoirs demandés
          // ##########################################
          TypeExportation::"Re-Génération" :
            BEGIN
        
            END;
          // ########################################
          // Re-Génrétaion des factures selectionnées
          // ########################################
          TypeExportation::Maintenance :
            BEGIN
            END;
        END;
         */

    end;

    procedure OuvrirFichierEdi(CodeFic: Code[10])
    var
        param: Record "VN Generals Parameters";
    begin
        // Ouverture du fichier pour ce client
        // -----------------------------------
        // FichierEdi.TEXTMODE(TRUE);
        // FichierEdi.WRITEMODE(TRUE);

        InfoSociété.GET();

        param.GET('FIC_EDI', CodeFic);
        param.TESTFIELD(param."Long Description 2");

        NomFichier := InfoSociété."Export EDI Folder" + '\' + param."Long Description 2";

        FichierEdiTxtFileContent := '';
        Clear(FichierEdiInStr);
        // IF FILE.EXISTS(NomFichier) THEN
        IF AFS.FileExistsInAzure(NomFichier) THEN
            // FichierEdi.OPEN(NomFichier)
            AFS.GetFile(NomFichier, FichierEdiInStr);
        // ELSE
        // FichierEdi.CREATE(NomFichier);

        // FichierEdi.SEEK(FichierEdi.LEN);
        FichierEdiInStr.ReadText(FichierEdiTxtFileContent);

    end;

    procedure RechercheLivraison(LCodeExportation: Code[10]; var LEnteteLivraison: Record "Sales Shipment Header")
    var
        TempBlob: Codeunit "Temp Blob";
    begin

        // Aucune facture ni avoir à exporter
        // ----------------------------------
        IF (LEnteteLivraison.COUNT = 0) THEN
            EXIT;

        // Ouverture du fichier EDI
        // ------------------------
        OuvrirFichierEdi(LCodeExportation);

        // Export des données
        // ------------------
        IF LEnteteLivraison.FIND('-') THEN
            REPEAT
                Window.UPDATE(2, LEnteteLivraison."Sell-to Customer No.");
                Window.UPDATE(3, LEnteteLivraison."No.");
                ExportLivraison(LEnteteLivraison, LCodeExportation);
            UNTIL LEnteteLivraison.NEXT() = 0;

        // Fermeture du fichier EDI
        // ------------------------
        // FichierEdi.CLOSE;
        TempBlob.CreateOutStream(FichierEdiOutStr);
        FichierEdiOutStr.WriteText(FichierEdiTxtFileContent);
        TempBlob.CreateInStream(FichierEdiInStr);

        AFS.CreateFile(NomFichier, FichierEdiInStr);
    end;

    procedure ExportLivraison(LEnteteLivraison: Record "Sales Shipment Header"; LCodeExportation: Code[10])
    var
        "Payment Method": Record "Payment Method";
        SalesInvLine: Record "Sales Invoice Line";
        "Sales Comment Line": Record "Sales Comment Line";
        CustAmount: Decimal;
        AmountInclVAT: Decimal;
        InvDiscAmount: Decimal;
        VATAmount: Decimal;
        LineQty: Decimal;
        VATPercentage: Decimal;
        LShipAgent: Record "Shipping Agent";
    begin

        Ligne := '';

        Ligne += 'ENT' + sep;
        Ligne += 'Destinataire' + sep;
        Ligne += LEnteteLivraison."No." + sep;                    // No facture
        Ligne += LEnteteLivraison."External Document No." + sep;  // No Commande client
        Ligne += FormatDate(LEnteteLivraison."Posting Date") + sep;   // Date Facture
        Ligne += FormatDate(LEnteteLivraison."Order Date") + sep;     // Date Commande
        Ligne += LEnteteLivraison."Order No." + sep;            // No Commande Navision

        IF LEnteteLivraison."Currency Code" = '' THEN
            Ligne += InfoComptabilite."LCY Code" + sep            // Code Devise
        ELSE
            Ligne += LEnteteLivraison."Currency Code" + sep;      // Code Devise

        Ligne += FormatDate(CALCDATE('<+3D>', LEnteteLivraison."Posting Date")) + sep;

        Ligne += '0' + sep;                                     // Frais
        Ligne += '0' + sep;                                     // Frais de port

        // ----------------------------------------------------------------------------
        // Calcul des montants TVA - TTC - HT (Basé sur le F9 des livraison enregistrées)
        // ----------------------------------------------------------------------------
        // A DEFINIR
        // --------------------------
        // FIN du calcul des montants
        // --------------------------

        Ligne += FormatDecimal(0) + sep;                       // Base HT

        Ligne += FormatDecimal(LEnteteLivraison."Handling Unit Quantity") + sep;             // Nb Colis
        Ligne += FormatDecimal(LEnteteLivraison."True Weight") + sep;                  // Poids

        Ligne += '' + sep; // Type Unité + haute
        Ligne += '' + sep; // Nb Unité + haute

        // ------------------------
        // Recherche des commentaires
        // ------------------------
        CLEAR(TabCommentaire);
        i := 0;

        "Sales Comment Line".RESET();
        "Sales Comment Line".SETRANGE("Document Type", "Sales Comment Line"."Document Type"::Shipment);
        "Sales Comment Line".SETRANGE("No.", LEnteteLivraison."No.");
        "Sales Comment Line".SETRANGE("Print Shipment", TRUE);
        IF "Sales Comment Line".FIND('-') THEN
            REPEAT
                i += 1;
                TabCommentaire[i] := "Sales Comment Line".Comment;
                IF i = 5 THEN
                    "Sales Comment Line".FIND('+');
            UNTIL "Sales Comment Line".NEXT() = 0;
        // ---------------------------------
        // Fin de recherche des commentaires
        // ---------------------------------

        FOR i := 1 TO 5 DO
            Ligne += TabCommentaire[i] + sep;


        // AD Le 27-03-2013
        Ligne += LEnteteLivraison."Shipping Agent Code" + sep;

        IF LShipAgent.GET(LEnteteLivraison."Shipping Agent Code") THEN BEGIN
            Ligne += LShipAgent.Name + sep;
            Ligne += LEnteteLivraison."Package Tracking No." + sep;
            // Ligne += LEnteteLivraison.TrackingEskape(1) + sep;
        END
        ELSE BEGIN
            Ligne += '' + sep;
            Ligne += '' + sep;
            Ligne += '' + sep;
        END;

        // FIN AD Le 27-03-2013

        // FichierEdi.WRITE(Ligne);
        FichierEdiTxtFileContent += Ligne;
        // ---------------------------
        // Export des Lignes d'adresse
        // ---------------------------
        ExportAdresseFournisseur(LEnteteLivraison);
        ExportAdresseClient(LEnteteLivraison, 'IV', LEnteteLivraison."Bill-to Customer No.");
        ExportAdresseClient(LEnteteLivraison, 'BY', LEnteteLivraison."Sell-to Customer No.");
        ExportAdresseClient(LEnteteLivraison, 'DP', LEnteteLivraison."Sell-to Customer No.");

        // -------------------------------
        // Export des lignes de livraisons
        // -------------------------------
        ExportLignesLivraison(LEnteteLivraison);


        // MCO Le 28-04-2014 => Marque les enregistrements comme exportés
        LEnteteLivraison."EDI Exportation" := TRUE;
        LEnteteLivraison."EDI Exportation Date" := TODAY;
        LEnteteLivraison."EDI Exportation Time" := TIME;
        LEnteteLivraison."EDI Exportation User" := USERID;
        LEnteteLivraison."EDI Exportation Code" := LCodeExportation;
        LEnteteLivraison.MODIFY();
        // FIN MCO Le 28-04-2014 => Marque les enregistrements comme exportés
    end;

    procedure ExportLignesLivraison(LEnteteLivraison: Record "Sales Shipment Header")
    var
        LignesLivraison: Record "Sales Shipment Line";
        LignePackingList: Record "Packing List EDI";
        LNiveauCPS: Integer;
        LNoColis: Code[20];
        LCust: Record Customer;
        CodeunitFunctions: Codeunit "Codeunit Functions";
        TempItemLedgEntry: Record "Item Ledger Entry" temporary;
    begin

        // Pour le moment pas de gestion du collisage
        Ligne := '';

        Ligne += 'COL' + sep;
        Ligne += '1' + sep;  // Niveau
        Ligne += '0' + sep;  // Niveau Sup
        Ligne += '' + sep;   // Ean Logistique

        Ligne += FormatDecimal(LEnteteLivraison."Handling Unit Quantity") + sep;             // Nb Colis

        Ligne += '' + sep;   // DLUO
        Ligne += '' + sep;   // LOT
        Ligne += '' + sep;   // SSCC
        Ligne += '' + sep;   // Type Emballage
        Ligne += FormatDecimal(LEnteteLivraison."True Weight") + sep;   // Poids total
        Ligne += '' + sep;   // Longueur
        Ligne += '' + sep;   // Largeur
        Ligne += '' + sep;   // Hauteur


        // FichierEdi.WRITE(Ligne);
        FichierEdiTxtFileContent += Ligne;

        // AD Le 24-03-2014
        // IF FALSE THEN CODE D'ORIGINE
        LCust.GET(LEnteteLivraison."Sell-to Customer No.");
        IF (NOT LCust."Export Format Liste Colisage") THEN
        // FIN AD Le 24-03-2014
          BEGIN
            // Début des ligne
            LignesLivraison.RESET();
            LignesLivraison.SETRANGE("Document No.", LEnteteLivraison."No.");
            LignesLivraison.SETRANGE(Type, LignesLivraison.Type::Item);
            LignesLivraison.SETFILTER("No.", '<>%1', 'PORT');              // +++ SPECIF SIDAMO => PORT EN TANT QU'ARTICLE +++
            IF LignesLivraison.FIND('-') THEN
                REPEAT
                    EcrireLigne(LignesLivraison, LEnteteLivraison, LignesLivraison."Quantity (Base)");
                    // FichierEdi.WRITE(Ligne);
                    FichierEdiTxtFileContent += Ligne;

                    // GB Le 29-09/2016 : Gestion récupération données tracabilité LOT et DLUO en mode sans colisage
                    TempItemLedgEntry.DELETEALL();
                    CodeunitFunctions.CallPostedItemTracking(TempItemLedgEntry, DATABASE::"Sales Shipment Line", 0, LEnteteLivraison."No.", '', 0, LignesLivraison."Line No.");

                    IF TempItemLedgEntry.FINDFIRST() THEN BEGIN
                        REPEAT
                            Ligne := '';
                            Ligne += 'TRC' + sep;
                            Ligne += FormatDate(TempItemLedgEntry."Specifique Expiration Date") + sep; // DLUO
                            Ligne += TempItemLedgEntry."Lot No." + sep; // LOT
                                                                        //           FichierEdi.WRITE(Ligne);
                        UNTIL TempItemLedgEntry.NEXT() = 0;
                    END;
                //FIN GB le 29/09/2016

                UNTIL LignesLivraison.NEXT() = 0;
        END
        ELSE
          // AD Le 17-03-2014 => gestion du colsage
          BEGIN
            LignePackingList.SETCURRENTKEY("N° BL", "Numero de Colis");
            LignePackingList.SETRANGE("N° BL", LEnteteLivraison."No.");
            IF LignePackingList.ISEMPTY THEN
                ERROR('pas de packing Liste pour le BL %1', LEnteteLivraison."No.");

            LNoColis := '########';
            LNiveauCPS := 0;
            LignePackingList.FINDFIRST();
            REPEAT
                IF LignePackingList."Numero de Colis" <> LNoColis THEN
                  // On fait un nouveau CPS
                  BEGIN
                    LNiveauCPS += 1;
                    LNoColis := LignePackingList."Numero de Colis";
                    Ligne := 'COL' + sep;
                    Ligne += FctEDI.FormatInteger(LNiveauCPS) + sep;  // Niveau
                    Ligne += '1' + sep;  // Niveau Sup
                    Ligne += '' + sep;   // Ean Logistique
                    Ligne += '1' + sep; // Qte
                                        //GB LE 05-07-2017 => FE20170320
                                        //Ligne += '' + sep;   // DLUO
                    Ligne += FormatDate(LignePackingList."Date DLC") + sep;   // DLUO
                                                                              //Ligne += '' + sep;   // LOT
                    Ligne += LignePackingList."N° de lot" + sep;   // LOT
                    Ligne += LignePackingList."Numero de Colis" + sep;   // SSCC
                                                                         //FIN GB Le 05-07-2017
                    Ligne += 'PAL' + sep;   // Type Emballage

                    //GB Le 27-01-2016 : Rajout infos Poid palette et dimensions
                    Ligne += '' + sep;   // Poids total palette
                    Ligne += '' + sep; // Longueur
                    Ligne += '' + sep; // Largeur
                    Ligne += '' + sep; // Hauteur
                                       //FIN GB Le 27-01-2016

                    // FichierEdi.WRITE(Ligne);
                    FichierEdiTxtFileContent += Ligne;

                END;

                LignesLivraison.GET(LignePackingList."N° BL", LignePackingList."N° Ligne BL");

                EcrireLigne(LignesLivraison, LEnteteLivraison, LignePackingList."Quantité Dans le colis");

                // FichierEdi.WRITE(Ligne);
                FichierEdiTxtFileContent += Ligne;

            UNTIL LignePackingList.NEXT() = 0;

        END;
    end;

    procedure EcrireLigne(var _pLigneLivre: Record "Sales Shipment Line"; _pEnteteLivraison: Record "Sales Shipment Header"; _pQte: Decimal)
    var
        LItem: Record Item;
        LCommentLine: Record "Sales Invoice Line";
    begin
        // ----------------------
        // Recherche de l'article
        // ----------------------
        LItem.GET(_pLigneLivre."No.");

        Ligne := '';
        Ligne += 'LIG' + sep;
        Ligne += FormatInteger(_pLigneLivre."Line No.") + sep;                            // No de ligne
        Ligne += _pLigneLivre."Document No." + sep;                                      // No Facture
        Ligne += _pLigneLivre."Order No." + sep;                                         // No commande
        Ligne += FormatDate(_pEnteteLivraison."Order Date") + sep;                            // Date commande client
        Ligne += FormatDate(_pEnteteLivraison."Posting Date") + sep;                          // Date livraison
        Ligne += _pEnteteLivraison."External Document No." + sep;                             // No commande client
        Ligne += FormatInteger(_pLigneLivre."EDI Line No.") + sep;                        // No de ligne cde client
        Ligne += LItem.GTIN + sep;                                                  // Gencode article
        Ligne += _pLigneLivre."No." + sep;                                                // Code de l'article
        Ligne += _pLigneLivre.Description + sep;                                          // Désignation article
        Ligne += _pLigneLivre."Description 2" + sep;                                      // Désignation article 2
        Ligne += FormatInteger(_pLigneLivre."EDI Quantity") + sep;                        // Qte Commandée en EDI
        Ligne += FormatDecimal(_pQte) + sep;                     // Qte livrée en unité de base
        Ligne += FormatInteger(0) + sep;                                                     // Nb Colis
        Ligne += FormatDecimal(_pLigneLivre."VAT %") + sep;                               // % TVA
        Ligne += FormatDecimal(_pLigneLivre."Line Discount 1 %") + sep;                         // % remise 1
        Ligne += FormatDecimal(_pLigneLivre."Line Discount 2 %") + sep;                         // % remise 2

        Ligne += FormatDecimal(_pLigneLivre."Unit Price") + sep;                          // Prix Brut
        Ligne += FormatDecimal(_pLigneLivre."Net Unit Price") + sep;                      // Prix Net
        Ligne += FormatDecimal(_pLigneLivre."VAT Base Amount") + sep;                     // Base TVA  = Montant HT

        // ------------------------------------------------------------------------------------------------
        // Recherche des commentaires associés à la ligne (Utilisé en 3,70 à revoir pour les version > 5.0)
        // ------------------------------------------------------------------------------------------------
        CLEAR(TabCommentaire);
        i := 0;

        LCommentLine.RESET();
        LCommentLine.SETRANGE("Document No.", _pLigneLivre."Document No.");
        LCommentLine.SETRANGE(Type, LCommentLine.Type::" ");
        LCommentLine.SETRANGE("Attached to Line No.", _pLigneLivre."Line No.");
        IF LCommentLine.FIND('-') THEN
            REPEAT
                i += 1;
                TabCommentaire[i] := LCommentLine.Description + ' ' + LCommentLine."Description 2";
                IF i = 5 THEN
                    LCommentLine.FIND('+');
            UNTIL LCommentLine.NEXT() = 0;
        // ---------------------------------
        // Fin de recherche des commentaires
        // ---------------------------------

        FOR i := 1 TO 5 DO
            Ligne += TabCommentaire[i] + sep;
    end;

    procedure ExportAdresseFournisseur(LEnteteLivraison: Record "Sales Shipment Header")
    begin
        // Export les données société dans la ligne d'adresse.
        // ---------------------------------------------------

        // ------------------------
        // Verification des données
        // ------------------------
        InfoSociété.TESTFIELD("Company EDI Code");

        Ligne := '';
        Ligne += 'ADR' + sep;
        Ligne += 'FOU' + sep;                        // Type adresse
        Ligne += LEnteteLivraison."No." + sep;         // No Facture
        Ligne += InfoSociété."Company EDI Code" + sep;   // Code Ean
        Ligne += InfoSociété.Name + sep;
        Ligne += InfoSociété.Address + sep;
        Ligne += InfoSociété."Address 2" + sep;
        Ligne += InfoSociété."Post Code" + sep;
        Ligne += InfoSociété.City + sep;
        Ligne += InfoSociété."Country/Region Code" + sep;
        Ligne += InfoSociété."VAT Registration No." + sep;
        Ligne += InfoSociété."Registration No." + sep;
        Ligne += InfoSociété."Stock Capital" + sep;

        // AD Le 06-09-2012
        Ligne += '' + sep;
        Ligne += InfoSociété."Legal Form" + sep;
        // FIN AD Le 06-09-2012

        //GB Le 09-08-2016  Pour être en accord avec le descripteur
        Ligne += '' + sep;
        //FIN GB


        // FichierEdi.WRITE(PurgeAccents(Ligne));
        FichierEdiTxtFileContent += PurgeAccents(Ligne);

    end;

    procedure ExportAdresseClient(LEnteteLivraison: Record "Sales Shipment Header"; TypeAdresse: Code[10]; CodeClient: Code[20])
    var
        Client: Record Customer;
    begin
        // Export les données société dans la ligne d'adresse.
        // ---------------------------------------------------

        Client.GET(CodeClient);

        // ------------------------
        // Verification des données
        // ------------------------
        Client.TESTFIELD("Customer EDI Code");


        Ligne := '';
        Ligne += 'ADR' + sep;
        Ligne += TypeAdresse + sep;             // Type adresse
        Ligne += LEnteteLivraison."No." + sep;    // No Facture
        Ligne += Client."Customer EDI Code" + sep;            // Code Ean

        IF NOT Client."Adresse Edi Spécifique" THEN
            CASE TypeAdresse OF
                'IV':
                    BEGIN
                        Ligne += LEnteteLivraison."Bill-to Name" + sep;
                        Ligne += LEnteteLivraison."Bill-to Address" + sep;
                        Ligne += LEnteteLivraison."Bill-to Address 2" + sep;
                        Ligne += LEnteteLivraison."Bill-to Post Code" + sep;
                        Ligne += LEnteteLivraison."Bill-to City" + sep;
                        Ligne += LEnteteLivraison."Bill-to Country/Region Code" + sep;
                    END;
                'BY':
                    BEGIN
                        Ligne += LEnteteLivraison."Sell-to Customer Name" + sep;
                        Ligne += LEnteteLivraison."Sell-to Address" + sep;
                        Ligne += LEnteteLivraison."Sell-to Address 2" + sep;
                        Ligne += LEnteteLivraison."Sell-to Post Code" + sep;
                        Ligne += LEnteteLivraison."Sell-to City" + sep;
                        Ligne += LEnteteLivraison."Sell-to Country/Region Code" + sep;
                    END;
                'DP':
                    BEGIN
                        Ligne += LEnteteLivraison."Ship-to Name" + sep;
                        Ligne += LEnteteLivraison."Ship-to Address" + sep;
                        Ligne += LEnteteLivraison."Ship-to Address 2" + sep;
                        Ligne += LEnteteLivraison."Ship-to Post Code" + sep;
                        Ligne += LEnteteLivraison."Ship-to City" + sep;
                        Ligne += LEnteteLivraison."Ship-to Country/Region Code" + sep;
                    END;

                ELSE
                    ERROR(Text010, TypeAdresse)
            END
        ELSE BEGIN
            Ligne += Client."EDI Name" + sep;
            Ligne += Client."EDI Address" + sep;
            Ligne += Client."EDI Address 2" + sep;
            Ligne += Client."EDI Post Code" + sep;
            Ligne += Client."EDI City" + sep;
            Ligne += Client."EDI Country/Region Code" + sep;
        END;


        Ligne += Client."VAT Registration No." + sep;
        Ligne += '' + sep;
        Ligne += '' + sep;

        // AD Le 06-09-2012
        Ligne += '' + sep;
        Ligne += '' + sep;
        // FIN AD Le 06-09-2012

        //GB Le 09-08-2016  Pour être en accord avec le descripteur
        Ligne += '' + sep;
        //FIN GB

        // FichierEdi.WRITE(PurgeAccents(Ligne));
        FichierEdiTxtFileContent += PurgeAccents(Ligne);

    end;


    procedure FormatBoolean(Value: Boolean): Text[1]
    begin
        EXIT(FORMAT(Value, 0, 2));
    end;

    procedure FormatInteger(Value: Integer): Text[30]
    begin
        EXIT(FORMAT(Value));
    end;

    procedure FormatDecimal(Value: Decimal): Text[50]
    begin
        EXIT(FORMAT(Value, 0, '<Precision,2:><Sign><Integer><Decimals><Comma,,>'));
    end;

    procedure FormatDate(Value: Date): Text[10]
    begin
        EXIT(FORMAT(Value, 0, '<Year4>-<Month,2>-<Day,2>'));
    end;

    procedure "--- Divers ---"()
    begin
    end;

    procedure PurgeAccents(chaine: Text[1024]): Text[1024]
    var
        NewChaine: Text[1024];
    begin
        NewChaine := CONVERTSTR(chaine, 'àäéèêëïîöô', 'aaeeeeiioo');
        EXIT(NewChaine);
    end;
}

