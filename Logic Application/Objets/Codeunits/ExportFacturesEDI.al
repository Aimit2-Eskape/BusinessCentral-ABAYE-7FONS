codeunit 50022 "Export Factures EDI"
{
    // FBRUN //le 03/05/2018 -> modification de fond du programme pour gerer la re-generation des facture EDI

    Permissions = TableData "Sales Invoice Header" = rm,
                  TableData "Sales Cr.Memo Header" = rm;

    trigger OnRun()
    var
        Client: Record Customer;
    begin
        ExportInvoiceEDI(0, WORKDATE, WORKDATE, '', '', '');
    end;

    var
        Text001: Label 'Voulez vous exporter les factures EDI ?';
        // FichierEdi: File;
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
        Text012: Label 'Plusieurs dans de livraison pour la facture %1. Impossible d''exporter !';
        Text100: Label 'Type facturation EDI ################1#\\';
        Text101: Label 'Code Client               ################2#\\';
        Text102: Label 'No Facture                ################3#\\';
        CUFonctionEDI: Codeunit "Fonction EDI";
        AFS: Codeunit AfsMgt;
        NomFichier: Text[254];


    procedure ExportInvoiceEDI(TypeExportation: Option "Génération","Re-Génération",Maintenance,"Génération des avoirs","Re-Génération des avoirs"; "DateDébut": Date; DateFin: Date; CodeExportation: Code[10]; FiltreFacture: Code[20]; FiltreAvoir: Code[20])
    var
        Param: Record "VN Generals Parameters";
        EnteteFacture: Record "Sales Invoice Header";
        EnteteAvoir: Record "Sales Cr.Memo Header";
        Customer: Record Customer;
    begin
        sep := ';';
        CodeFraisDEEE := '';            // Correspond au code du frais annexe de l'éco contribution

        // Lecture des informations générales
        // ----------------------------------
        InfoComptabilite.GET();
        InfoSociété.GET();

        // Test des paramétres
        // -------------------
        CASE TypeExportation OF
            TypeExportation::Génération, TypeExportation::"Génération des avoirs":   // MCO Le 06-02-2019 => FE20180730
                BEGIN
                END;
            TypeExportation::"Re-Génération", TypeExportation::"Re-Génération des avoirs": // MCO Le 06-02-2019 => FE20180730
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


        // Lecture des <> paramètres
        // -------------------------
        Param.RESET();
        Param.SETRANGE(Type, 'FIC_EDI');

        IF (TypeExportation = TypeExportation::"Re-Génération") OR (TypeExportation = TypeExportation::"Re-Génération des avoirs") THEN  // MCO Le 06-02-2019 => FE20180730
            Param.SETRANGE(Code, CodeExportation);

        //FBRUN le 03/05/2018 -> modification de fond du programme pour gerer la re-generation des facture EDI -> Nouveau code
        IF Param.FIND('-') THEN
            REPEAT
                Window.UPDATE(1, Param.Code);
                Window.UPDATE(2, '');
                Window.UPDATE(3, '');

                // Rechcerche si des clients avec ce no
                // ------------------------------------
                Customer.RESET();
                Customer.SETCURRENTKEY("Code Facturation EDI");
                Customer.SETRANGE("Code Facturation EDI", Param.Code);
                IF Customer.FIND('-') THEN
                    REPEAT
                        Window.UPDATE(2, Customer."No.");
                        Window.UPDATE(3, '');

                        // Pose des filtres sur les FACTURES
                        // ----------------
                        Customer.TESTFIELD("Date Début Export Facture EDI");
                        EnteteFacture.RESET();
                        EnteteFacture.SETFILTER("Posting Date", '%1..', Customer."Date Début Export Facture EDI");
                        EnteteFacture.SETRANGE("Sell-to Customer No.", Customer."No.");
                        // MCO Le 06-02-2019 => FE20180730
                        IF FiltreFacture <> '' THEN
                            EnteteFacture.SETRANGE("No.", FiltreFacture);
                        // FIN MCO Le 06-02-2019

                        IF TypeExportation = TypeExportation::"Re-Génération" THEN BEGIN
                            IF Customer."Date Début Export Facture EDI" > DateDébut THEN
                                EnteteFacture.SETRANGE("Posting Date", Customer."Date Début Export Facture EDI", DateFin)
                            ELSE
                                EnteteFacture.SETRANGE("Posting Date", DateDébut, DateFin);
                        END
                        ELSE
                            EnteteFacture.SETRANGE("EDI Exportation", FALSE);

                        // MCO Le 06-02-2019 => FE20180730
                        IF FiltreFacture <> '' THEN
                            EnteteFacture.SETRANGE("No.", FiltreFacture);

                        // Si génération des avoirs ou regénération des avoirs alors pas de factures
                        IF (TypeExportation = TypeExportation::"Génération des avoirs") OR (TypeExportation = TypeExportation::"Re-Génération des avoirs") THEN
                            EnteteFacture.SETRANGE("No.", 'NEPASEXPORTER');
                        // FIN MCO Le 06-02-2019






                        // Pose des filtres sur les  AVOIRS
                        // ----------------

                        EnteteAvoir.RESET();
                        EnteteAvoir.SETFILTER("Posting Date", '%1..', Customer."Date Début Export Facture EDI");
                        EnteteAvoir.SETRANGE("Sell-to Customer No.", Customer."No.");
                        // MCO Le 06-02-2019 => FE20180730
                        IF FiltreAvoir <> '' THEN
                            EnteteAvoir.SETRANGE("No.", FiltreAvoir);
                        // FIN MCO Le 06-02-2019

                        // MCO Le 06-02-2019 => FE20180730
                        IF (TypeExportation = TypeExportation::"Re-Génération") OR (TypeExportation = TypeExportation::"Re-Génération des avoirs") THEN
                        //IF TypeExportation=TypeExportation::"Re-Génération" THEN
                        // MCO Le 06-02-2019 => FE20180730
                        BEGIN
                            IF Customer."Date Début Export Facture EDI" > DateDébut THEN
                                EnteteAvoir.SETRANGE("Posting Date", Customer."Date Début Export Facture EDI", DateFin)
                            ELSE
                                EnteteAvoir.SETRANGE("Posting Date", DateDébut, DateFin);
                        END
                        ELSE
                            EnteteAvoir.SETRANGE("EDI Exportation", FALSE);


                        IF NOT Customer."Envoyer Les Avoirs par EDI" THEN
                            EnteteAvoir.SETRANGE("No.", '------');

                        // Exportation des données pour les filtres
                        // ----------------------------------------

                        RechercheFactureAvoir(Customer."Code Facturation EDI", EnteteFacture, EnteteAvoir);
                    UNTIL Customer.NEXT() = 0;
            UNTIL Param.NEXT() = 0;




        //Encien code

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
                  Window.UPDATE(2, '');
                  Window.UPDATE(3, '');
        
                  // Rechcerche si des clients avec ce no
                  // ------------------------------------
                  Customer.RESET();
                  Customer.SETCURRENTKEY("Code Facturation EDI");
                  Customer.SETRANGE("Code Facturation EDI", Param.Code);
                  IF Customer.FIND('-') THEN
                    REPEAT
                      Window.UPDATE(2, Customer."No.");
                      Window.UPDATE(3, '');
        
                      // Pose des filtres
                      // ----------------
                      Customer.TESTFIELD("Date Début Export Facture EDI");
                      EnteteFacture.RESET();
                      EnteteFacture.SETFILTER("Posting Date", '%1..', Customer."Date Début Export Facture EDI");
                      EnteteFacture.SETRANGE("Sell-to Customer No.", Customer."No.");
                      //EnteteFacture.SETRANGE("Document Code", 'CDI');
        
                      EnteteFacture.SETRANGE("EDI Exportation", FALSE);
        
                      EnteteAvoir.RESET();
                      EnteteAvoir.SETFILTER("Posting Date", '%1..', Customer."Date Début Export Facture EDI");
                      EnteteAvoir.SETRANGE("Sell-to Customer No.", Customer."No.");
                      // MC Le 18-06-2013 => C'était en commentaire
                      EnteteAvoir.SETRANGE("EDI Exportation", FALSE);
                      // FIN MC Le 18-06-2013
        
        
                      IF NOT Customer."Envoyer Les Avoirs par EDI" THEN // AD Le 04-07-2014 =>
                         EnteteAvoir.SETRANGE("No.", '------');
        
                      IF UPPERCASE(USERID) = 'DOM\ADAGOIS' THEN
                        BEGIN
                         EnteteFacture.SETFILTER("No.", '%1|%2|%3|%4', 'FV-15-00035dsd', 'FVE-14005725dsds', 'FVE-14006816ds','FVE-14002472dsds');
                         EnteteFacture.SETRANGE("Posting Date");
                         EnteteFacture.SETRANGE("EDI Exportation");
        
        
                         EnteteAvoir.SETFILTER("No.", '%1|%2|%3', 'AV-15-00014', 'AV-15-00017','AVEWWWW');
                         //EnteteAvoir.SETFILTER("No.", '%1', 'AVE-14002492');
                         EnteteAvoir.SETRANGE("Posting Date");
                         EnteteAvoir.SETRANGE("EDI Exportation");
        
                        END;
        
        
                      // Exportation des données pour les filtres
                      // ----------------------------------------
        
                      RechercheFactureAvoir(Customer."Code Facturation EDI", EnteteFacture, EnteteAvoir);
                    UNTIL Customer.NEXT() = 0;
                UNTIL Param.NEXT() = 0;
        
        
        
        
            END;
          // ##########################################
          // Re-Génrétaion des factures avoirs demandés
          // ##########################################
          TypeExportation::"Re-Génération" :
            BEGIN
              // Pose des filtres
              // ----------------
              EnteteFacture.RESET();
              EnteteFacture.SETRANGE("Posting Date", DateDébut, DateFin);
              EnteteFacture.SETFILTER("No.", '%1|%2', 'FVE-13002219', 'FVE-13002220');
              //EnteteFacture.SETRANGE("Code Export EDI", CodeExportation);
              //EnteteFacture.SETRANGE("Export EDI", TRUE);
        
              EnteteAvoir.RESET();
              EnteteAvoir.SETRANGE("Posting Date", DateDébut, DateFin);
              //EnteteAvoir.SETRANGE("Code Export EDI", xxxxxx);
              //EnteteAvoir.SETRANGE("Export EDI", TRUE);
        
              // Exportation des données pour les filtres
              // ----------------------------------------
              RechercheFactureAvoir(CodeExportation, EnteteFacture, EnteteAvoir);
        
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

    procedure RechercheFactureAvoir(LCodeExportation: Code[10]; var LEnteteFacture: Record "Sales Invoice Header"; var LEnteteAvoir: Record "Sales Cr.Memo Header")
    var
        _customer: Record Customer;
        TempBlob: Codeunit "Temp Blob";
    begin


        // Aucune facture ni avoir à exporter
        // ----------------------------------
        IF (LEnteteFacture.COUNT = 0) AND (LEnteteAvoir.COUNT = 0) THEN
            EXIT;

        // Ouverture du fichier EDI
        // ------------------------
        OuvrirFichierEdi(LCodeExportation);

        // Export des données
        // ------------------
        IF LEnteteFacture.FIND('-') THEN
            REPEAT
                Window.UPDATE(2, LEnteteFacture."Sell-to Customer No.");
                Window.UPDATE(3, LEnteteFacture."No.");
                ExportFacture(LEnteteFacture, LCodeExportation);
            UNTIL LEnteteFacture.NEXT() = 0;

        IF LEnteteAvoir.FIND('-') THEN
            REPEAT
                Window.UPDATE(2, LEnteteAvoir."Sell-to Customer No.");
                Window.UPDATE(3, LEnteteAvoir."No.");
                ExportAvoir(LEnteteAvoir, LCodeExportation);
            UNTIL LEnteteFacture.NEXT() = 0;

        // Fermeture du fichier EDI
        // ------------------------
        // FichierEdi.CLOSE;
        TempBlob.CreateOutStream(FichierEdiOutStr);
        FichierEdiOutStr.WriteText(FichierEdiTxtFileContent);
        TempBlob.CreateInStream(FichierEdiInStr);

        AFS.CreateFile(NomFichier, FichierEdiInStr);

    end;

    procedure ExportFacture(LEnteteFacture: Record "Sales Invoice Header"; LCodeExportation: Code[10])
    var
        "Payment Method": Record "Payment Method";
        SalesInvLine: Record "Sales Invoice Line";
        "Sales Comment Line": Record "Sales Comment Line";
        "Shipment Invoiced": Record "Shipment Invoiced";
        "Sales Shipment Header": Record "Sales Shipment Header";
        CustAmount: Decimal;
        AmountInclVAT: Decimal;
        InvDiscAmount: Decimal;
        VATAmount: Decimal;
        LineQty: Decimal;
        VATPercentage: Decimal;
        NoBl: Code[20];
        Client: Record Customer;
        LCompany: Record "Company Information";
    begin

        Ligne := '';

        // ------------------------
        // Verification des données
        // ------------------------
        //LEnteteFacture.TESTFIELD("External Document No.");
        //LEnteteFacture.TESTFIELD("Your Reference");

        // ----------------------------
        // Lecture du mode de règlement
        // ----------------------------
        "Payment Method".GET(LEnteteFacture."Payment Method Code");
        "Payment Method".TESTFIELD("EDI Code");

        // ---------------------------
        // Recherche du 1er BL associé
        // ---------------------------
        "Shipment Invoiced".INIT();
        "Shipment Invoiced".RESET();
        "Shipment Invoiced".SETRANGE("Invoice No.", LEnteteFacture."No.");
        NoBl := 'XXX';
        IF "Shipment Invoiced".FINDFIRST() THEN
            REPEAT
                IF NoBl = 'XXX' THEN
                    NoBl := "Shipment Invoiced"."Shipment No.";

                IF NoBl <> "Shipment Invoiced"."Shipment No." THEN
                    MESSAGE(Text009, LEnteteFacture."No.", 0);

            UNTIL "Shipment Invoiced".NEXT() = 0;

        IF "Shipment Invoiced".FINDFIRST() THEN
            "Sales Shipment Header".GET("Shipment Invoiced"."Shipment No.");

        Client.GET(LEnteteFacture."Invoice Customer No.");
        LCompany.GET();

        Ligne += 'ENT' + sep;
        Ligne += LCompany."Company EDI Code" + sep;
        //Ligne += Client."Customer EDI Code" + sep;  // AD Le 22-11-2014 => Pas utilisé chez SAVEBAG

        Ligne += LEnteteFacture."No." + sep;                    // No facture

        Ligne += "Sales Shipment Header"."External Document No." + sep;  // No Commande client
        Ligne += CUFonctionEDI.FormatDate(LEnteteFacture."Posting Date") + sep;   // Date Facture
        Ligne += CUFonctionEDI.FormatDate(LEnteteFacture."Order Date") + sep;     // Date Commande
        Ligne += "Sales Shipment Header"."No." + sep;                                      // No Bl
        Ligne += CUFonctionEDI.FormatDate("Sales Shipment Header"."Posting Date") + sep; // Date Bl
        Ligne += CUFonctionEDI.FormatDate(LEnteteFacture."Due Date") + sep;   // Date d'échéance

        Ligne += "Payment Method"."EDI Code" + sep;          // Code Mode de reglement
        Ligne += "Payment Method".Description + sep;            // Libelle Mode de reglement

        IF LEnteteFacture."Currency Code" = '' THEN
            Ligne += InfoComptabilite."LCY Code" + sep            // Code Devise
        ELSE
            Ligne += LEnteteFacture."Currency Code" + sep;        // Code Devise

        Ligne += '0' + sep;                                     // Frais
        Ligne += '0' + sep;                                     // Frais de port
        Ligne += '0' + sep;                                     // Escompte
        Ligne += '0' + sep;                                     // % Remise 1
        Ligne += '0' + sep;                                     // Montant Remise 1
        Ligne += '0' + sep;                                     // % Remise 2
        Ligne += '0' + sep;                                     // Montant Remise 2

        // ----------------------------------------------------------------------------
        // Calcul des montants TVA - TTC - HT (Basé sur le F9 des facture enregistrées)
        // ----------------------------------------------------------------------------
        SalesInvLine.RESET();
        SalesInvLine.SETRANGE("Document No.", LEnteteFacture."No.");
        SalesInvLine.SETFILTER(Type, '>0');
        SalesInvLine.SETFILTER(Quantity, '<>0');// AD Le 22-01-2013
        IF SalesInvLine.FIND('-') THEN
            REPEAT
                CustAmount := CustAmount + SalesInvLine.Amount;
                AmountInclVAT := AmountInclVAT + SalesInvLine."Amount Including VAT";
                IF LEnteteFacture."Prices Including VAT" THEN
                    InvDiscAmount := InvDiscAmount + SalesInvLine."Inv. Discount Amount" / (1 + SalesInvLine."VAT %" / 100)
                ELSE
                    InvDiscAmount := InvDiscAmount + SalesInvLine."Inv. Discount Amount";
                LineQty := LineQty + SalesInvLine.Quantity;
                IF SalesInvLine."VAT %" <> VATPercentage THEN
                    IF VATPercentage = 0 THEN
                        VATPercentage := SalesInvLine."VAT %"
                    ELSE
                        VATPercentage := -1;
            UNTIL SalesInvLine.NEXT() = 0;
        VATAmount := AmountInclVAT - CustAmount;
        InvDiscAmount := ROUND(InvDiscAmount, 0.01);

        // --------------------------
        // FIN du calcul des montants
        // --------------------------

        Ligne += CUFonctionEDI.FormatDecimal(VATPercentage) + sep;          // % de TVA si unique sinon -1
        Ligne += CUFonctionEDI.FormatDecimal(CustAmount) + sep;             // Base TVA
        Ligne += CUFonctionEDI.FormatDecimal(VATAmount) + sep;              // Montant TVA
        Ligne += CUFonctionEDI.FormatDecimal(0) + sep;                      // Montant Accompte
        Ligne += CUFonctionEDI.FormatDecimal(CustAmount) + sep;             // Base HT
        Ligne += CUFonctionEDI.FormatDecimal(AmountInclVAT) + sep;          // Montant TTC
        Ligne += CUFonctionEDI.FormatDecimal(AmountInclVAT) + sep;          // Net a payer

        Ligne += '0' + sep;                                     // Nb Colis

        // ------------------------
        // Recherche des commentaires
        // ------------------------
        CLEAR(TabCommentaire);
        i := 0;

        "Sales Comment Line".RESET();
        "Sales Comment Line".SETRANGE("Document Type", "Sales Comment Line"."Document Type"::"Posted Invoice");
        "Sales Comment Line".SETRANGE("No.", LEnteteFacture."No.");
        "Sales Comment Line".SETRANGE("Sales Comment Line"."Print Invoice", TRUE);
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

        // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
        FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

        // ----------------------------
        // Export des Lignes de remises
        // ----------------------------
        ExportRemiseEnteteFacture(LEnteteFacture);

        // ---------------------------
        // Export des Lignes d'adresse
        // ---------------------------
        ExportAdresseFournisseur(LEnteteFacture."No.");
        ExportAdresseClientFacture(LEnteteFacture, 'IV', LEnteteFacture."bill-to Customer No.");
        ExportAdresseClientFacture(LEnteteFacture, 'BY', LEnteteFacture."Sell-to Customer No.");
        ExportAdresseClientFacture(LEnteteFacture, 'DP', LEnteteFacture."Sell-to Customer No.");

        // -----------------------------
        // Export des lignes de factures
        // -----------------------------

        ExportLignesFacture(LEnteteFacture);

        LEnteteFacture."EDI Exportation" := TRUE;
        LEnteteFacture."EDI Exportation Date" := TODAY;
        LEnteteFacture."EDI Exportation Time" := TIME;
        LEnteteFacture."EDI Exportation User" := USERID;
        LEnteteFacture."EDI Exportation Code" := LCodeExportation;
        LEnteteFacture.MODIFY();
    end;

    procedure ExportRemiseEnteteFacture(LEnteteFacture: Record "Sales Invoice Header")
    var
        LignesFacture: Record "Sales Invoice Line";
        "Item Charge": Record 5800;
        MtPort: Decimal;
    begin
        // Export des remises et charges de la factures
        // ############################################

        // ------------------------
        // Export des frais de port
        // ------------------------
        LignesFacture.RESET();
        //LignesFacture.SETCURRENTKEY("Document No.",Type,"No.");

        LignesFacture.SETRANGE("Document No.", LEnteteFacture."No.");
        LignesFacture.SETRANGE(Type, LignesFacture.Type::"G/L Account");
        LignesFacture.SETFILTER(Description, '%1', '@*PORT*');
        MtPort := 0;
        IF LignesFacture.FINDFIRST() THEN
            REPEAT
                MtPort += LignesFacture.Amount;
            UNTIL LignesFacture.NEXT() = 0;

        IF MtPort <> 0 THEN BEGIN
            Ligne := '';
            Ligne += 'REE' + sep;
            Ligne += LEnteteFacture."No." + sep;                                      // No Facture
            Ligne += 'C' + sep;                                                       // Type
            Ligne += '1' + sep;                                                        // Ordre
            Ligne += 'FC' + sep;                                                       // Code remise  ++ ICI FRAIS DE PORT ++
            Ligne += 'FRAIS DE PORT' + sep;                                            // Libellé remise  ++ ICI FRAIS DE PORT ++
            Ligne += '0' + sep;                                                        // % Remise 1
            Ligne += '0' + sep;                                                        // % Remise 2
            Ligne += '0' + sep;                                                        // % Remise 3
            Ligne += '0' + sep;                                                        // % Remise 4
            Ligne += 'V' + sep;                                                        // Valeur ou pourcentage
            Ligne += '0' + sep;                                                        // Base du pourcentage
            Ligne += CUFonctionEDI.FormatDecimal(MtPort) + sep;                        // Montant
            Ligne += CUFonctionEDI.FormatDecimal(MtPort) + sep;                        // Prix

            // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
            FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

        END;


        // -----------------
        // Export de la DEEE
        // -----------------
        IF CodeFraisDEEE <> '' THEN BEGIN
            // Recherche du libellé du frais DEEE
            // ----------------------------------
            IF NOT "Item Charge".GET(CodeFraisDEEE) THEN
                ERROR(Text011, CodeFraisDEEE);

            // Recherche du montant des lignes
            // -------------------------------
            LignesFacture.RESET();
            LignesFacture.SETCURRENTKEY("Document No.", Type, "No.");
            LignesFacture.SETRANGE("Document No.", LEnteteFacture."No.");
            LignesFacture.SETFILTER(Type, '%1|%2', LignesFacture.Type::"Charge (Item)", LignesFacture.Type::Resource);
            LignesFacture.SETRANGE("No.", "Item Charge"."No.");
            LignesFacture.CALCSUMS(Amount);
            IF LignesFacture.Amount <> 0 THEN BEGIN
                Ligne := '';
                Ligne += 'REE' + sep;
                Ligne += LEnteteFacture."No." + sep;                                      // No Facture
                Ligne += 'C' + sep;                                                       // Type
                Ligne += '1' + sep;                                                        // Ordre
                Ligne += 'DEEE' + sep;                                                     // Code remise  ++ ICI FRAIS DEEE ++
                Ligne += "Item Charge".Description + sep;                                  // Libellé remise  ++ ICI FRAIS DEEE ++
                Ligne += '0' + sep;                                                        // % Remise 1
                Ligne += '0' + sep;                                                        // % Remise 2
                Ligne += '0' + sep;                                                        // % Remise 3
                Ligne += '0' + sep;                                                        // % Remise 4
                Ligne += 'V' + sep;                                                        // Valeur ou pourcentage
                Ligne += '0' + sep;                                                        // Base du pourcentage
                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture.Amount) + sep;                        // Montant
                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture.Amount) + sep;                        // Prix

                // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
                FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);
            END;
        END;
    end;

    procedure ExportLignesFacture(LEnteteFacture: Record "Sales Invoice Header")
    var
        LignesFacture: Record "Sales Invoice Line";
        "Shipment Invoiced": Record "Shipment Invoiced";
        "Sales Shipment Header": Record "Sales Shipment Header";
        Item: Record Item;
        CommentLine: Record "Sales Invoice Line";
        LineNo: Integer;
        LigneFactureAttach: Record "Sales Invoice Line";
        LMtDEEE: Decimal;
    begin

        LineNo := 0;

        LignesFacture.RESET();
        LignesFacture.SETRANGE("Document No.", LEnteteFacture."No.");
        LignesFacture.SETRANGE(Type, LignesFacture.Type::Item);
        LignesFacture.SETFILTER("No.", '<>%1', 'PORT');
        LignesFacture.SETFILTER(Quantity, '>%1', 0); // AD Le 17-10-2012
        // +++ SPECIF SIDAMO => PORT EN TANT QU'ARTICLE +++
        IF LignesFacture.FIND('-') THEN
            REPEAT

                // ---------------------------
                // Recherche du 1er BL associé
                // ---------------------------
                "Shipment Invoiced".INIT();
                "Shipment Invoiced".RESET();
                "Shipment Invoiced".SETRANGE("Invoice No.", LignesFacture."Document No.");
                "Shipment Invoiced".SETRANGE("Invoice Line No.", LignesFacture."Line No.");
                IF "Shipment Invoiced".COUNT > 1 THEN
                    MESSAGE(Text009, LignesFacture."Document No.", LignesFacture."Line No.");

                IF "Shipment Invoiced".FIND('-') THEN
                    "Sales Shipment Header".GET("Shipment Invoiced"."Shipment No.");


                // ------------------------------------
                // Calcul de la DEEE attaché à la ligne
                // ------------------------------------
                LMtDEEE := 0;
                IF CodeFraisDEEE <> '' THEN BEGIN
                    // Recherche de la ligne de facture
                    // --------------------------------
                    LigneFactureAttach.RESET();
                    LigneFactureAttach.SETRANGE("Document No.", LEnteteFacture."No.");
                    LigneFactureAttach.SETFILTER(Type, '%1|%2', LigneFactureAttach.Type::"Charge (Item)",
                              LigneFactureAttach.Type::Resource);
                    LigneFactureAttach.SETRANGE("No.", CodeFraisDEEE);
                    LigneFactureAttach.SETRANGE("Attached to Line No.", LignesFacture."Line No.");

                    IF LigneFactureAttach.FIND('-') THEN BEGIN
                        LMtDEEE += LigneFactureAttach."Unit Price";
                    END;
                END;



                // ----------------------
                // Recherche de l'article
                // ----------------------
                Item.GET(LignesFacture."No.");

                LineNo += 1;

                Ligne := '';
                Ligne += 'LIG' + sep;
                Ligne += CUFonctionEDI.FormatInteger(LineNo) + sep;                            // No de ligne
                Ligne += LignesFacture."Document No." + sep;                                      // No Facture
                Ligne += "Sales Shipment Header"."External Document No." + sep;                    // No commande client
                                                                                                   //Ligne += "Sales Shipment Header"."Your Reference" + sep;                    // No commande client
                Ligne += CUFonctionEDI.FormatDate("Sales Shipment Header"."Order Date") + sep;                   // Date commande client
                Ligne += "Sales Shipment Header"."No." + sep;                                      // No commande client
                Ligne += CUFonctionEDI.FormatDate("Sales Shipment Header"."Posting Date") + sep;                 // Date commande client
                Ligne += getGenCod(LignesFacture."No.", LignesFacture."Variant Code", LignesFacture.Gencod) + sep;                                     // Gencode article
                Ligne += LignesFacture."No." + sep;                                                // Code de l'article
                Ligne += LignesFacture.Description + sep;                                          // Désignation article
                Ligne += LignesFacture."Description 2" + sep;                                      // Désignation article 2
                Ligne += CUFonctionEDI.FormatInteger(0) + sep;                                                   // Qte Commandée en EDI *** NON GERE ***
                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Quantity (Base)") + sep;                     // Qte Facturée en unité de base
                Ligne += CUFonctionEDI.FormatInteger(0) + sep;                                                   // Qte Livrée en EDI *** NON GERE ***
                                                                                                                 // AD Le 22-11-2014 => SAVEBAG
                                                                                                                 //Ligne += CUFonctionEDI.FormatDecimal(LignesFacture.Quantity) + sep;                              // Qte Facturée en nb unité
                Ligne += CUFonctionEDI.FormatDecimal(0) + sep;
                // FIN AD Le 22-11-2014

                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."VAT %") + sep;                               // % TVA

                Ligne += CUFonctionEDI.FormatDecimal(LMtDEEE) + sep;                     // Rustine pour Leroy merlin qui veut le mt d
                Ligne += CUFonctionEDI.FormatDecimal(0) + sep;                                                   // % remise 2

                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Unit Price") + sep;                          // Prix Brut


                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Net Unit Price") + sep;                    // Prix Net

                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."VAT Base Amount") + sep;                     // Base TVA  = Montant HT
                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Amount Including VAT" -
                                       LignesFacture."VAT Base Amount") + sep;                     // Montant TVA
                Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Amount Including VAT") + sep;                // Montant TTC

                // ------------------------------------------------------------------------------------------------
                // Recherche des commentaires associés à la ligne (Utilisé en 3,70 à revoir pour les version > 5.0)
                // ------------------------------------------------------------------------------------------------
                CLEAR(TabCommentaire);
                i := 0;

                CommentLine.RESET();
                CommentLine.SETRANGE("Document No.", LignesFacture."Document No.");
                CommentLine.SETRANGE(Type, CommentLine.Type::" ");
                CommentLine.SETRANGE("Attached to Line No.", LignesFacture."Line No.");
                IF CommentLine.FIND('-') THEN
                    REPEAT
                        i += 1;
                        TabCommentaire[i] := CommentLine.Description + ' ' + CommentLine."Description 2";
                        IF i = 5 THEN
                            CommentLine.FIND('+');
                    UNTIL CommentLine.NEXT() = 0;
                // ---------------------------------
                // Fin de recherche des commentaires
                // ---------------------------------

                FOR i := 1 TO 5 DO
                    Ligne += TabCommentaire[i] + sep;

                // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
                FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

                ExportRemiseLigneFacture(LEnteteFacture, LignesFacture);


            UNTIL LignesFacture.NEXT() = 0;
    end;

    procedure ExportRemiseLigneFacture(LEnteteFacture: Record "Sales Invoice Header"; LLigneFacture: Record "Sales Invoice Line")
    var
        LigneFactureAttach: Record "Sales Invoice Line";
        "Item Charge": Record 5800;
    begin
        // Export des remises et charges de la ligne de factures
        // #####################################################


        // -------------------------
        // Export des remises 1 et 2
        // -------------------------
        // AD Le 13-02-2009 => WORMS -> 1 seule remise
        IF LLigneFacture."Line Discount %" <> 0 THEN BEGIN
            Ligne := '';
            Ligne += 'REL' + sep;
            Ligne += LEnteteFacture."No." + sep;                                      // No Facture
            Ligne += 'A' + sep;                                                       // Type
            Ligne += '1' + sep;                                                        // Ordre
            Ligne += 'TD' + sep;                                                       // Code remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += 'REMISE COMMERCIALE' + sep;                                       // Libellé remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += CUFonctionEDI.FormatDecimal(LLigneFacture."Line Discount 1 %") + sep;             // % Remise 1
            Ligne += '0' + sep;                                                        // % Remise 2
            Ligne += '0' + sep;                                                        // % Remise 3
            Ligne += '0' + sep;                                                        // % Remise 4
            Ligne += 'P' + sep;                                                        // Valeur ou pourcentage
            Ligne += '0' + sep;                                                        // Base du pourcentage
            Ligne += '0' + sep;                                                        // Montant
            Ligne += CUFonctionEDI.FormatDecimal(LLigneFacture."Unit Price" *
                LLigneFacture."Line Discount 1 %" / 100) + sep;   // Prix

            // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
            FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

        END;

        IF LLigneFacture."Line Discount 2 %" <> 0 THEN BEGIN
            Ligne := '';
            Ligne += 'REL' + sep;
            Ligne += LEnteteFacture."No." + sep;                                      // No Facture
            Ligne += 'A' + sep;                                                       // Type
            Ligne += '2' + sep;                                                        // Ordre
            Ligne += 'TD' + sep;                                                       // Code remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += 'REMISE COMMERCIALE' + sep;                                       // Libellé remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += CUFonctionEDI.FormatDecimal(LLigneFacture."Line Discount 2 %") + sep;                 // % Remise 1
            Ligne += '0' + sep;                                                        // % Remise 2
            Ligne += '0' + sep;                                                        // % Remise 3
            Ligne += '0' + sep;                                                        // % Remise 4
            Ligne += 'P' + sep;                                                        // Valeur ou pourcentage
            Ligne += '0' + sep;                                                        // Base du pourcentage
            Ligne += '0' + sep;                                                        // Montant
            Ligne += CUFonctionEDI.FormatDecimal((LLigneFacture."Unit Price" * (1 -
                  LLigneFacture."Line Discount 1 %" / 100)) - LLigneFacture."Net Unit Price");


            // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
            FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);
        END;

        IF LLigneFacture."Line Discount 3 %" <> 0 THEN BEGIN
            ERROR('Remise 3 a gérer');
            Ligne := '';
            Ligne += 'REL' + sep;
            Ligne += LEnteteFacture."No." + sep;                                      // No Facture
            Ligne += 'A' + sep;                                                       // Type
            Ligne += '3' + sep;                                                        // Ordre
            Ligne += 'TD' + sep;                                                       // Code remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += 'REMISE COMMERCIALE' + sep;                                       // Libellé remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += CUFonctionEDI.FormatDecimal(LLigneFacture."Line Discount 3 %") + sep;                 // % Remise 1
            Ligne += '0' + sep;                                                        // % Remise 2
            Ligne += '0' + sep;                                                        // % Remise 3
            Ligne += '0' + sep;                                                        // % Remise 4
            Ligne += 'P' + sep;                                                        // Valeur ou pourcentage
            Ligne += '0' + sep;                                                        // Base du pourcentage
            Ligne += '0' + sep;                                                        // Montant
            Ligne += CUFonctionEDI.FormatDecimal((LLigneFacture."Unit Price" * (1 -
                LLigneFacture."Line Discount 2 %" / 100)) - LLigneFacture."Net Unit Price");


            // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
            FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);
        END;



        // ------------------------------------
        // Export de la DEEE attaché à la ligne
        // ------------------------------------
        IF CodeFraisDEEE <> '' THEN BEGIN
            // Recherche du libellé du frais DEEE
            // ----------------------------------
            IF NOT "Item Charge".GET(CodeFraisDEEE) THEN
                ERROR(Text011, CodeFraisDEEE);

            // Recherche de la ligne de facture
            // --------------------------------
            LigneFactureAttach.RESET();
            LigneFactureAttach.SETRANGE("Document No.", LEnteteFacture."No.");
            LigneFactureAttach.SETFILTER(Type, '%1|%2', LigneFactureAttach.Type::"Charge (Item)",
                      LigneFactureAttach.Type::Resource);
            LigneFactureAttach.SETRANGE("No.", "Item Charge"."No.");
            LigneFactureAttach.SETRANGE("Attached to Line No.", LLigneFacture."Line No.");

            IF LigneFactureAttach.FIND('-') THEN BEGIN
                Ligne := '';
                Ligne += 'REL' + sep;
                Ligne += LEnteteFacture."No." + sep;                                      // No Facture
                Ligne += 'C' + sep;                                                       // Type
                Ligne += '1' + sep;                                                        // Ordre
                Ligne += 'DEEE' + sep;                                                     // Code remise  ++ ICI FRAIS DEEE ++
                Ligne += "Item Charge".Description + sep;                                  // Libellé remise  ++ ICI FRAIS DEEE ++
                Ligne += '0' + sep;                                                        // % Remise 1
                Ligne += '0' + sep;                                                        // % Remise 2
                Ligne += '0' + sep;                                                        // % Remise 3
                Ligne += '0' + sep;                                                        // % Remise 4
                Ligne += 'V' + sep;                                                        // Valeur ou pourcentage
                Ligne += '0' + sep;                                                        // Base du pourcentage
                Ligne += CUFonctionEDI.FormatDecimal(LigneFactureAttach.Amount) + sep;                        // Montant
                Ligne += CUFonctionEDI.FormatDecimal(LigneFactureAttach."Net Unit Price") + sep;                        // Prix

                // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
                FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);
            END;
        END;
    end;

    procedure ExportAvoir(LEnteteAvoir: Record "Sales Cr.Memo Header"; LCodeExportation: Code[20])
    var
        "Payment Method": Record "Payment Method";
        SalesCreLine: Record 115;
        "Sales Comment Line": Record "Sales Comment Line";
        CustAmount: Decimal;
        AmountInclVAT: Decimal;
        InvDiscAmount: Decimal;
        VATAmount: Decimal;
        LineQty: Decimal;
        VATPercentage: Decimal;
        Client: Record Customer;
        LCompany: Record "Company Information";
        LEntFac: Record "Sales Invoice Header";
        "LfactureLettrée": Code[20];
    begin

        Ligne := '';

        // ------------------------
        // Verification des données
        // ------------------------
        //LEnteteFacture.TESTFIELD("External Document No.");
        //LEnteteFacture.TESTFIELD("Your Reference");

        // ----------------------------
        // Lecture du mode de règlement
        // ----------------------------
        "Payment Method".INIT();
        IF "Payment Method".GET(LEnteteAvoir."Payment Method Code") THEN
            "Payment Method".TESTFIELD("EDI Code");


        Client.GET(LEnteteAvoir."Invoice Customer No.");
        // MC Le 18-06-2013 => Comme les factures
        LCompany.GET();
        // FIN MC Le 18-06-2013 => Comme les factures

        Ligne += 'ENT' + sep;
        // MC Le 18-06-2013 => Comme les factures
        Ligne += LCompany."Company EDI Code" + sep;
        //Ligne += Client."Customer EDI Code" + sep;   // AD Le 22-11-2014 => Pas utilisé chez SAVEBAG
        //Ligne += 'Destinataire' + sep;
        // FIN MC Le 18-06-2013 => Comme les factures
        Ligne += LEnteteAvoir."No." + sep;                    // No facture

        Ligne += LEnteteAvoir."External Document No." + sep;  // No Commande client
        //Ligne += LEnteteAvoir."Your Reference" + sep;  // No Commande client

        Ligne += CUFonctionEDI.FormatDate(LEnteteAvoir."Posting Date") + sep;   // Date Facture
        Ligne += CUFonctionEDI.FormatDate(LEnteteAvoir."Posting Date") + sep;     // Date Commande

        //IF NOT Client."Transmission Financière EDI" THEN // AD Le 06-08-2014 => Mis en commentaire
        //  LEnteteAvoir.TESTFIELD("Applies-to Doc. No.");


        IF LEnteteAvoir."EDi Source Invoice No." <> '' THEN
            LfactureLettrée := LEnteteAvoir."EDi Source Invoice No."
        ELSE
            LfactureLettrée := LEnteteAvoir."Applies-to Doc. No.";

        Ligne += LfactureLettrée + sep;                                        // No Bl
        IF LEntFac.GET(LfactureLettrée) THEN
            Ligne += CUFonctionEDI.FormatDate(LEntFac."Posting Date") + sep
        ELSE
            Ligne += '' + sep;                                        // Date Bl
        Ligne += CUFonctionEDI.FormatDate(LEnteteAvoir."Due Date") + sep;     // Date d'échéance

        Ligne += "Payment Method"."EDI Code" + sep;          // Code Mode de reglement
        Ligne += "Payment Method".Description + sep;            // Libelle Mode de reglement

        IF LEnteteAvoir."Currency Code" = '' THEN
            Ligne += InfoComptabilite."LCY Code" + sep            // Code Devise
        ELSE
            Ligne += LEnteteAvoir."Currency Code" + sep;        // Code Devise

        Ligne += '0' + sep;                                     // Frais
        Ligne += '0' + sep;                                     // Frais de port
        Ligne += '0' + sep;                                     // Escompte
        Ligne += '0' + sep;                                     // % Remise 1
        Ligne += '0' + sep;                                     // Montant Remise 1
        Ligne += '0' + sep;                                     // % Remise 2
        Ligne += '0' + sep;                                     // Montant Remise 2

        // ----------------------------------------------------------------------------
        // Calcul des montants TVA - TTC - HT (Basé sur le F9 des facture enregistrées)
        // ----------------------------------------------------------------------------
        SalesCreLine.RESET();
        SalesCreLine.SETRANGE("Document No.", LEnteteAvoir."No.");
        SalesCreLine.SETFILTER(Type, '>0');
        SalesCreLine.SETFILTER(Quantity, '<>0');// AD Le 22-01-2013
        IF SalesCreLine.FIND('-') THEN
            REPEAT
                CustAmount := CustAmount + SalesCreLine.Amount;
                AmountInclVAT := AmountInclVAT + SalesCreLine."Amount Including VAT";
                IF LEnteteAvoir."Prices Including VAT" THEN
                    InvDiscAmount := InvDiscAmount + SalesCreLine."Inv. Discount Amount" / (1 + SalesCreLine."VAT %" / 100)
                ELSE
                    InvDiscAmount := InvDiscAmount + SalesCreLine."Inv. Discount Amount";
                LineQty := LineQty + SalesCreLine.Quantity;
                IF SalesCreLine."VAT %" <> VATPercentage THEN
                    IF VATPercentage = 0 THEN
                        VATPercentage := SalesCreLine."VAT %"
                    ELSE
                        VATPercentage := -1;
            UNTIL SalesCreLine.NEXT() = 0;
        VATAmount := AmountInclVAT - CustAmount;
        InvDiscAmount := ROUND(InvDiscAmount, 0.01);

        // --------------------------
        // FIN du calcul des montants
        // --------------------------

        Ligne += CUFonctionEDI.FormatDecimal(VATPercentage) + sep;          // % de TVA si unique sinon -1
        Ligne += CUFonctionEDI.FormatDecimal(CustAmount * -1) + sep;             // Base TVA
        Ligne += CUFonctionEDI.FormatDecimal(VATAmount * -1) + sep;              // Montant TVA
        Ligne += CUFonctionEDI.FormatDecimal(0) + sep;                      // Montant Accompte
        Ligne += CUFonctionEDI.FormatDecimal(CustAmount * -1) + sep;             // Base HT
        Ligne += CUFonctionEDI.FormatDecimal(AmountInclVAT * -1) + sep;          // Montant TTC
        Ligne += CUFonctionEDI.FormatDecimal(AmountInclVAT * -1) + sep;          // Net a payer

        Ligne += '0' + sep;                                     // Nb Colis

        // ------------------------
        // Recherche des commentaires
        // ------------------------
        CLEAR(TabCommentaire);
        i := 0;

        "Sales Comment Line".RESET();
        "Sales Comment Line".SETRANGE("Document Type", "Sales Comment Line"."Document Type"::"Posted Credit Memo");
        "Sales Comment Line".SETRANGE("No.", LEnteteAvoir."No.");
        "Sales Comment Line".SETRANGE("Sales Comment Line"."Print Credit Memo", TRUE);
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

        // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
        FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

        // ----------------------------
        // Export des Lignes de remises
        // ----------------------------
        //ExportRemiseEnteteFacture(LEnteteFacture);

        // ---------------------------
        // Export des Lignes d'adresse
        // ---------------------------
        ExportAdresseFournisseur(LEnteteAvoir."No.");
        ExportAdresseClientAvoir(LEnteteAvoir, 'IV', LEnteteAvoir."Bill-to Customer No.");
        ExportAdresseClientAvoir(LEnteteAvoir, 'BY', LEnteteAvoir."Sell-to Customer No.");
        ExportAdresseClientAvoir(LEnteteAvoir, 'DP', LEnteteAvoir."Sell-to Customer No.");

        // -----------------------------
        // Export des lignes de factures
        // -----------------------------
        ExportLignesAvoir(LEnteteAvoir);

        LEnteteAvoir."EDI Exportation" := TRUE;
        LEnteteAvoir."EDI Exportation Date" := TODAY;
        LEnteteAvoir."EDI Exportation Time" := TIME;
        LEnteteAvoir."EDI Exportation User" := USERID;
        LEnteteAvoir."EDI Exportation Code" := LCodeExportation;
        LEnteteAvoir.MODIFY();
    end;

    procedure ExportLignesAvoir(LEnteteAvoir: Record "Sales Cr.Memo Header")
    var
        LignesAvoir: Record 115;
        Item: Record Item;
        CommentLine: Record 115;
        LineNo: Integer;
    begin

        LineNo := 0;

        LignesAvoir.RESET();
        LignesAvoir.SETRANGE("Document No.", LEnteteAvoir."No.");
        LignesAvoir.SETRANGE(Type, LignesAvoir.Type::Item);
        LignesAvoir.SETFILTER("No.", '<>%1', 'PORT');
        LignesAvoir.SETFILTER(Quantity, '>%1', 0); // AD Le 17-10-2012
        // +++ SPECIF SIDAMO => PORT EN TANT QU'ARTICLE +++
        IF LignesAvoir.FIND('-') THEN
            REPEAT

                // ----------------------
                // Recherche de l'article
                // ----------------------
                Item.GET(LignesAvoir."No.");

                LineNo += 1;

                Ligne := '';
                Ligne += 'LIG' + sep;
                Ligne += CUFonctionEDI.FormatInteger(LineNo) + sep;                            // No de ligne
                Ligne += LignesAvoir."Document No." + sep;                                      // No Facture
                                                                                                //Ligne += "Sales Shipment Header"."External Document No." + sep;                 // No commande client
                Ligne += '' + sep;                          // No commande client
                Ligne += '' + sep;                   // Date commande client
                Ligne += '' + sep;                                      // No commande client
                Ligne += '' + sep;                 // Date commande client
                Ligne += getGenCod(LignesAvoir."No.", LignesAvoir."Variant Code", LignesAvoir.Gencod) + sep;                                     // Gencode article
                Ligne += LignesAvoir."No." + sep;                                                // Code de l'article
                Ligne += LignesAvoir.Description + sep;                                          // Désignation article
                Ligne += LignesAvoir."Description 2" + sep;                                      // Désignation article 2
                Ligne += CUFonctionEDI.FormatInteger(0) + sep;                                                   // Qte Commandée en EDI *** NON GERE ***
                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."Quantity (Base)") + sep;                     // Qte Facturée en unité de base
                Ligne += CUFonctionEDI.FormatInteger(0) + sep;                                                   // Qte Livrée en EDI *** NON GERE ***
                                                                                                                 // AD Le 22-11-2014 => SAVEBAG
                                                                                                                 //Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir.Quantity) + sep;                               // Qte Facturée en nb unité
                Ligne += CUFonctionEDI.FormatDecimal(0) + sep;
                // FIN AD Le 22-11-2014
                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."VAT %") + sep;                               // % TVA

                // AD Le 13-02-2009 => WORMS -> 1 seule remise
                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."Line Discount %") + sep;                     // % remise 1
                                                                                                               //Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Discount2 %") + sep;                       // % remise 2
                Ligne += CUFonctionEDI.FormatDecimal(0) + sep;                                                   // % remise 2

                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."Unit Price") + sep;                          // Prix Brut

                // AD Le 13-02-2009 => WORMS -> Pas de prix net
                //Ligne += CUFonctionEDI.FormatDecimal(LignesFacture."Net Unit Price") + sep;                    // Prix Net
                Ligne += CUFonctionEDI.FormatDecimal(ROUND(LignesAvoir."Unit Price" * (1 - LignesAvoir."Line Discount %" / 100), 0.01)
                                                                     ) + sep;                      // Prix Net

                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."VAT Base Amount") + sep;                     // Base TVA  = Montant HT
                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."Amount Including VAT" -
                                       LignesAvoir."VAT Base Amount") + sep;                     // Montant TVA
                Ligne += CUFonctionEDI.FormatDecimal(LignesAvoir."Amount Including VAT") + sep;                // Montant TTC

                // ------------------------------------------------------------------------------------------------
                // Recherche des commentaires associés à la ligne (Utilisé en 3,70 à revoir pour les version > 5.0)
                // ------------------------------------------------------------------------------------------------
                CLEAR(TabCommentaire);
                i := 0;

                CommentLine.RESET();
                CommentLine.SETRANGE("Document No.", LignesAvoir."Document No.");
                CommentLine.SETRANGE(Type, CommentLine.Type::" ");
                CommentLine.SETRANGE("Attached to Line No.", LignesAvoir."Line No.");
                IF CommentLine.FIND('-') THEN
                    REPEAT
                        i += 1;
                        TabCommentaire[i] := CommentLine.Description + ' ' + CommentLine."Description 2";
                        IF i = 5 THEN
                            CommentLine.FIND('+');
                    UNTIL CommentLine.NEXT() = 0;
                // ---------------------------------
                // Fin de recherche des commentaires
                // ---------------------------------

                FOR i := 1 TO 5 DO
                    Ligne += TabCommentaire[i] + sep;

                // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
                FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

                ExportRemiseLigneAvoir(LEnteteAvoir, LignesAvoir);

            UNTIL LignesAvoir.NEXT() = 0;
    end;

    procedure ExportRemiseLigneAvoir(LEnteteAvoir: Record "Sales Cr.Memo Header"; LLigneAvoir: Record 115)
    var
        LigneFactureAttach: Record "Sales Invoice Line";
        "Item Charge": Record 5800;
    begin
        // Export des remises et charges de la ligne de factures
        // #####################################################


        // -------------------------
        // Export des remises 1 et 2
        // -------------------------
        // AD Le 13-02-2009 => WORMS -> 1 seule remise
        IF LLigneAvoir."Line Discount %" <> 0 THEN BEGIN
            Ligne := '';
            Ligne += 'REL' + sep;
            Ligne += LEnteteAvoir."No." + sep;                                      // No Facture
            Ligne += 'A' + sep;                                                       // Type
            Ligne += '1' + sep;                                                        // Ordre
            Ligne += 'TD' + sep;                                                       // Code remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += 'REMISE COMMERCIALE' + sep;                                       // Libellé remise  ++ ICI REMISE COMMERCIALE ++
            Ligne += CUFonctionEDI.FormatDecimal(LLigneAvoir."Line Discount %") + sep;             // % Remise 1
            Ligne += '0' + sep;                                                        // % Remise 2
            Ligne += '0' + sep;                                                        // % Remise 3
            Ligne += '0' + sep;                                                        // % Remise 4
            Ligne += 'P' + sep;                                                        // Valeur ou pourcentage
            Ligne += '0' + sep;                                                        // Base du pourcentage
            Ligne += '0' + sep;                                                        // Montant
            Ligne += '0' + sep;                                                        // Prix

            // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
            FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);
        END;

        // AD Le 13-02-2009 => WORMS -> 1 seule remise

        // ------------------------------------
        // Export de la DEEE attaché à la ligne
        // ------------------------------------
        IF CodeFraisDEEE <> '' THEN BEGIN
        END;
    end;

    procedure ExportAdresseFournisseur(DocNo: Code[20])
    begin
        // Export les données société dans la ligne d'adresse.
        // ---------------------------------------------------

        // ------------------------
        // Verification des données
        // ------------------------
        InfoSociété.TESTFIELD("Company EDI Code");

        Ligne := '';
        Ligne += 'ADR' + sep;
        Ligne += 'SU' + sep;                        // Type adresse
        Ligne += DocNo + sep;         // No Facture
        Ligne += InfoSociété."Company EDI Code" + sep;   // Code Ean
        Ligne += InfoSociété.Name + sep;
        Ligne += InfoSociété.Address + sep;
        Ligne += InfoSociété."Address 2" + sep;
        Ligne += InfoSociété."Post Code" + sep;
        Ligne += InfoSociété.City + sep;
        Ligne += InfoSociété."Country/Region Code" + sep;
        Ligne += DELCHR(InfoSociété."VAT Registration No.", '=', ' ') + sep;
        Ligne += InfoSociété."Registration No." + sep;
        Ligne += InfoSociété."Stock Capital" + sep;

        // AD Le 06-09-2012
        Ligne += InfoSociété."Trade Register" + sep;
        Ligne += InfoSociété."Legal Form" + sep;
        // FIN AD Le 06-09-2012


        // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
        FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

    end;

    procedure ExportAdresseClientFacture(LEnteteFacture: Record "Sales Invoice Header"; TypeAdresse: Code[10]; CodeClient: Code[20])
    var
        Client: Record Customer;
        LShip: Record "Ship-to Address";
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
        Ligne += LEnteteFacture."No." + sep;    // No Facture
        IF TypeAdresse <> 'DP' THEN
            Ligne += Client."Customer EDI Code" + sep           // Code Ean
        ELSE
            IF LEnteteFacture."Ship-to Code" <> '' THEN BEGIN
                LShip.GET(LEnteteFacture."Sell-to Customer No.", LEnteteFacture."Ship-to Code");
                Ligne += LShip."Customer EDI Code" + sep
            END
            ELSE
                Ligne += Client."Customer EDI Code" + sep;

        IF NOT Client."Adresse Edi Spécifique" THEN
            CASE TypeAdresse OF
                'IV':
                    BEGIN
                        // AD Le 07-01-2014 => SAVEBAG
                        /*
                        Ligne += LEnteteFacture."Bill-to Name" + sep;
                        Ligne += LEnteteFacture."Bill-to Address" + sep;
                        Ligne += LEnteteFacture."Bill-to Address 2" + sep;
                        Ligne += LEnteteFacture."Bill-to Post Code" + sep;
                        Ligne += LEnteteFacture."Bill-to City" + sep;
                        Ligne += LEnteteFacture."Bill-to Country/Region Code" + sep;
                        */
                        Ligne += Client.Name + sep;
                        Ligne += Client.Address + sep;
                        Ligne += Client."Address 2" + sep;
                        Ligne += Client."Post Code" + sep;
                        Ligne += Client.City + sep;
                        Ligne += Client."Country/Region Code" + sep;
                        // FIN AD Le 07-01-2014 => SAVEBAG
                    END;
                'BY':
                    BEGIN
                        Ligne += LEnteteFacture."Sell-to Customer Name" + sep;
                        Ligne += LEnteteFacture."Sell-to Address" + sep;
                        Ligne += LEnteteFacture."Sell-to Address 2" + sep;
                        Ligne += LEnteteFacture."Sell-to Post Code" + sep;
                        Ligne += LEnteteFacture."Sell-to City" + sep;
                        Ligne += LEnteteFacture."Sell-to Country/Region Code" + sep;
                    END;
                'DP':
                    BEGIN
                        Ligne += LEnteteFacture."Ship-to Name" + sep;
                        Ligne += LEnteteFacture."Ship-to Address" + sep;
                        Ligne += LEnteteFacture."Ship-to Address 2" + sep;
                        Ligne += LEnteteFacture."Ship-to Post Code" + sep;
                        Ligne += LEnteteFacture."Ship-to City" + sep;
                        Ligne += LEnteteFacture."Ship-to Country/Region Code" + sep;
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


        Ligne += DELCHR(Client."VAT Registration No.", '=', ' ') + sep;
        Ligne += Client.SIREN + sep;
        Ligne += '' + sep;

        // AD Le 06-09-2012
        Ligne += '' + sep;
        Ligne += '' + sep;
        // FIN AD Le 06-09-2012

        // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
        FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

    end;

    procedure ExportAdresseClientAvoir(LEnteteAvoir: Record "Sales Cr.Memo Header"; TypeAdresse: Code[10]; CodeClient: Code[20])
    var
        Client: Record Customer;
        LShip: Record "Ship-to Address";
    begin

        Client.GET(CodeClient);

        // ------------------------
        // Verification des données
        // ------------------------
        Client.TESTFIELD("Customer EDI Code");


        Ligne := '';
        Ligne += 'ADR' + sep;
        Ligne += TypeAdresse + sep;             // Type adresse
        Ligne += LEnteteAvoir."No." + sep;    // No Facture
        IF TypeAdresse <> 'DP' THEN
            Ligne += Client."Customer EDI Code" + sep           // Code Ean
        ELSE
            IF LEnteteAvoir."Ship-to Code" <> '' THEN BEGIN
                LShip.GET(LEnteteAvoir."Sell-to Customer No.", LEnteteAvoir."Ship-to Code");
                Ligne += LShip."Customer EDI Code" + sep
            END
            ELSE
                Ligne += Client."Customer EDI Code" + sep;

        IF NOT Client."Adresse Edi Spécifique" THEN
            CASE TypeAdresse OF
                'IV':
                    BEGIN
                        // AD Le 07-01-2014 => SAVEBAG
                        /*
                        Ligne += LEnteteAvoir."Bill-to Name" + sep;
                        Ligne += LEnteteAvoir."Bill-to Address" + sep;
                        Ligne += LEnteteAvoir."Bill-to Address 2" + sep;
                        Ligne += LEnteteAvoir."Bill-to Post Code" + sep;
                        Ligne += LEnteteAvoir."Bill-to City" + sep;
                        Ligne += LEnteteAvoir."Bill-to Country/Region Code" + sep;
                        */
                        Ligne += Client.Name + sep;
                        Ligne += Client.Address + sep;
                        Ligne += Client."Address 2" + sep;
                        Ligne += Client."Post Code" + sep;
                        Ligne += Client.City + sep;
                        Ligne += Client."Country/Region Code" + sep;
                        // FIN AD Le 07-01-2014 => SAVEBAG
                    END;
                'BY':
                    BEGIN
                        Ligne += LEnteteAvoir."Sell-to Customer Name" + sep;
                        Ligne += LEnteteAvoir."Sell-to Address" + sep;
                        Ligne += LEnteteAvoir."Sell-to Address 2" + sep;
                        Ligne += LEnteteAvoir."Sell-to Post Code" + sep;
                        Ligne += LEnteteAvoir."Sell-to City" + sep;
                        Ligne += LEnteteAvoir."Sell-to Country/Region Code" + sep;
                    END;
                'DP':
                    BEGIN
                        Ligne += LEnteteAvoir."Ship-to Name" + sep;
                        Ligne += LEnteteAvoir."Ship-to Address" + sep;
                        Ligne += LEnteteAvoir."Ship-to Address 2" + sep;
                        Ligne += LEnteteAvoir."Ship-to Post Code" + sep;
                        Ligne += LEnteteAvoir."Ship-to City" + sep;
                        Ligne += LEnteteAvoir."Ship-to Country/Region Code" + sep;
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


        Ligne += DELCHR(Client."VAT Registration No.", '=', ' ') + sep;
        Ligne += Client.SIREN + sep;
        Ligne += '' + sep;

        // AD Le 06-09-2012
        Ligne += '' + sep;
        Ligne += '' + sep;
        // FIN AD Le 06-09-2012

        // FichierEdi.WRITE(CUFonctionEDI.PurgeAccents(Ligne));
        FichierEdiTxtFileContent += CUFonctionEDI.PurgeAccents(Ligne);

    end;

    procedure "--- Spécifique ---"()
    begin
    end;

    procedure getGenCod(_pnumArt: Code[20]; _pVariante: Code[10]; _pGencodeLigne: Code[20]): Code[20]
    var
        Item: Record Item;
        LVariant: Record "Item Variant";
    begin
        // Cette fonction renvoi le gencod d'un article

        IF _pGencodeLigne <> '' THEN
            EXIT(_pGencodeLigne);

        Item.GET(_pnumArt);
        IF LVariant.GET(_pnumArt, _pVariante) THEN
            IF LVariant.Gencod <> '' THEN
                EXIT(LVariant.Gencod);

        EXIT(Item.GTIN);
    end;
}

