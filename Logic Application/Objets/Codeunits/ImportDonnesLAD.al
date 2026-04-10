codeunit 50045 "Import Données LAD"
{

    trigger OnRun()
    begin
        ImportDonnéesLAD;
    end;

    var

        SalesSetup: Record "Sales & Receivables Setup";
        NoLotLAD: Code[20];
        ESK001: Label 'Aucune Commande à intégrer !';
        ESK002: Label '%1 Commande(s) à intégrer ! Continuer ?';
        NbCommande: Integer;
        NbClient: Integer;
        NbAdresse: Integer;
        ESK003: Label 'AUTO LAD Du : %1';

    procedure "ImportDonnéesLAD"()
    var
        "LDonnéeLAD": Record "LAD Import Données";
        LNoSerieLotLAD: Code[20];
        LNoSeriesMgt: Codeunit "No. Series";
        LLotLAD: Record "Lot VPC";
        nCde: Code[20];
    begin

        // Chargement de variable globales
        SalesSetup.GET();
        SalesSetup.TESTFIELD("Modèle Client Création LAD");
        SalesSetup.TESTFIELD("Code produit catalogue LAD");
        SalesSetup.TESTFIELD("Code produit bon cde LAD");
        SalesSetup.TESTFIELD("Code Ressource Port LAD");
        SalesSetup.TESTFIELD("Lot LAD Nos.");

        NbCommande := 0;
        NbClient := 0;
        NbAdresse := 0;


        // On va chercher toute les lignes de type 01 qui ne sont pas intégrées
        CLEAR(LDonnéeLAD);
        LDonnéeLAD.SETRANGE("Integration status", FALSE);
        LDonnéeLAD.SETRANGE(Type, '01');
        IF LDonnéeLAD.FINDSET(TRUE) THEN BEGIN
            IF NOT CONFIRM(ESK002, FALSE, LDonnéeLAD.COUNT) THEN EXIT;

            // On recherche le numéro du lot à réaliser.
            //    LNoSeriesMgt.InitSeries(SalesSetup."Lot LAD Nos.", '', 0D, NoLotLAD, LNoSerieLotLAD);
            LNoSerieLotLAD := SalesSetup."Lot LAD Nos.";
            NoLotLAD := LNoSeriesMgt.GetNextNo(LNoSerieLotLAD);

            CLEAR(LLotLAD);
            LLotLAD.VALIDATE("No Lot", NoLotLAD);
            LLotLAD.VALIDATE("Type Lot", LLotLAD."Type Lot"::LAD);
            LLotLAD.VALIDATE("Date lot", WORKDATE());
            LLotLAD.VALIDATE("Heure Lot", TIME);


            REPEAT

                nCde := ImportCommandeLAD(LDonnéeLAD."Document No.");
                LDonnéeLAD.VALIDATE("Integration status", TRUE);
                LDonnéeLAD.VALIDATE("Integration Date", WORKDATE());
                LDonnéeLAD.VALIDATE("Integration Time", TIME);
                LDonnéeLAD.VALIDATE("Integration User", USERID);

                LDonnéeLAD.VALIDATE("Integration Document No.", nCde);
                LDonnéeLAD.MODIFY();
            UNTIL LDonnéeLAD.NEXT() = 0;
        END ELSE
            ERROR(ESK001);

        LLotLAD."Nb Document LAD" := NbCommande;
        LLotLAD."Nb Nouveau Client LAD" := NbClient;
        LLotLAD."Nb Nouvelle Adresse LAD" := NbAdresse;
        LLotLAD.INSERT(TRUE);
    end;

    procedure ImportCommandeLAD(_pNoDocument: Code[20]): Code[20]
    var
        LTabValeur: array[50] of Text[100];
        LSalesHeader: Record "Sales Header";
        LSalesLine: Record "Sales Line";
        LNoLigne: Integer;
        LCommandeLAD: Record "LAD Import Données";
        ToTempExtendedTextLine: Record "Extended Text Line" temporary;
        LGestionExp: Codeunit "Gestion Expeditions";
        LSalesCommentLine: Record "Sales Comment Line";
        LCust: Record Customer;
        LCatalogue: Boolean;
        LTransferText: Codeunit "Transfer Extended Text";
        LTransporteur: Record "Shipping Agent";
        LPrestation: Record "Shipping Agent Services";
        SingleInstance: Codeunit "Single Instance";
        TempExtTextLineCount: Integer;
    begin

        NbCommande += 1;

        // Intégration de l'entête
        // -----------------------
        LSalesHeader.INIT();
        LSalesHeader.SetHideValidationDialog(TRUE);
        LSalesHeader."No." := '';
        LSalesHeader."Document Type" := LSalesHeader."Document Type"::Invoice;
        LSalesHeader."External Document No." := _pNoDocument;
        LSalesHeader."Lot Intégration LAD" := NoLotLAD;
        LSalesHeader."Nature Commande" := LSalesHeader."Nature Commande"::"V.P.C.";
        LSalesHeader."Canal Création VPC" := LSalesHeader."Canal Création VPC"::LAD;
        LSalesHeader.INSERT(TRUE);

        // Recherche de la campagne
        ChargeLigneCommande(_pNoDocument, '05', LTabValeur);
        LSalesHeader."Campaign No." := LTabValeur[2];
        CreerCampagne(LSalesHeader."Campaign No.");

        // Recherche du client
        ChargeLigneCommande(_pNoDocument, '01', LTabValeur);
        LSalesHeader."Sell-to Customer No." := LTabValeur[2];
        IF LTabValeur[3] = 'CN' THEN BEGIN
            // Dans ce cas, on doit créé le client avec les infos de la ligne 02
            // -- Récupération de la ligne
            ChargeLigneCommande(_pNoDocument, '02', LTabValeur);
            // -- Création du client et récupération du numéro
            LSalesHeader."Sell-to Customer No." := CreerClient(LTabValeur, LSalesHeader."Campaign No.", '');
        END;
        IF LTabValeur[3] = 'CM' THEN BEGIN
            // Dans ce cas, on doit modifier le client avec les infos de la ligne 02
            // -- Récupération de la ligne
            ChargeLigneCommande(_pNoDocument, '02', LTabValeur);
            LSalesHeader."Sell-to Customer No." := CreerClient(LTabValeur, LSalesHeader."Campaign No.", LSalesHeader."Sell-to Customer No.");
        END;
        // AD Le 26-02-2016
        LCust.GET(LSalesHeader."Sell-to Customer No.");
        LCust.TESTFIELD("A Supprimer", FALSE);
        // FIN AD Le 26-02-2016
        LSalesHeader.VALIDATE("Sell-to Customer No.");

        // Recherche de l'adresse de livraison
        IF ChargeLigneCommande(_pNoDocument, '03', LTabValeur) THEN BEGIN
            LSalesHeader."Ship-to Code" := LTabValeur[2];
            IF LTabValeur[3] = 'AN' THEN BEGIN
                // Dans ce cas, on créé l'adresse de livraison avec les infos de la ligne 04
                // -- Récupération de la ligne
                ChargeLigneCommande(_pNoDocument, '04', LTabValeur);
                // -- Création de l'adresse et récupération du code
                LSalesHeader."Ship-to Code" := CréerAdresseClient(LSalesHeader."Sell-to Customer No.", LSalesHeader."Ship-to Code", LTabValeur);
            END;
        END;
        LSalesHeader.VALIDATE("Ship-to Code");

        IF LSalesHeader."Ship-to Code" <> '' THEN
            LSalesHeader."Facture Dans le Colis" := LSalesHeader."Ship-to Name" = LSalesHeader."Sell-to Customer Name"; // AD Le 03-03-2016

        // On récupére le montant du chèque
        IF ChargeLigneCommande(_pNoDocument, '18', LTabValeur) THEN BEGIN
            LSalesHeader.VALIDATE("Montant paiement", ConvertDecimal(LTabValeur[2]));
        END;

        // On récupère les infos calculées par le client
        IF ChargeLigneCommande(_pNoDocument, '10', LTabValeur) THEN BEGIN
            LSalesHeader.VALIDATE("Mt Avant Port LAD", ConvertDecimal(LTabValeur[2]));
            LSalesHeader.VALIDATE("Mt Port LAD", ConvertDecimal(LTabValeur[4]));
            LSalesHeader.VALIDATE("Mt A Payer LAD", ConvertDecimal(LTabValeur[5]));
        END;

        // AD Le 26-01-2017 => FE20170109 -> On récupère les infos transporteurs
        IF ChargeLigneCommande(_pNoDocument, '11', LTabValeur) THEN BEGIN
            IF LTransporteur.GET(LTabValeur[2]) THEN
                IF LPrestation.GET(LTransporteur.Code, LTabValeur[3]) THEN BEGIN
                    LSalesHeader.VALIDATE("Shipping Agent Code", LTabValeur[2]);
                    LSalesHeader.VALIDATE("Shipping Agent Service Code", LTabValeur[3]);
                END;
        END;


        // Récupération Date de numérisation
        IF ChargeLigneCommande(_pNoDocument, '21', LTabValeur) THEN BEGIN
            LSalesHeader.VALIDATE("Date Numérisation LAD", ConvertDate(LTabValeur[2]));
        END;

        // On récupère les infos du fichier de scan
        IF ChargeLigneCommande(_pNoDocument, '22', LTabValeur) THEN BEGIN
            LSalesHeader.VALIDATE("External Document No.", LSalesHeader."External Document No." + '_' + LTabValeur[2]);
            LSalesHeader.VALIDATE("Adresse Stockage Fichier LAD", LTabValeur[2]);
            LSalesHeader.VALIDATE("Nom Fichier LAD", LTabValeur[3]);
        END;


        LSalesHeader.MODIFY(TRUE);
        ////////////////////////
        // GESTION DES LIGNES //
        ////////////////////////

        // On va chercher les lignes de cadeau pour la création
        CLEAR(LCommandeLAD);
        LCommandeLAD.SETRANGE("Document No.", _pNoDocument);
        LCommandeLAD.SETRANGE(Type, '08');
        IF LCommandeLAD.FINDFIRST() THEN
            REPEAT
                ChargeTableau(LTabValeur, LCommandeLAD);
                LNoLigne += 1000;
                LSalesLine.INIT();
                LSalesLine.SetHideValidationDialog(TRUE);
                LSalesLine."Document Type" := LSalesHeader."Document Type";
                LSalesLine."Document No." := LSalesHeader."No.";
                LSalesLine."Line No." := LNoLigne;
                LSalesLine.Type := LSalesLine.Type::Item;
                LSalesLine.VALIDATE("Item Reference No.", LTabValeur[2]);
                LSalesLine.VALIDATE(Quantity, ConvertDecimal(LTabValeur[3]));
                LSalesLine.VALIDATE("Line Discount 1 %", 100);
                LSalesLine.INSERT(TRUE);

                // AD Le 03-03-2016 => Tranfert texte etendus
                CLEAR(LTransferText);
                IF LTransferText.SalesCheckIfAnyExtText(LSalesLine, TRUE) THEN BEGIN
                    LTransferText.GetTempExtTextLine(ToTempExtendedTextLine);
                    LNoLigne += (10000 * ToTempExtendedTextLine.Count());
                    LTransferText.InsertSalesExtText(LSalesLine);
                END;
            // FIN AD Le 03-03-2016

            UNTIL LCommandeLAD.NEXT() = 0;

        // On va chercher les lignes de produits et de nouveauté pour la création
        CLEAR(LCommandeLAD);
        LCommandeLAD.SETRANGE("Document No.", _pNoDocument);
        LCommandeLAD.SETFILTER(Type, '%1|%2', '07', '17');
        IF LCommandeLAD.FINDFIRST() THEN
            REPEAT
                ChargeTableau(LTabValeur, LCommandeLAD);
                LNoLigne += 1000;
                LSalesLine.INIT();
                LSalesLine.SetHideValidationDialog(TRUE);
                LSalesLine."Document Type" := LSalesHeader."Document Type";
                LSalesLine."Document No." := LSalesHeader."No.";
                LSalesLine."Line No." := LNoLigne;
                LSalesLine.Type := LSalesLine.Type::Item;
                LSalesLine.VALIDATE("Item Reference No.", LTabValeur[2]);
                LSalesLine.VALIDATE(Quantity, ConvertDecimal(LTabValeur[3]));
                //LSalesLine.VALIDATE("Unit Price", ConvertDecimal(LTabValeur[4]));
                LSalesLine.INSERT(TRUE);

                // AD Le 03-03-2016 => Tranfert texte etendus
                CLEAR(LTransferText);
                IF LTransferText.SalesCheckIfAnyExtText(LSalesLine, TRUE) THEN BEGIN
                    LTransferText.GetTempExtTextLine(ToTempExtendedTextLine);
                    LNoLigne += (10000 * ToTempExtendedTextLine.Count());
                    LTransferText.InsertSalesExtText(LSalesLine);
                END;
            // FIN AD Le 03-03-2016

            UNTIL LCommandeLAD.NEXT() = 0;

        LCatalogue := FALSE;
        // On récupére le nombre de documentation (Catalogue)
        IF ChargeLigneCommande(_pNoDocument, '06', LTabValeur) THEN BEGIN
            // Si nécessaire, on créé la ligne
            IF ConvertDecimal(LTabValeur[2]) <> 0 THEN BEGIN
                LNoLigne += 1000;
                LSalesLine.INIT();
                LSalesLine.SetHideValidationDialog(TRUE);
                LSalesLine."Document Type" := LSalesHeader."Document Type";
                LSalesLine."Document No." := LSalesHeader."No.";
                LSalesLine."Line No." := LNoLigne;
                LSalesLine.Type := LSalesLine.Type::Item;
                LSalesLine.VALIDATE("No.", SalesSetup."Code produit catalogue LAD");
                LSalesLine.VALIDATE(Quantity, ConvertDecimal(LTabValeur[2]));
                LSalesLine.INSERT(TRUE);
                LCatalogue := TRUE;

                // AD Le 03-03-2016 => Tranfert texte etendus
                CLEAR(LTransferText);
                IF LTransferText.SalesCheckIfAnyExtText(LSalesLine, TRUE) THEN BEGIN
                    LTransferText.GetTempExtTextLine(ToTempExtendedTextLine);
                    LNoLigne += (10000 * ToTempExtendedTextLine.Count());
                    LTransferText.InsertSalesExtText(LSalesLine);
                END;
                // FIN AD Le 03-03-2016

            END;
        END;

        LCust.GET(LSalesHeader."Sell-to Customer No.");
        IF LCust.PremiereCommande THEN BEGIN
            IF NOT LCatalogue THEN BEGIN
                LNoLigne += 1000;
                LSalesLine.INIT();
                LSalesLine.SetHideValidationDialog(TRUE);
                LSalesLine."Document Type" := LSalesHeader."Document Type";
                LSalesLine."Document No." := LSalesHeader."No.";
                LSalesLine."Line No." := LNoLigne;
                LSalesLine.Type := LSalesLine.Type::Item;
                LSalesLine.VALIDATE("No.", SalesSetup."Code produit catalogue LAD");
                LSalesLine.VALIDATE(Quantity, 1);
                LSalesLine.VALIDATE("Unit Price", 0);
                LSalesLine.INSERT(TRUE);

                // AD Le 03-03-2016 => Tranfert texte etendus
                CLEAR(LTransferText);
                IF LTransferText.SalesCheckIfAnyExtText(LSalesLine, TRUE) THEN BEGIN
                    LTransferText.GetTempExtTextLine(ToTempExtendedTextLine);
                    LNoLigne += (10000 * ToTempExtendedTextLine.Count());
                    LTransferText.InsertSalesExtText(LSalesLine);
                END;
                // FIN AD Le 03-03-2016

            END;
            /* AD Le 04-03-2016 => Demande de Frère Alexis -> Inutile -> Mail du mêm jour
            LNoLigne += 1000;
            LSalesLine.INIT();
            LSalesLine.SetHideValidationDialog(TRUE);
            LSalesLine."Document Type" := LSalesHeader."Document Type";
            LSalesLine."Document No." := LSalesHeader."No.";
            LSalesLine."Line No." := LNoLigne;
            LSalesLine.Type := LSalesLine.Type::Item;
            LSalesLine.VALIDATE("No.", SalesSetup."Code produit bon cde LAD");
            LSalesLine.VALIDATE(Quantity, 1);
            LSalesLine.VALIDATE("Unit Price", 0);
            LSalesLine.INSERT(TRUE);

            // AD Le 03-03-2016 => Tranfert texte etendus
            CLEAR(LTransferText);
            IF LTransferText.SalesCheckIfAnyExtText(LSalesLine, TRUE) THEN
               BEGIN
                 LNoLigne += (10000 * LTransferText.NbExtText);
                 LTransferText.InsertSalesExtText(LSalesLine);
               END;
            // FIN AD Le 03-03-2016
            */
        END;


        // On insert la ligne de port
        IF LSalesHeader."Mt A Payer LAD" <> 0 THEN BEGIN
            LNoLigne += 1000;
            LSalesLine.INIT();
            LSalesLine.SetHideValidationDialog(TRUE);
            LSalesLine."Document Type" := LSalesHeader."Document Type";
            LSalesLine."Document No." := LSalesHeader."No.";
            LSalesLine."Line No." := LNoLigne;
            LSalesLine.Type := LSalesLine.Type::Resource;
            LSalesLine.VALIDATE("No.", SalesSetup."Code Ressource Port LAD");
            LSalesLine.VALIDATE(Quantity, 1);
            LSalesLine.VALIDATE("Unit Price", LSalesHeader."Mt Port LAD");
            LSalesLine.INSERT(TRUE);
        END;

        // AD Le 11-07-2016 => Changement du règle suite à la régie, l'affectation se fait au moment de la vérification
        // LGestionExp.AffecterTransporteur(LSalesHeader);
        // FIN AD Le 11-07-2016

        LSalesHeader.MODIFY();

        LSalesHeader.LigneRemiseEcartAuto;

        //////////////////////////////
        // Gestion des commentaires //
        //////////////////////////////
        CLEAR(LCommandeLAD);

        LCommandeLAD.SETRANGE("Document No.", _pNoDocument);
        LCommandeLAD.SETRANGE(Type, '15');
        IF LCommandeLAD.FINDFIRST() THEN BEGIN
            LNoLigne := 0;
            CLEAR(LSalesCommentLine);
            LSalesCommentLine.VALIDATE("Document Type", LSalesHeader."Document Type");
            LSalesCommentLine.VALIDATE("No.", LSalesHeader."No.");
            LSalesCommentLine.VALIDATE(Date, WORKDATE());
            LSalesCommentLine.VALIDATE("Show in Input", TRUE);
            REPEAT
                ChargeTableau(LTabValeur, LCommandeLAD);
                LNoLigne += 1000;
                LSalesCommentLine."Line No." := LNoLigne;
                LSalesCommentLine.VALIDATE(Comment, COPYSTR(LTabValeur[2], 1, 80));
                LSalesCommentLine.INSERT;
            UNTIL LCommandeLAD.NEXT() = 0;
        END;

        EXIT(LSalesHeader."No.");

    end;

    procedure ChargeLigneCommande(_pNoCommande: Code[20]; _pTypeLigne: Code[10]; var _pTabValeur: array[50] of Text[250]): Boolean
    var
        LCommandeLAD: Record "LAD Import Données";
    begin
        CLEAR(LCommandeLAD);
        LCommandeLAD.SETRANGE("Document No.", _pNoCommande);
        LCommandeLAD.SETRANGE(Type, _pTypeLigne);
        IF LCommandeLAD.FINDFIRST() THEN BEGIN
            ChargeTableau(_pTabValeur, LCommandeLAD);
            EXIT(TRUE);
        END ELSE
            EXIT(FALSE);
    end;

    procedure ChargeTableau(var _pTableau: array[50] of Text[250]; "_pLADDonnées": Record "LAD Import Données")
    var
        LChaine: Text;
        i: Integer;
        j: Integer;
        sep: Text[1];
    begin
        LChaine := _pLADDonnées."Données Ligne 1" + _pLADDonnées."Données Ligne 2" + _pLADDonnées."Données Ligne 3" +
                    _pLADDonnées."Données Ligne 4" + _pLADDonnées."Données Ligne 5";
        CLEAR(_pTableau);

        sep := '|';
        j := 1;
        FOR i := 1 TO STRLEN(LChaine) DO BEGIN
            IF COPYSTR(LChaine, i, 1) = sep THEN
                j += 1
            ELSE
                _pTableau[j] += COPYSTR(LChaine, i, 1);
        END;
    end;

    procedure ConvertDecimal(LVal: Text): Decimal
    var
        LDec: Decimal;
    begin
        IF LVal = '' THEN LVal := '0';
        IF EVALUATE(LDec, LVal) THEN
            EXIT(LDec)
        ELSE BEGIN
            LVal := CONVERTSTR(LVal, '.', ',');
            IF EVALUATE(LDec, LVal) THEN
                EXIT(LDec)
            ELSE BEGIN
                LVal := CONVERTSTR(LVal, ',', '.');
                IF EVALUATE(LDec, LVal) THEN
                    EXIT(LDec)
                ELSE
                    ERROR('Impossible de convertir en décimal [%1]', LVal);
            END;
        END;
    end;

    procedure ConvertDate(_pVal: Text): Date
    var
        LDate: Date;
    begin
        IF EVALUATE(LDate, _pVal) THEN
            EXIT(LDate);
    end;

    procedure CreerClient(_pTabValeur: array[50] of Text[50]; _pCampagne: Code[10]; _NoCLient: Code[10]): Code[10]
    var
        LCust: Record Customer;
        LRecRef: RecordRef;
        LTemplateHeader: Record "Config. Template Header";
        LTemplateMgt: Codeunit "Config. Template Management";
        MaPage: Page "Recherche Doublon";
    begin
        IF _NoCLient = '' THEN BEGIN
            // --- Création ---
            NbClient += 1;
            CLEAR(LCust);
            LCust."No." := '';
            LCust.INSERT(TRUE);
        END ELSE
            LCust.GET(_NoCLient);


        LCust.VALIDATE(Particule, _pTabValeur[2]);
        LCust.VALIDATE("Nom Personne", _pTabValeur[3]);
        LCust.VALIDATE("Prénom Personne", _pTabValeur[4]);
        LCust.VALIDATE(Address, _pTabValeur[5]);
        LCust.VALIDATE("Address 2", _pTabValeur[6]);
        LCust.VALIDATE(County, _pTabValeur[7]);
        LCust."Post Code" := _pTabValeur[8];
        LCust.City := _pTabValeur[9];
        LCust.VALIDATE("Phone No.", _pTabValeur[10]);
        LCust.VALIDATE("GSM No.", _pTabValeur[11]);
        LCust.VALIDATE("E-Mail", _pTabValeur[12]);
        LCust.GestionNomComplet;
        LCust.GestionSearchName;

        IF _NoCLient = '' THEN BEGIN
            LCust.VALIDATE("Lot Intégration LAD", NoLotLAD);
            LCust.VALIDATE("Canal Création", LCust."Canal Création"::LAD);
            LCust.VALIDATE("Source Campaign No.", _pCampagne);
        END;

        LCust.MODIFY(TRUE);

        IF _NoCLient = '' THEN BEGIN
            // On applique le modèle concerné par la LAD
            LRecRef.GETTABLE(LCust);
            LTemplateHeader.GET(SalesSetup."Modèle Client Création LAD");
            LTemplateMgt.UpdateRecord(LTemplateHeader, LRecRef);
        END;

        EXIT(LCust."No.");
    end;

    procedure "CréerAdresseClient"(_pCustomer: Code[10]; _pCodeAdresse: Code[10]; _pTabValeur: array[50] of Text[50]): Code[10]
    var
        LCust: Record Customer;
        LShipCust: Record "Ship-to Address";
        LNoAdresse: Code[10];
    begin

        NbAdresse += 1;

        LCust.GET(_pCustomer);

        IF _pCodeAdresse = '' THEN BEGIN
            CLEAR(LShipCust);
            LShipCust.SETRANGE("Customer No.", _pCustomer);
            IF NOT LShipCust.FINDLAST() then
                LNoAdresse := '01'
            ELSE
                LNoAdresse := INCSTR(LShipCust.Code);
        END ELSE
            LNoAdresse := _pCodeAdresse;

        CLEAR(LShipCust);
        LShipCust.VALIDATE("Customer No.", _pCustomer);
        LShipCust.VALIDATE(Code, LNoAdresse);
        LShipCust.VALIDATE(Particule, _pTabValeur[2]);
        LShipCust.VALIDATE("Nom Personne", _pTabValeur[3]);
        LShipCust.VALIDATE("Prénom Personne", _pTabValeur[4]);

        LShipCust.VALIDATE(Address, COPYSTR(_pTabValeur[5], 1, 35));
        LShipCust.VALIDATE("Address 2", COPYSTR(_pTabValeur[6], 1, 35));
        LShipCust.VALIDATE(County, COPYSTR(_pTabValeur[7], 1, 35));
        LShipCust."Post Code" := _pTabValeur[8];
        LShipCust.City := _pTabValeur[9];
        LShipCust.VALIDATE("Phone No.", _pTabValeur[10]);
        LShipCust.VALIDATE("GSM No.", _pTabValeur[11]);
        LShipCust.VALIDATE("E-Mail", _pTabValeur[12]);
        LShipCust.VALIDATE("Lot Intégration LAD", NoLotLAD);
        IF NOT LShipCust.INSERT(TRUE) THEN LShipCust.MODIFY(TRUE);
        LShipCust.GestionNomComplet;
        LShipCust.GestionSearchName;
        LShipCust.MODIFY(TRUE);


        EXIT(LShipCust.Code);
    end;

    procedure GetInfos(var _pNoLot: Code[20]; var _pNbCde: Integer; var _pNbCli: Integer; var _pNbAdr: Integer)
    begin
        _pNoLot := NoLotLAD;
        _pNbCde := NbCommande;
        _pNbCli := NbClient;
        _pNbAdr := NbAdresse;
    end;

    procedure CreerCampagne(_pCode: Code[10])
    var
        LCampagne: Record Campaign;
    begin
        IF _pCode = '' THEN EXIT;
        IF NOT LCampagne.GET(_pCode) THEN BEGIN
            LCampagne.VALIDATE("No.", _pCode);
            LCampagne.VALIDATE(Description, STRSUBSTNO(ESK003, WORKDATE()));
            LCampagne.INSERT;
        END;
    end;
}

