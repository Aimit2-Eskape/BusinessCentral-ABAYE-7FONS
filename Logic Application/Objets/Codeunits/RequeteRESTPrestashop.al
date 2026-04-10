codeunit 50073 "Requete REST Prestashop"
{
    trigger OnRun()
    begin

        IF CONFIRM('Test pb Php ?') THEN BEGIN
            TestPUT;
            EXIT;
        END;

        Lance;
    end;

    var
        Identifiant: Text[50];
        i: Integer;
        NoRequete: Integer;
        Debug: Boolean;
        Debug2: Boolean;
        idDebug: Integer;
        //TODO XmlIn: Automation;
        //TODO XmlOut: Automation;
        CompanyInfo: Record "Company Information";
        ESK004: Label 'L''article %1 est bloqué en vente.';
        ESK003: Label 'L''article %1  est interdit pour le client %2';
        SalesSetup: Record "Sales & Receivables Setup";
        NoLotPRESTASHOP: Code[10];
        NbClient: Integer;
        ESK001: Label 'Progression  #1########## @2@@@@@@@@@@@@@';
        Window: Dialog;
        CounterTotal: Integer;
        Counter: Integer;
        FctEDI: Codeunit "Fonction EDI";
        PAYMENT_ERR_CODE: Label '8';
        lBuffer: Record "Prepayment Inv. Line Buffer" temporary;

    procedure Lance()
    var
        LCompanyInfo: Record "Company Information";
        LCust: Record Customer;
    begin
        //debug



        idDebug := 0;

        NoRequete := 0;

        SalesSetup.GET();
        CompanyInfo.GET();


        //CLEAR(RecDebug);
        //RecDebug.Id := CURRENTDATETIME;
        Debug2 := FALSE;
        //Debug := FALSE;


        FctDebug('Lancement Requetes REST');

        Identifiant := CompanyInfo."Identifiant Http PrestaShop";

        FctDebug('Recherche cde boutique ' + CompanyInfo."Id Boutique Prestashop" + '-' + CompanyInfo."Url Boutique Prestashop");
        RechercheCommandesAIntegrer(WORKDATE());

        COMMIT(); // AD Le 06-10-2014 => Laisser le commit
    end;

    procedure RechercheCommandesAIntegrer(_pDate: Date)
    var
        //TODO XMLNodeList: Automation;
        //TODO XMLNode: Automation;
        LListeOrder: array[400] of Code[20];
        NbCde: Integer;
        LFiltreDate: Text[150];
        lFiltreCurrState: Text[150];
        lNbException: Integer;
        lNbCde: Integer;
        tmpdate: Date;
    begin
        //TODO
        // SalesSetup.GET();
        // CompanyInfo.GET();
        // Identifiant := CompanyInfo."Identifiant Http PrestaShop";

        // // Initialisation des variables
        // CLEAR(XmlIn);
        // CREATE(XmlIn, FALSE, TRUE);
        // CLEAR(XmlOut);
        // CREATE(XmlOut, FALSE, TRUE);

        // // Filtre Date
        // _pDate := CALCDATE('<+1D>', _pDate);

        // // FBO le 28-07-2017 => Limiter la recherche pour l'intégration des cde Prestashop
        // // LFiltreDate := '&filter[date_add]=[2013-01-01,' + FORMAT(DATE2DMY(_pDate,3)) + '-' + FORMAT(DATE2DMY(_pDate,2)) + '-' + FORMAT(DATE2DMY(_pDate,1)) +
        // //          ']&date=1';
        // SalesSetup.TESTFIELD(SalesSetup."Période récupération cde Prest");
        // tmpdate := CALCDATE(SalesSetup."Période récupération cde Prest", WORKDATE());

        // LFiltreDate := '&filter[date_add]=[' + FORMAT(DATE2DMY(tmpdate, 3)) + '-' + FORMAT(tmpdate, 0, '<Filler Character,0><Month,2>') + '-' +
        //               FORMAT(tmpdate, 0, '<Filler Character,0><Day,2>') + ',' + FORMAT(DATE2DMY(_pDate, 3)) + '-' + FORMAT(_pDate, 0, '<Filler Character,0><Month,2>') +
        //               '-' + FORMAT(_pDate, 0, '<Filler Character,0><Day,2>') + ']&date=1';

        // // TEST // LFiltreDate := '&filter[date_add]=[2016-02-22,2016-02-23]&date=1';

        // // ANI Le 24-03-2016 : FE20160316[Ticket 8505] => ne pas récupérer les commandes en erreur de paiement (comptabilisation du nombre de cde en erreur de paiement)
        // lFiltreCurrState := '&filter[current_state]=' + PAYMENT_ERR_CODE;
        // EnvoyerRequeteGET('api/orders/?filter[ref_cde_navision]=new' + LFiltreDate + lFiltreCurrState, CompanyInfo."Url Boutique Prestashop", XmlOut);
        // // TEST // EnvoyerRequeteGET('api/orders/?1' + LFiltreDate + lFiltreCurrState, CompanyInfo."Url Boutique Prestashop", XmlOut);

        // LoadNodeList(XmlOut, XMLNodeList, 'order');
        // LoadNode(XMLNodeList, XMLNode, 0);
        // lNbException := 0;
        // IF XMLNodeList.length > 0 THEN
        //     REPEAT
        //         lNbException += 1;
        //         XMLNode := XMLNodeList.nextNode;
        //     UNTIL ISCLEAR(XMLNode);
        // // FIN ANI Le 24-03-2016

        // EnvoyerRequeteGET('api/orders/?filter[ref_cde_navision]=new' + LFiltreDate, CompanyInfo."Url Boutique Prestashop", XmlOut);
        // // TEST // EnvoyerRequeteGET('api/orders/?1' + LFiltreDate, CompanyInfo."Url Boutique Prestashop", XmlOut);

        // //EnvoyerRequeteGET('api/orders/?filter[id]=234274', CompanyInfo."Url Boutique Prestashop", XmlOut);

        // LoadNodeList(XmlOut, XMLNodeList, 'order');
        // LoadNode(XMLNodeList, XMLNode, 0);

        // // ANI Le 24-03-2016 : FE20160316[Ticket 8505] => ne pas récupérer les commandes en erreur de paiement (le nb de cde tiens compte des cde en erreur de paiement)
        // lNbCde := XMLNodeList.length - lNbException;
        // FctDebug(FORMAT(lNbCde) + ' cde');
        // //MESSAGE(FORMAT(XMLNodeList.length));

        // IF lNbCde = 0 THEN ERROR('Aucune commande à récupérer !');

        // IF NOT CONFIRM('Récupérer %1 commande(s)', TRUE, lNbCde) THEN
        //     EXIT;
        // // FIN ANI Le 24-03-2016

        // // On Charge la liste des nouvelles commande dans un tableau
        // REPEAT
        //     NbCde += 1;
        //     LListeOrder[NbCde] := FORMAT(XMLNode.attributes().getNamedItem('id').text);
        //     XMLNode := XMLNodeList.nextNode;
        // UNTIL ISCLEAR(XMLNode);

        // Window.OPEN(ESK001);

        // // On parcours chaque nouvelle commande pour récupérer les éléments et l'intégrer
        // FOR i := 1 TO NbCde DO BEGIN
        //     Window.UPDATE(1, LListeOrder[i]);
        //     Window.UPDATE(2, ROUND(i / NbCde * 10000, 1));
        //     CLEAR(XmlOut);
        //     CREATE(XmlOut, FALSE, TRUE);
        //     FctDebug(' --- Debut Intégration cde ' + LListeOrder[i]);
        //     // Lecture Xml De la commande
        //     EnvoyerRequeteGET('api/orders/' + LListeOrder[i], CompanyInfo."Url Boutique Prestashop", XmlOut);
        //     // Intégration de la cde
        //     IntégrerCommandeTmp(XmlOut);
        //     //VérifierClient(XmlOut);
        // END;
        // Window.CLOSE;

        // MESSAGE('Terminé !');
    end;

    //TODO
    // local procedure "IntégrerCommandeTmp"(_pXmlOut: Automation)
    // var
    // LWebCde: Record "Web Import Données";
    // LXMLNodeList: Automation;
    // LXMLNode: Automation;
    // LXmlOutCustomer: Automation;
    // LXmlAddr: Automation;
    // LCust: Record Customer;
    // LIdAdresseFac: Code[10];
    // LDate: Code[10];
    // LCampagne: Record Campaign;
    // LIdCustomerThread: Code[10];
    // LTabComment: array[20] of Code[10];
    // NbComment: Integer;
    // LComment: Text;
    // LSalesCommentLine: Record "Sales Comment Line";
    // j: Integer;
    // LNoLigneCde: Integer;
    // LXmlOutCom: Automation;
    // LXMLNodeList2: Automation;
    // LXMLNode2: Automation;
    // cpt: Integer;
    // LXmlAddrLivr: Automation;
    // LXMLNodeListAdrLivr: Automation;
    // LXMLNodeAdrLivr: Automation;
    // NomLivraisonWeb: Text[250];
    // lPhoneNoBegin: Code[2];
    // LTransport: Text[100];
    // lTxtCompany: Text;
    // lCodPointRelais: Code[6];
    // ShippingAgentServices: Record "Shipping Agent Services";
    // tmpShipment: Text[20];
    // lbNewClient: Boolean;
    // tmp_relay: Text[20];
    // begin

    //     LoadNodeList(XmlOut, LXMLNodeList, 'order');
    //     LoadNode(LXMLNodeList, LXMLNode, 0);

    //     // ANI Le 24-03-2016 : FE20160316[Ticket 8505] => ne pas récupérer les commandes en erreur de paiement
    //     IF (LXMLNode.selectNodes('current_state').item(0).text = PAYMENT_ERR_CODE) THEN BEGIN
    //         FctDebug('erreur paiement cde ' + LXMLNode.selectNodes('id').item(0).text);
    //         EXIT;
    //     END;
    //     // FIN ANI Le 24-03-2016


    //     // ANI Le 25-03-2016 : en test et en cas de réimportation d'une commande déjà intégrée => suppression de la commande existante
    //     IF BaseTests() THEN
    //         IF LWebCde.GET(LXMLNode.selectNodes('id').item(0).text) THEN LWebCde.DELETE;
    //     // FIN ANI Le 25-03-2016

    //     //FBRUN LE 24/08/20 ticket 54587
    //     IF LWebCde.GET(LXMLNode.selectNodes('id').item(0).text) THEN BEGIN
    //         MESSAGE('ATTENTION : possible doublon Pour la commande %1', LWebCde."Id Commande");
    //         LWebCde.DELETE;
    //     END;

    //     CLEAR(LWebCde);
    //     LWebCde.VALIDATE("Id Commande", LXMLNode.selectNodes('id').item(0).text);
    //     LWebCde.VALIDATE("Id Client", LXMLNode.selectNodes('id_customer').item(0).text);
    //     LWebCde.VALIDATE("Id Cart", LXMLNode.selectNodes('id_cart').item(0).text);
    //     LWebCde.VALIDATE("Id Adresse", LXMLNode.selectNodes('id_address_delivery').item(0).text);
    //     LWebCde.VALIDATE("Mode de règlement", LXMLNode.selectNodes('payment').item(0).text);

    //     // AD Le 22-12-2015 =>
    //     IF LXMLNode.selectNodes('part').item(0).text <> '' THEN BEGIN
    //         IF NOT LCampagne.GET(LXMLNode.selectNodes('part').item(0).text) THEN BEGIN
    //             LCampagne."No." := LXMLNode.selectNodes('part').item(0).text;
    //             //FBRUN LE 24/08/20 ticket 54587
    //             //LCampagne.INSERT;
    //             IF LCampagne.INSERT THEN;
    //         END;
    //         LWebCde.VALIDATE("Campaign No.", LCampagne."No.");
    //     END;

    //     LWebCde.VALIDATE("Campaign No.", LCampagne."No.");

    //     LDate := COPYSTR(LXMLNode.selectNodes('date_add').item(0).text, 1, 10);
    //     EVALUATE(LWebCde."Date Commande Web", COPYSTR(LDate, 9, 2) + COPYSTR(LDate, 6, 2) + COPYSTR(LDate, 1, 4));

    //     //FBRUN LE 24/08/20 ticket 54587
    //     //LWebCde.INSERT(TRUE);
    //     IF NOT LWebCde.INSERT(TRUE) THEN LWebCde.MODIFY(TRUE);

    //     XmlIn := XmlOut;


    //     LXMLNode.selectNodes('ref_cde_navision').item(0).text := 'TMPOK';
    //     EnvoyerRequetePUT('api/orders/' + LXMLNode.selectNodes('id').item(0).text, CompanyInfo."Url Boutique Prestashop", XmlIn);


    //     // Lecture des Infos du client
    //     LIdAdresseFac := LXMLNode.selectNodes('id_address_invoice').item(0).text;

    //     CLEAR(LXmlOutCustomer);
    //     CREATE(LXmlOutCustomer, FALSE, TRUE);
    //     EnvoyerRequeteGET('api/customers/' + LWebCde."Id Client",
    //             CompanyInfo."Url Boutique Prestashop", LXmlOutCustomer);

    //     LoadNodeList(LXmlOutCustomer, LXMLNodeList, 'customer');
    //     LoadNode(LXMLNodeList, LXMLNode, 0);

    //     LWebCde.VALIDATE("Nom Personne", UPPERCASE(LXMLNode.selectNodes('lastname').item(0).text));
    //     LWebCde.VALIDATE("Prénom Personne", UPPERCASE(LXMLNode.selectNodes('firstname').item(0).text));
    //     LWebCde.VALIDATE(Particule, UPPERCASE(LXMLNode.selectNodes('id_gender').item(0).text));
    //     LWebCde.VALIDATE("E-Mail", LXMLNode.selectNodes('email').item(0).text);

    //     // AD Le 04-05-2017 => Ticket 16376
    //     IF STRPOS(UPPERCASE(LWebCde."E-Mail"), 'SEPTFONS.COM') <> 0 THEN
    //         LWebCde.VALIDATE("E-Mail", '');
    //     // FIN AD Le 04-05-2017

    //     CLEAR(LXmlAddr);
    //     CREATE(LXmlAddr, FALSE, TRUE);
    //     EnvoyerRequeteGET('api/addresses/' + LIdAdresseFac,
    //           CompanyInfo."Url Boutique Prestashop", LXmlAddr);
    //     LoadNodeList(LXmlAddr, LXMLNodeList, 'address');
    //     LoadNode(LXMLNodeList, LXMLNode, 0);

    //     // AD Le 04-01-2015 => Demande de FA -> On inverse les données Prestashop
    //     //LWebCde.VALIDATE(Address, UPPERCASE(LXMLNode.selectNodes('address1').item(0).text));
    //     //LWebCde.VALIDATE("Address 2", UPPERCASE(LXMLNode.selectNodes('address2').item(0).text));
    //     LWebCde.VALIDATE(Address, UPPERCASE(LXMLNode.selectNodes('address2').item(0).text));
    //     LWebCde.VALIDATE("Address 2", UPPERCASE(LXMLNode.selectNodes('address1').item(0).text));
    //     // FIN AD Le 04-01-2015

    //     //LWebCde.VALIDATE(County, UPPERCASE(LXMLNode.selectNodes('lastname').item(0).text));
    //     LWebCde."Post Code" := LXMLNode.selectNodes('postcode').item(0).text;
    //     LWebCde.VALIDATE(City, UPPERCASE(LXMLNode.selectNodes('city').item(0).text));
    //     LWebCde.VALIDATE("Phone No.", LXMLNode.selectNodes('phone').item(0).text);
    //     LWebCde.VALIDATE("GSM No.", LXMLNode.selectNodes('phone_mobile').item(0).text);
    //     // ANI Le 18-10-2016 FE20161003 Téléphone commençant par 06 ou 07 => téléphone mobile (Ticket 15505)
    //     IF LWebCde."Phone No." <> '' THEN BEGIN
    //         lPhoneNoBegin := COPYSTR(LWebCde."Phone No.", 1, 2);
    //         IF lPhoneNoBegin IN ['06', '07'] THEN BEGIN
    //             LWebCde."GSM No." := LWebCde."Phone No.";
    //             LWebCde."Phone No." := '';
    //         END;
    //     END;

    //     //Formatage des numéros de téléphone
    //     //supprimer les indicatifs téléphonique français et les espaces présent dans les commandes web soit +33, 0033 et +0033 sur les téléphone fixe ou mobile
    //     LWebCde.VALIDATE("Phone No.", FormatPhoneNumber(LWebCde."Phone No."));
    //     LWebCde.VALIDATE("GSM No.", FormatPhoneNumber(LWebCde."GSM No."));

    //     // FIN ANI Le 18-10-2016 FE20161003
    //     lTxtCompany := LXMLNode.selectNodes('company').item(0).text;
    //     CLEAR(lCodPointRelais);
    //     FNulGetPointRelais(lTxtCompany, lCodPointRelais);

    //     LWebCde.VALIDATE("Code Point Relais", lCodPointRelais);


    //     LWebCde.VALIDATE("Country/Region Code", TrouverPaysPrestashop(LXMLNode.selectNodes('id_country').item(0).text));

    //     // GB Le 12102016 : Récupération données transporteur suite modif webservice prestashop
    //     LoadNodeList(XmlOut, LXMLNodeList, 'transporteur');
    //     LoadNode(LXMLNodeList, LXMLNode, 0);

    //     IF LXMLNodeList.length <> 0 THEN BEGIN
    //         /*
    //           CASE LXMLNode.selectNodes('code_transporteur').item(0).text OF
    //           //Colissimo (La Poste) AVEC signature LPDOS
    //            '107': BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'DOS'); END;     //37

    //           //COLISSIMO (La Poste) sans signature
    //            '109': BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'DOM'); END;       //1

    //           //COLISSIMO BELGIQUE
    //            'xxx': BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'BOM'); END;       //5


    //           //Colissimo EUROPE et EXPORT
    //            '122': BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'COLI'); END;       //2

    //           //Colissimo DOM TOM
    //            'YYY': BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'CDS'); END;       //3


    //           //DPD en POINT RELAIS
    //            '113': BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'REL'); END;         //36

    //           //DPD Livraison sur lieu de travail
    //            '121': BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'NOR'); END;       //38

    //           //PREDICT livraison à domicile sur rendez-vous SMS
    //            '112': BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'PRE'); END;         //6

    //           //Livraison internationale par DPD
    //            '73': BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'NOR'); END;          // 35

    //           //Transporteur pour colis de plus de 30 kg
    //            '123': BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'NOR'); END;           // 4
    //          END;
    //         */
    //         LTransport := LXMLNode.selectNodes('nom_prestation').item(0).text;

    //         //FA20210913 - Abbaye des Sept Fons - Codification Prestation de transport
    //         ShippingAgentServices.SETFILTER("Code PRESTASHOP", '<>%1', '');
    //         IF ShippingAgentServices.FINDFIRST() THEN
    //             REPEAT
    //             BEGIN
    //                 tmpShipment := '(' + ShippingAgentServices."Code PRESTASHOP" + ')';
    //                 IF STRPOS(LTransport, tmpShipment) <> 0 THEN BEGIN
    //                     LWebCde.VALIDATE("Code Transporteur", ShippingAgentServices."Shipping Agent Code");
    //                     LWebCde.VALIDATE("Code Prestation Transp", ShippingAgentServices.Code);
    //                 END;
    //             END;
    //             UNTIL ShippingAgentServices.NEXT() = 0;

    //         /*
    //        IF STRPOS(LTransport, '(LPA)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'DOS'); END;
    //        IF STRPOS(LTransport, '(LPS)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'DOM'); END;
    //        IF STRPOS(LTransport, '(LPB)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'BOM'); END;
    //        IF STRPOS(LTransport, '(LPE)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'COLI'); END;
    //        IF STRPOS(LTransport, '(LPDT)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'LP'); LWebCde.VALIDATE("Code Prestation Transp",'CDS'); END;
    //        IF STRPOS(LTransport, '(DRE)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'REL'); END;
    //        IF STRPOS(LTransport, '(DLT)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'NOR'); END;
    //        IF STRPOS(LTransport, '(DPR)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'PRE'); END;
    //        IF STRPOS(LTransport, '(DEX)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'NOR'); END;
    //        IF STRPOS(LTransport, '(TRA)') <> 0 THEN BEGIN LWebCde.VALIDATE("Code Transporteur",'T3'); LWebCde.VALIDATE("Code Prestation Transp",'NOR'); END;
    //         */
    //         //62Colissimo Belgique Allemagne Espagne Luembourg Angleterre LP  BOM
    //         //111Colissimo Export DOM TOM LP CDS

    //         //DEB
    //         //AVANT
    //         //LWebCde.VALIDATE("Code Point Relais",LXMLNode.selectNodes('relay_id').item(0).text);
    //         //APRES
    //         // GR le 23-11-2018
    //         lTxtCompany := LXMLNode.selectNodes('company').item(0).text;
    //         CLEAR(lCodPointRelais);
    //         FNulGetPointRelais(lTxtCompany, lCodPointRelais);

    //         LWebCde.VALIDATE("Code Point Relais", lCodPointRelais);
    //         //FIN
    //         //fbrun le 17/05/22
    //         tmp_relay := LXMLNode.selectNodes('relay_id').item(0).text;
    //         IF tmp_relay <> '' THEN
    //             LWebCde.VALIDATE("Code Point Relais", tmp_relay);
    //         //fin fbrun



    //         LWebCde.VALIDATE("GSM dest", LXMLNode.selectNodes('gsm_dest').item(0).text);

    //         //{ AD Le 19-10-2016 => Je vire car je sais pas pourquoi ca met la merde
    //         NomLivraisonWeb := LXMLNode.selectNodes('firstname').item(0).text + ' ' + LXMLNode.selectNodes('lastname').item(0).text;
    //         LWebCde.VALIDATE("Nom Livraison Web", NomLivraisonWeb);

    //         LWebCde.VALIDATE("Nom Personne Livraison Web", LXMLNode.selectNodes('lastname').item(0).text);
    //         LWebCde.VALIDATE("Prénom Personne Livraison Web", UPPERCASE(LXMLNode.selectNodes('firstname').item(0).text));


    //         IF LXMLNode.selectNodes('company').item(0).text <> '' THEN BEGIN
    //             LWebCde.VALIDATE("Adresse Livraison Web", LXMLNode.selectNodes('company').item(0).text);
    //             //LWebCde.VALIDATE("Adresse 2 Livraison Web",LXMLNode.selectNodes('address2').item(0).text);
    //             //LWebCde.VALIDATE("Adresse 3 livraison Web",LXMLNode.selectNodes('address1').item(0).text);
    //             //FBRUN LE 12/01/24  20231216-1
    //             LWebCde.VALIDATE("Adresse 2 Livraison Web", LXMLNode.selectNodes('address1').item(0).text);
    //             LWebCde.VALIDATE("Adresse 3 livraison Web", LXMLNode.selectNodes('address2').item(0).text);

    //         END
    //         ELSE BEGIN
    //             //FBRUN LE 12/01/24  20231216-1
    //             //LWebCde.VALIDATE("Adresse Livraison Web",LXMLNode.selectNodes('address2').item(0).text);
    //             //LWebCde.VALIDATE("Adresse 2 Livraison Web",LXMLNode.selectNodes('address1').item(0).text);
    //             LWebCde.VALIDATE("Adresse Livraison Web", LXMLNode.selectNodes('address1').item(0).text);
    //             LWebCde.VALIDATE("Adresse 2 Livraison Web", LXMLNode.selectNodes('address2').item(0).text);

    //         END;

    //         LWebCde."Code Postal Livraison Web" := LXMLNode.selectNodes('postcode').item(0).text;
    //         LWebCde."Ville Livraison Web" := UPPERCASE(LXMLNode.selectNodes('city').item(0).text);
    //         LWebCde."Pays Livraison Web" := LXMLNode.selectNodes('iso_code').item(0).text;

    //         // }
    //     END;
    //     //FIN GB Le 12102016

    //     LWebCde.MODIFY();

    //     CLEAR(LXmlOutCom);
    //     CREATE(LXmlOutCom, FALSE, TRUE);

    //     EnvoyerRequeteGET('api/customer_threads/?filter[id_order]=' + LWebCde."Id Commande", CompanyInfo."Url Boutique Prestashop", LXmlOutCom);

    //     LoadNodeList(LXmlOutCom, LXMLNodeList2, 'customer_thread');
    //     LoadNode(LXMLNodeList2, LXMLNode2, 0);

    //     IF LXMLNodeList2.length <> 0 THEN BEGIN

    //         LIdCustomerThread := LXMLNode2.attributes().getNamedItem('id').text;
    //         EnvoyerRequeteGET('api/customer_messages/?filter[id_customer_thread]=' + LIdCustomerThread, CompanyInfo."Url Boutique Prestashop", LXmlOutCom);

    //         LoadNodeList(LXmlOutCom, LXMLNodeList2, 'customer_message');
    //         LoadNode(LXMLNodeList2, LXMLNode2, 0);
    //         CLEAR(LTabComment);
    //         NbComment := 0;
    //         LNoLigneCde := 0;

    //         IF LXMLNodeList2.length <> 0 THEN BEGIN
    //             REPEAT
    //                 NbComment += 1;
    //                 LTabComment[NbComment] := FORMAT(LXMLNode2.attributes().getNamedItem('id').text);
    //                 LXMLNode2 := LXMLNodeList2.nextNode;
    //             UNTIL ISCLEAR(LXMLNode2);

    //             FOR cpt := 1 TO NbComment DO BEGIN
    //                 EnvoyerRequeteGET('api/customer_messages/' + LTabComment[cpt], CompanyInfo."Url Boutique Prestashop", LXmlOutCom);
    //                 LoadNodeList(LXmlOutCom, LXMLNodeList2, 'customer_message');
    //                 LoadNode(LXMLNodeList2, LXMLNode2, 0);
    //                 LComment := LXMLNode2.selectNodes('message').item(0).text;
    //                 // ANI Le 25-03-2016 : en test et en cas de réimportation d'une commande déjà intégrée => suppression de la commande existante
    //                 IF BaseTests() THEN BEGIN
    //                     CLEAR(LSalesCommentLine);
    //                     LSalesCommentLine.SETRANGE("Document Type", LSalesCommentLine."Document Type"::"Web Order");
    //                     LSalesCommentLine.SETRANGE("No.", LWebCde."Id Commande");
    //                     LSalesCommentLine.DELETEALL();
    //                 END;
    //                 // FIN ANI Le 25-03-2016

    //                 CLEAR(LSalesCommentLine);
    //                 LSalesCommentLine.VALIDATE("Document Type", LSalesCommentLine."Document Type"::"Web Order");
    //                 LSalesCommentLine.VALIDATE("No.", LWebCde."Id Commande");
    //                 LSalesCommentLine.VALIDATE("Show in Input", TRUE);
    //                 FOR j := 1 TO ROUND(STRLEN(LComment) / 60, 1, '>') DO BEGIN
    //                     LNoLigneCde += 10000;
    //                     LSalesCommentLine."Line No." := LNoLigneCde;
    //                     LSalesCommentLine.Comment := COPYSTR(LComment, 1 + ((j - 1) * 60), 60);
    //                     LSalesCommentLine.Date := TODAY; // GR le 02/11/17
    //                                                      //ici
    //                                                      //FBRUN LE 24/08/20 ticket 54587
    //                                                      //LSalesCommentLine.INSERT;
    //                     IF LSalesCommentLine.INSERT THEN;
    //                 END;

    //             END;


    //         END;

    //     END;


    //     // rapprochement du client
    //     lbNewClient := TRUE;
    //     CLEAR(LCust);
    //     LCust.SETRANGE("Nature Commande", LCust."Nature Commande"::"V.P.C.");
    //     LCust.SETRANGE("Identifiant PrestaShop", LWebCde."Id Client");
    //     IF LCust.FINDFIRST() THEN BEGIN
    //         LWebCde."No Client Nav" := LCust."No.";
    //         LCust.VALIDATE("Phone No.", FormatPhoneNumber(LCust."Phone No."));
    //         LCust.VALIDATE("GSM No.", FormatPhoneNumber(LCust."GSM No."));
    //         LCust.VALIDATE("E-Mail", LWebCde."E-Mail");
    //         lbNewClient := FALSE;
    //     END
    //     ELSE BEGIN
    //         LCust.SETRANGE("Identifiant PrestaShop");
    //         LCust.SETRANGE("Nom Personne", LWebCde."Nom Personne");
    //         //LCust.SETRANGE("E-Mail", LWebCde."E-Mail");
    //         LCust.SETRANGE(City, LWebCde.City);
    //         LCust.SETRANGE("Post Code", LWebCde."Post Code");
    //         IF LCust.COUNT = 1 THEN BEGIN
    //             LCust.FINDFIRST();
    //             //LWebCde."No Client Nav" := LCust."No.";
    //             LCust.VALIDATE("Identifiant PrestaShop", LWebCde."Id Client");
    //             LCust.VALIDATE("Phone No.", FormatPhoneNumber(LCust."Phone No."));
    //             LCust.VALIDATE("GSM No.", FormatPhoneNumber(LCust."GSM No."));
    //             //LCust.VALIDATE("E-Mail", LWebCde."E-Mail");
    //             LCust.MODIFY();
    //             lbNewClient := FALSE;
    //         END
    //         ELSE BEGIN
    //             IF LCust.COUNT > 1 THEN
    //                 lbNewClient := FALSE;
    //         END;
    //     END;

    //     LWebCde.MODIFY();

    //     //Création automatique d'un client si
    //     //Si c'est un nouveau client
    //     //si pays du donneur d'ordre est la France et que la zone commentaires est vide
    //     //si le partenaire ne commence pas par les 3 caractères ATO,
    //     //il n'y a pas d'espace dans le champ nom et le client doit être créé automatiquement sans déclencher la fenêtre de recherche client pour rattaché le client Nav.

    //     IF (lbNewClient) AND (LWebCde."Country/Region Code" = 'FR') AND (NbComment = 0) AND (COPYSTR(LWebCde."Campaign No.", 1, 3) <> 'ATO') AND (STRPOS(LWebCde."Nom Personne", ' ') = 0) THEN BEGIN
    //         LWebCde.VALIDATE("No Client Nav", LWebCde.CreerClient);
    //         LWebCde.MODIFY();
    //     END;

    //     /*AD Le 04-01-2016 => Demande de frère Alexis => On ne fait pas la modification de la fiche Navision
    //     IF LWebCde."No Client Nav" <> '' THEN BEGIN
    //       // Mise à jour de l'adresse du client
    //       LCust.VALIDATE("Nom Personne", LWebCde."Nom Personne");
    //       LCust.VALIDATE("Prénom Personne", LWebCde."Prénom Personne");
    //       LCust.VALIDATE("E-Mail", LWebCde."E-Mail");
    //       LCust.VALIDATE(Address, LWebCde.Address);
    //       LCust.VALIDATE("Address 2", LWebCde."Address 2");
    //       LCust.VALIDATE(County, LWebCde.County);
    //       LCust."Post Code" := LWebCde."Post Code";
    //       LCust.City := LWebCde.City;
    //       //Formatage des tel clients si trouvé

    //       LCust.VALIDATE("Phone No.", LWebCde."Phone No.");
    //       LCust.VALIDATE("Telex No.", LWebCde."Telex No.");
    //       LCust.GestionNomComplet;
    //       LCust.GestionSearchName;
    //       LCust.MODIFY();
    //     END;
    //     */

    //     COMMIT();
    //     //SLEEP(2000);

    // end;

    procedure "IntégrerCommandesNav"(_pDateLimite: Date)
    var
        LWebCde: Record "Web Import Données";
    begin
        SalesSetup.GET();
        SalesSetup.TESTFIELD("Default Web Campaign No.");
        SalesSetup.TESTFIELD("Code Ressource Port LAD");
        SalesSetup.TESTFIELD("Code produit catalogue LAD");
        CompanyInfo.GET();
        Identifiant := CompanyInfo."Identifiant Http PrestaShop";

        // On va parcourir toutes les commandes de la table TMP qui ont le client
        CLEAR(LWebCde);

        LWebCde.SETRANGE("Integration status", FALSE);
        LWebCde.SETFILTER("No Client Nav", '<>%1', '');
        LWebCde.SETRANGE("Date Commande Web", 0D, _pDateLimite);

        //LWebCde.SETRANGE("Id Commande", '233915');  // ICI
        IF LWebCde.FINDSET(TRUE) THEN BEGIN
            CounterTotal := LWebCde.COUNT;
            Window.OPEN(ESK001);
            REPEAT
                Counter := Counter + 1;
                Window.UPDATE(1, LWebCde."Id Commande");
                Window.UPDATE(2, ROUND(Counter / CounterTotal * 10000, 1));
                //TODO CréerCommande(LWebCde);
                LWebCde.VALIDATE("Integration status", TRUE);
                LWebCde.MODIFY();
            UNTIL LWebCde.NEXT() = 0;
        END;
    end;

    //TODO
    // local procedure "CréerCommande"(var _pCdeWeb: Record 50046)
    // var
    //     LXmlOutAdresse: Automation;
    //     LXmlOutCde: Automation;
    //     LXmlOutLgCde: Automation;
    //     XMLNodeList: Automation;
    //     XMLNode: Automation;
    //     LSalesHeader: Record "Sales Header";
    //     LSalesLine: Record "Sales Line";
    //     LShipAddr: Record "Ship-to Address";
    //     LrefExterne: Record 5717;
    //     LItem: Record Item;
    //     LNoLigneCde: Integer;
    //     LRef: Code[10];
    //     LGratuit: Boolean;
    //     LGestionExp: Codeunit "Gestion Expeditions";
    //     LCustEcr: Record "Cust. Ledger Entry";
    //     LCampagne: Record Campaign;
    //     LSalesComentLine: Record "Sales Comment Line";
    //     LSalesComentLine2: Record "Sales Comment Line";
    //     LAdrLiv: Code[10];
    //     LTransferText: Codeunit "Transfer Extended Text";
    //     tmp_decimal: Decimal;
    //     lTauxTVA: Decimal;
    //     lParametreTVAIntracom: Record ParametreTVAIntracom;
    //     lMontantHT: Decimal;
    //     lMontantTTC: Decimal;
    //     lXMLNode_MontantHT: Automation;
    //     lXMLNode_MontantTTC: Automation;
    //     lXMLNode_TauxTVA: Automation;
    //     tmp: Text[1024];
    // begin

    //     // Intégration de l'entête
    //     // -----------------------
    //     LSalesHeader.INIT();
    //     LSalesHeader.SetHideValidationDialog(TRUE);
    //     LSalesHeader."No." := '';
    //     LSalesHeader."Document Type" := LSalesHeader."Document Type"::Invoice;
    //     LSalesHeader."Canal Création VPC" := LSalesHeader."Canal Création VPC"::Web;
    //     LSalesHeader.INSERT(TRUE);

    //     LSalesHeader.VALIDATE("Sell-to Customer No.", _pCdeWeb."No Client Nav");
    //     LAdrLiv := '';
    //     // AD Le 12-07-2016
    //     LAdrLiv := _pCdeWeb."Code Adresse Nav";
    //     IF LAdrLiv = '' THEN BEGIN
    //         // FIN AD Le 12-07-2016
    //         CLEAR(LXmlOutAdresse);
    //         CREATE(LXmlOutAdresse, FALSE, TRUE);
    //         EnvoyerRequeteGET('api/addresses/' + _pCdeWeb."Id Adresse",
    //               CompanyInfo."Url Boutique Prestashop", LXmlOutAdresse);
    //         LAdrLiv := CreerAdresseLivrason(LXmlOutAdresse, LSalesHeader."Sell-to Customer No.", _pCdeWeb);
    //     END;

    //     IF LAdrLiv <> '' THEN
    //         LSalesHeader.VALIDATE("Ship-to Code", LAdrLiv);

    //     // Mise à jour des infos de l'entête
    //     LSalesHeader."External Document No." := 'PRESTASHOP_' + _pCdeWeb."Id Commande";
    //     LSalesHeader."Your Reference" := _pCdeWeb."Id Commande";
    //     IF EVALUATE(LSalesHeader."Id Prestashop", _pCdeWeb."Id Commande") THEN;
    //     LSalesHeader.VALIDATE("Document Date", WORKDATE());


    //     //GB Le 12-10-2016 : FE20161005 Gestion DPD
    //     IF (_pCdeWeb."Code Transporteur" <> '') AND (_pCdeWeb."Code Prestation Transp" <> '') THEN BEGIN
    //         LSalesHeader.VALIDATE("Shipping Agent Code", _pCdeWeb."Code Transporteur");
    //         LSalesHeader.VALIDATE("Shipping Agent Service Code", _pCdeWeb."Code Prestation Transp");
    //     END;
    //     LSalesHeader."Code point relai" := _pCdeWeb."Code Point Relais";
    //     //FIN GB Le 12-10-2106


    //     // Mise à jour de la commande
    //     LSalesHeader.MODIFY();
    //     COMMIT();

    //     // On va lire la commande et mettre à jour la commande PRESTASHOP
    //     CLEAR(LXmlOutCde);
    //     CREATE(LXmlOutCde, FALSE, TRUE);
    //     EnvoyerRequeteGET('api/orders/' + _pCdeWeb."Id Commande", CompanyInfo."Url Boutique Prestashop", LXmlOutCde);
    //     LoadNodeList(LXmlOutCde, XMLNodeList, 'order');
    //     LoadNode(XMLNodeList, XMLNode, 0);
    //     XmlIn := LXmlOutCde;
    //     XMLNode.selectNodes('ref_cde_navision').item(0).text := LSalesHeader."No.";

    //     EnvoyerRequetePUT('api/orders/' + XMLNode.selectNodes('id').item(0).text, CompanyInfo."Url Boutique Prestashop", XmlIn);
    //     SLEEP(2000);
    //     _pCdeWeb."Integration Document No." := LSalesHeader."No.";


    //     LSalesHeader.Id_card := XMLNode.selectNodes('id_cart').item(0).text;
    //     // Récupération du montant du port
    //     LSalesHeader."Mt Port LAD" := ConvertDecimal(XMLNode.selectNodes('total_shipping').item(0).text);
    //     LSalesHeader.VALIDATE("Mt Port LAD");

    //     // Remise LAD    total_discounts_tax_incl
    //     LSalesHeader."Mt Remise LAD" := ConvertDecimal(XMLNode.selectNodes('total_discounts_tax_incl').item(0).text);
    //     LSalesHeader.VALIDATE("Mt Remise LAD");

    //     // FBO le 09-06-2017 => FE20170503
    //     LSalesHeader."Ref Cde Prestashop" := XMLNode.selectNodes('reference').item(0).text;
    //     LSalesHeader.VALIDATE("Ref Cde Prestashop");
    //     // FIN FBO le 09-06-2017

    //     IF _pCdeWeb."Mode de règlement" = '' THEN
    //         _pCdeWeb."Mode de règlement" := XMLNode.selectNodes('payment').item(0).text;

    //     // Récupération du montant payé
    //     LSalesHeader."Montant paiement" := ConvertDecimal(XMLNode.selectNodes('total_paid').item(0).text);
    //     LSalesHeader.VALIDATE("Montant paiement");

    //     IF _pCdeWeb."Campaign No." <> '' THEN
    //         LSalesHeader.VALIDATE("Campaign No.", _pCdeWeb."Campaign No.")
    //     ELSE
    //         LSalesHeader.VALIDATE("Campaign No.", SalesSetup."Default Web Campaign No.");

    //     // Mise à jour de l'adresse de facturation
    //     /*
    //     CLEAR(LXmlOutAdresse);
    //     CREATE(LXmlOutAdresse,FALSE,TRUE);
    //     EnvoyerRequeteGET('api/addresses/' +  XMLNode.selectNodes('id_address_invoice').item(0).text,
    //           CompanyInfo."Url Boutique Prestashop", LXmlOutAdresse);
    //     LoadNodeList(LXmlOutAdresse,XMLNodeList,'address');
    //     LoadNode(XMLNodeList,XMLNode,0);
    //     ChargerAdresseFacturation(LSalesHeader,XMLNodeList);
    //     */


    //     CASE _pCdeWeb."Mode de règlement" OF
    //         'Atos':
    //             LSalesHeader.VALIDATE("Payment Method Code", 'CB');
    //         'Chèque':
    //             LSalesHeader.VALIDATE("Payment Method Code", 'CH');
    //         'PayPal':
    //             LSalesHeader.VALIDATE("Payment Method Code", 'PAY');
    //         'Virement bancaire':
    //             LSalesHeader.VALIDATE("Payment Method Code", 'VIA');
    //     END;

    //     IF (LSalesHeader."Payment Method Code" <> 'CB') AND (LSalesHeader."Payment Method Code" <> 'PAY') THEN BEGIN
    //         LSalesHeader.VALIDATE("On Hold", LSalesHeader."Payment Method Code");
    //         LSalesHeader.VALIDATE("Montant paiement", 0);
    //     END;

    //     LSalesHeader."Facture Dans le Colis" := LSalesHeader."Ship-to Name" = LSalesHeader."Sell-to Customer Name";


    //     LSalesHeader."Nom Livraison Web" := _pCdeWeb."Nom Livraison Web";
    //     LSalesHeader."Adresse Livraison Web" := _pCdeWeb."Adresse Livraison Web";
    //     LSalesHeader."Adresse 2 Livraison Web" := _pCdeWeb."Adresse 2 Livraison Web";
    //     LSalesHeader."Adresse 3 Livraison Web" := _pCdeWeb."Adresse 3 livraison Web";
    //     LSalesHeader."Code Postal Livraison Web" := _pCdeWeb."Code Postal Livraison Web";
    //     LSalesHeader."Ville Livraison Web" := _pCdeWeb."Ville Livraison Web";
    //     LSalesHeader."Pays Livraison Web" := _pCdeWeb."Pays Livraison Web";

    //     // ANI Le 05-04-2016 : FE20160316
    //     LSalesHeader."Phone No." := _pCdeWeb."Phone No.";
    //     LSalesHeader."GSM No." := _pCdeWeb."GSM No.";
    //     // FIN ANI Le 05-04-2016 : FE20160316

    //     //GB Le 12-10-2016 : FE20161005
    //     //Si téléphone communiqué pour livraison autre que tel standard, on écrase

    //     IF _pCdeWeb."GSM dest" <> '' THEN BEGIN
    //         IF LAdrLiv = '' THEN    // FBO le 31-07-2018
    //             LSalesHeader."GSM No." := _pCdeWeb."GSM dest";
    //         LSalesHeader."Ship-to GSM No." := _pCdeWeb."GSM dest";
    //     END;

    //     // FBO le 30-07-2018 => ticket 26032
    //     // IF (LSalesHeader."Ship-to GSM No." = '') AND (LSalesHeader."GSM No."<>'') THEN
    //     //      LSalesHeader."Ship-to GSM No." := LSalesHeader."GSM No.";
    //     // FIN FBO le 30-07-2018

    //     //FIN GB Le 12-10-2016

    //     //GB Le 12/12/2016 : Ticket 17445
    //     IF (_pCdeWeb."E-Mail" <> '') AND (STRPOS(UPPERCASE(_pCdeWeb."E-Mail"), 'SEPTFONS.COM') = 0) THEN
    //         LSalesHeader."Ship-to E-mail" := _pCdeWeb."E-Mail";
    //     //Fin GB Le 12/12/2016

    //     // Mise à jour de la commande
    //     LSalesHeader.MODIFY();

    //     // On va lire les lignes pour intégrer les produits
    //     lBuffer.SETRANGE("G/L Account No.");
    //     lBuffer.DELETEALL();

    //     LoadNodeList(LXmlOutCde, XMLNodeList, 'order_row');
    //     LoadNode(XMLNodeList, XMLNode, 0);

    //     LNoLigneCde := 0;
    //     REPEAT
    //         LNoLigneCde += 10000;

    //         LRef := XMLNode.selectNodes('product_reference').item(0).text;
    //         LGratuit := COPYSTR(LRef, 1, 1) = 'G';
    //         LRef := DELCHR(LRef, '<', 'G');

    //         CLEAR(LrefExterne);
    //         LrefExterne.SETRANGE("Cross-Reference Type", LrefExterne."Cross-Reference Type"::" ");
    //         LrefExterne.SETRANGE("Cross-Reference No.", LRef);
    //         LrefExterne.FINDFIRST();
    //         LItem.GET(LrefExterne."Item No.");

    //         CLEAR(LSalesLine);
    //         LSalesLine.INIT();
    //         LSalesLine.SetHideValidationDialog(TRUE);
    //         LSalesLine."Document Type" := LSalesHeader."Document Type";
    //         LSalesLine."Document No." := LSalesHeader."No.";
    //         LSalesLine."Line No." := LNoLigneCde;
    //         LSalesLine.Type := LSalesLine.Type::Item;

    //         IF LItem.Blocked THEN BEGIN
    //             LSalesLine.Type := 0;
    //             LSalesLine.Description := STRSUBSTNO(ESK004, LItem."No.");
    //         END
    //         ELSE BEGIN
    //             LSalesLine.VALIDATE("Cross-Reference No.", LRef);
    //             LSalesLine."Currency Code" := LSalesHeader."Currency Code";
    //             EVALUATE(LSalesLine.Quantity, XMLNode.selectNodes('product_quantity').item(0).text);
    //             LSalesLine.VALIDATE(Quantity);
    //             LSalesLine.INSERT(TRUE);

    //             //fbrun le 21/06/2021
    //             //LSalesLine.VALIDATE("Unit Price", ConvertDecimal(XMLNode.selectNodes('unit_price_tax_incl').item(0).text));
    //             tmp_decimal := ROUND(ConvertDecimal(XMLNode.selectNodes('unit_price_tax_incl').item(0).text), 0.01, '=');
    //             LSalesLine.VALIDATE("Unit Price", tmp_decimal);
    //             //fin fbrun

    //             IF LGratuit THEN
    //                 LSalesLine.VALIDATE("Line Discount 1 %", 100);

    //             LSalesLine.MODIFY(TRUE);

    //         END;
    //         /*AD Le 04-01-2015 => Changement d'avis de FA
    //         // Si ce n'est pas la premère commande et que c'est un gratuit, on ne prend pas en compte.
    //         LCustEcr.SETCURRENTKEY("Document Type","Customer No.","Global Dimension 1 Code","Global Dimension 2 Code","Posting Date","Currency Code");
    //         LCustEcr.SETRANGE("Document Type", LCustEcr."Document Type"::Invoice);
    //         LCustEcr.SETRANGE("Customer No.", LSalesHeader."Sell-to Customer No.");
    //         IF LGratuit AND (NOT LCustEcr.ISEMPTY) THEN  LSalesLine.DELETE;
    //         */
    //         // AD Le 26-01-2016 => Tranfert texte etendus
    //         IF LTransferText.SalesCheckIfAnyExtText(LSalesLine, TRUE) THEN BEGIN
    //             LNoLigneCde += (10000 * LTransferText.NbExtText);
    //             LTransferText.InsertSalesExtText(LSalesLine);
    //         END;
    //         // FIN AD Le 27-11-2006

    //         //FA20210531
    //         lMontantTTC := ROUND(ConvertDecimal(XMLNode.selectSingleNode('total_price_tax_incl').text), 0.01, '=');
    //         lMontantHT := ROUND(ConvertDecimal(XMLNode.selectSingleNode('total_price_tax_excl').text), 0.01, '=');
    //         lTauxTVA := ROUND(ConvertDecimal(XMLNode.selectSingleNode('product_tax_rate').text), 0.01, '=');

    //         IF lParametreTVAIntracom.GET(LSalesHeader."Pays Livraison Web", lTauxTVA) AND (lTauxTVA > 0) THEN BEGIN
    //             DetectionMontantTVALigne(lParametreTVAIntracom, lMontantHT, lMontantTTC);
    //         END;

    //         XMLNode := XMLNodeList.nextNode;
    //     UNTIL ISCLEAR(XMLNode);

    //     // Si première commande, on met un catalogue
    //     CLEAR(LCustEcr);
    //     LCustEcr.SETCURRENTKEY("Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code");
    //     LCustEcr.SETRANGE("Document Type", LCustEcr."Document Type"::Invoice);
    //     LCustEcr.SETRANGE("Customer No.", LSalesHeader."Sell-to Customer No.");
    //     IF LCustEcr.ISEMPTY THEN BEGIN
    //         LNoLigneCde += 10000;
    //         LSalesLine.INIT();
    //         LSalesLine.SetHideValidationDialog(TRUE);
    //         LSalesLine."Document Type" := LSalesHeader."Document Type";
    //         LSalesLine."Document No." := LSalesHeader."No.";
    //         LSalesLine."Line No." := LNoLigneCde;
    //         LSalesLine.Type := LSalesLine.Type::Item;

    //         LSalesLine.VALIDATE("No.", SalesSetup."Code produit catalogue LAD");
    //         LSalesLine.VALIDATE(Quantity, 1);
    //         LSalesLine.VALIDATE("Unit Price", 0);
    //         LSalesLine.INSERT(TRUE);
    //     END;

    //     // AD Le 20-07-2015 => Insertion de la remise LAD
    //     IF LSalesHeader."Mt Remise LAD" <> 0 THEN BEGIN
    //         SalesSetup.GET();
    //         LNoLigneCde += 10000;
    //         LSalesLine.INIT();
    //         LSalesLine.SetHideValidationDialog(TRUE);
    //         LSalesLine."Document Type" := LSalesHeader."Document Type";
    //         LSalesLine."Document No." := LSalesHeader."No.";
    //         LSalesLine."Line No." := LNoLigneCde;
    //         LSalesLine.Type := LSalesLine.Type::Resource;

    //         LSalesLine.VALIDATE("No.", SalesSetup."Code Ressource Remise LAD");
    //         LSalesLine.VALIDATE(Quantity, -1);
    //         LSalesLine.VALIDATE("Unit Price", LSalesHeader."Mt Remise LAD");
    //         LSalesLine.INSERT(TRUE);
    //     END;


    //     // AD Le 20-07-2015 => Insertion du port
    //     IF LSalesHeader."Mt Port LAD" <> 0 THEN BEGIN
    //         SalesSetup.GET();
    //         LNoLigneCde += 10000;
    //         LSalesLine.INIT();
    //         LSalesLine.SetHideValidationDialog(TRUE);
    //         LSalesLine."Document Type" := LSalesHeader."Document Type";
    //         LSalesLine."Document No." := LSalesHeader."No.";
    //         LSalesLine."Line No." := LNoLigneCde;
    //         LSalesLine.Type := LSalesLine.Type::Resource;

    //         LSalesLine.VALIDATE("No.", SalesSetup."Code Ressource Port LAD");
    //         LSalesLine.VALIDATE(Quantity, 1);
    //         LSalesLine.VALIDATE("Unit Price", LSalesHeader."Mt Port LAD");
    //         LSalesLine.INSERT(TRUE);
    //     END;

    //     //FA20210531
    //     //Si des données comptables sont présentes alors les rajouter en fin de commande
    //     lBuffer.SETRANGE("G/L Account No.");
    //     IF lBuffer.FINDSET() THEN BEGIN
    //         REPEAT
    //             LNoLigneCde += 10000;
    //             LSalesLine.INIT();
    //             LSalesLine.SetHideValidationDialog(TRUE);
    //             LSalesLine."Document Type" := LSalesHeader."Document Type";
    //             LSalesLine."Document No." := LSalesHeader."No.";
    //             LSalesLine."Line No." := LNoLigneCde;
    //             LSalesLine.Type := LSalesLine.Type::"G/L Account";

    //             LSalesLine.VALIDATE("No.", lBuffer."G/L Account No.");
    //             LSalesLine.VALIDATE(Quantity, 1);
    //             IF lBuffer."Amount Incl. VAT" - lBuffer.Amount >= 0 THEN BEGIN
    //                 LSalesLine.VALIDATE("Unit Price", lBuffer."Amount Incl. VAT" - lBuffer.Amount);
    //                 LSalesLine.VALIDATE(TVAIntra, lBuffer."VAT %");
    //                 LSalesLine.VALIDATE(CodePaysCustomer, LSalesHeader."Pays Livraison Web");
    //             END;
    //             LSalesLine.VALIDATE(Amount, lBuffer.Amount);
    //             LSalesLine.VALIDATE("Amount Including VAT", lBuffer."Amount Incl. VAT");
    //             LSalesLine.INSERT(TRUE);
    //         UNTIL lBuffer.NEXT() = 0;
    //     END;

    //     // AD Le 11-07-2016 => Changement du règle suite à la régie, l'affectation se fait au moment de la vérification
    //     // LGestionExp.AffecterTransporteur(LSalesHeader);
    //     // FIN AD Le 11-07-2016

    //     // AD Le 03-05-2017 => Ticket 17268 -> Je remet le code ici car ne semble pas fonctionner dans certain cas pour DPD
    //     LSalesHeader."Facture Dans le Colis" := LSalesHeader."Ship-to Name" = LSalesHeader."Sell-to Customer Name";

    //     LSalesHeader.MODIFY();

    //     // Recupérer les commentaires
    //     CLEAR(LSalesComentLine2);
    //     LSalesComentLine2.SETRANGE("Document Type", LSalesComentLine2."Document Type"::Invoice);
    //     LSalesComentLine2.SETRANGE("No.", LSalesHeader."No.");

    //     IF LSalesComentLine2.FINDLAST() then
    //         LNoLigneCde := LSalesComentLine2."Line No."
    //     ELSE
    //         LNoLigneCde := 0;

    //     CLEAR(LSalesComentLine);
    //     LSalesComentLine.SETRANGE("Document Type", LSalesComentLine."Document Type"::"Web Order");
    //     LSalesComentLine.SETRANGE("No.", _pCdeWeb."Id Commande");
    //     IF LSalesComentLine.FINDFIRST() THEN BEGIN
    //         //IF LNoLigneCde <> 0 THEN BEGIN
    //         // FBO le 28-07-2017 => Ne plus créer le commentaire '--- WEB ---'
    //         //   LSalesComentLine2 := LSalesComentLine;
    //         //   LSalesComentLine2."Document Type" := LSalesComentLine2."Document Type"::Invoice;
    //         //   LSalesComentLine2."No." := LSalesHeader."No.";
    //         //   LNoLigneCde += 10000;
    //         //   LSalesComentLine2.Comment := '--- WEB ---';
    //         //   LSalesComentLine2."Show in Input" := TRUE;
    //         //   LSalesComentLine2."Line No." := LNoLigneCde;
    //         //   LSalesComentLine2.INSERT;
    //         // FIN FBO le 28-07-2017
    //         CLEAR(LSalesComentLine2);
    //         //END;
    //         REPEAT
    //             LSalesComentLine2 := LSalesComentLine;
    //             LSalesComentLine2."Document Type" := LSalesComentLine2."Document Type"::Invoice;
    //             LSalesComentLine2."No." := LSalesHeader."No.";
    //             LNoLigneCde += 10000;
    //             LSalesComentLine2."Line No." := LNoLigneCde;
    //             LSalesComentLine2.INSERT;
    //         UNTIL LSalesComentLine.NEXT() = 0;
    //     END;
    //     LSalesComentLine.DELETEALL();

    // end;

    procedure ChangerStatutCdePresta(_pNoCde: Code[20]; _pStatut: Code[10])
    var
        LSalesHeader: Record "Sales Header";
        LCust: Record Customer;
    //TODO  LXmlIn: Automation;
    begin

        //TODO
        // CREATE(LXmlIn, FALSE, TRUE);
        // CLEAR(LSalesHeader);
        // LSalesHeader.GET(LSalesHeader."Document Type"::Order, _pNoCde);
        // // Si pas de no Cde PRESTASHOP on sort
        // IF LSalesHeader."Your Reference" = '' THEN
        //     EXIT;

        // // Si pas de boutique PRESTASHOP on sort
        // IF CompanyInfo."Url Boutique Prestashop" = '' THEN
        //     EXIT;

        // // On change le statut// Si pas de no Cde PRESTASHOP on sort
        // EnvoyerRequetePOST('eskUpdateHistory.php?ref_order=' +
        //   LSalesHeader."Your Reference" + '&id_statut=' + _pStatut,
        // CompanyInfo."Url Boutique Prestashop", LXmlIn);
    end;

    //TODO
    // local procedure EnvoyerRequeteGET(_pRequete: Text[1024]; _pUrlBoutique: Text[50]; var _pXmlOut: Automation)
    // var
    //     FindNode: Integer;
    //     LChemin: Text[250];
    //     locautXmlHttp: Automation;
    // begin
    //     NoRequete += 1;

    //     CLEAR(XmlIn);
    //     CREATE(XmlIn, FALSE, TRUE);

    //     // Communication
    //     CREATE(locautXmlHttp, FALSE, TRUE);
    //     locautXmlHttp.open('GET', _pUrlBoutique + _pRequete, 0, Identifiant, '');

    //     locautXmlHttp.setRequestHeader('Content-type', 'text/xml; charset=utf-8');
    //     locautXmlHttp.setRequestHeader('KeepAlive', 'false');
    //     locautXmlHttp.setRequestHeader('Timeout', '55000');

    //     // Send request
    //     locautXmlHttp.send(XmlIn);

    //     // Get response
    //     _pXmlOut := locautXmlHttp.responseXML;
    //     _pXmlOut.async := TRUE;

    //     // Show result
    //     //MESSAGE(XmlOut.xml);
    //     //IF Debug THEN
    //     //  BEGIN
    //     LChemin := 'C:\Temp\PRESTASHOP\XML\' + USERID +
    //     CONVERTSTR(CONVERTSTR(FORMAT(CURRENTDATETIME), '/', '_'), ':', '_') + '_' + FORMAT(NoRequete) + '.txt';
    //     //_pXmlOut.save(LChemin);
    //     // END;

    //     CLEAR(locautXmlHttp);
    // end;

    //TODO
    // local procedure EnvoyerRequetePUT(_pRequete: Text[1024]; _pUrlBoutique: Text[50]; var _pXmlIn: Automation)
    // var
    //     LChemin: Text[250];
    //     locautXmlHttp: Automation;
    //     LXmlOut: Automation;
    // begin
    //     NoRequete += 1;

    //     IF BaseTests THEN EXIT;

    //     IF WORKDATE() = 070116D THEN
    //         EXIT;

    //     // Communication
    //     CREATE(locautXmlHttp, FALSE, TRUE);
    //     locautXmlHttp.open('PUT', _pUrlBoutique + _pRequete, 0, Identifiant, '');

    //     locautXmlHttp.setRequestHeader('Content-type', 'text/xml; charset=utf-8');
    //     locautXmlHttp.setRequestHeader('KeepAlive', 'false');
    //     locautXmlHttp.setRequestHeader('Timeout', '550000');

    //     // Send request
    //     locautXmlHttp.send(_pXmlIn);

    //     // Get response
    //     LXmlOut := locautXmlHttp.responseXML;
    //     LXmlOut.async := TRUE;

    //     // Show result
    //     //MESSAGE(XmlOut.xml);
    //     IF Debug OR (WORKDATE() = 261219D) THEN BEGIN
    //         LChemin := 'C:\Temp\PRESTASHOP\XML\' + USERID +
    //         CONVERTSTR(CONVERTSTR(FORMAT(CURRENTDATETIME), '/', '_'), ':', '_') + '_' + FORMAT(NoRequete) + '.txt';
    //         LXmlOut.save(LChemin);
    //     END;

    //     CLEAR(locautXmlHttp);
    // end;
    //TODO
    // local procedure EnvoyerRequetePOST(_pRequete: Text[1024]; _pUrlBoutique: Text[50]; var _pXmlIn: Automation)
    // var
    //     locautXmlHttp: Automation;
    // begin
    //     NoRequete += 1;

    //     IF BaseTests THEN EXIT;

    //     // Communication
    //     CREATE(locautXmlHttp, FALSE, TRUE);
    //     locautXmlHttp.open('POST', _pUrlBoutique + _pRequete, 0, Identifiant, '');

    //     locautXmlHttp.setRequestHeader('Content-type', 'text/xml; charset=utf-8');
    //     locautXmlHttp.setRequestHeader('KeepAlive', 'false');
    //     locautXmlHttp.setRequestHeader('Timeout', '5000');

    //     // Send request
    //     //locautXmlHttp.send(_pXmlIn);
    //     locautXmlHttp.send();

    //     CLEAR(locautXmlHttp);
    // end;
    //TODO
    // local procedure LoadNodeList(XMLDocument: Automation; var XMLNodeList: Automation; ElementName: Text[1024])
    // begin
    //     // Load Node List from XML Document.
    //     // General Function.

    //     XMLNodeList := XMLDocument.getElementsByTagName(ElementName);
    // end;
    //TODO
    // local procedure LoadNode(XMLNodeList: Automation; var XMLNode: Automation; RecordIndex: Integer)
    // begin
    //     // Load Node from Node List.
    //     // General Function.

    //     XMLNode := XMLNodeList.item(RecordIndex);
    // end;
    //TODO
    // local procedure ChargeAdresseColissimo(var _pSalesHeader: Record "Sales Header"; var _pXMLNodeList: Automation)
    // var
    //     LXMLNode: Automation;
    //     LpreqtationTransporteur: Record "Shipping Agent Services";
    //     LidTabAdresse: Integer;
    //     LTabAdresse: array[3] of Text[50];
    // begin

    //     LoadNode(_pXMLNodeList, LXMLNode, 0);

    //     IF LXMLNode.selectNodes('prid').item(0).text <> '' THEN BEGIN
    //         // Si c'est un point relais
    //         _pSalesHeader."Code point relai" := LXMLNode.selectNodes('prid').item(0).text;
    //         // AD 20072015 A VOIR LpreqtationTransporteur.SETRANGE("Point relai colissimo",TRUE);

    //         IF LpreqtationTransporteur.FINDFIRST() THEN BEGIN
    //             _pSalesHeader.VALIDATE("Shipping Agent Code", LpreqtationTransporteur."Shipping Agent Code");
    //             _pSalesHeader.VALIDATE("Shipping Agent Service Code", LpreqtationTransporteur.Code);
    //         END;
    //     END;

    //     _pSalesHeader."Ship-to Contact" := LXMLNode.selectNodes('cefirstname').item(0).text + ' ' +
    //                                        LXMLNode.selectNodes('cename').item(0).text;

    //     _pSalesHeader."Ship-to E-mail" := LXMLNode.selectNodes('ceemail').item(0).text;
    //     _pSalesHeader."Ship-To Phone No. VN" := LXMLNode.selectNodes('cephonenumber').item(0).text;
    //     _pSalesHeader."Ship-to Post Code" := LXMLNode.selectNodes('przipcode').item(0).text;
    //     _pSalesHeader."Ship-to City" := LXMLNode.selectNodes('prtown').item(0).text;

    //     IF LXMLNode.selectNodes('cecompanyname').item(0).text <> '' THEN
    //         _pSalesHeader.VALIDATE("Ship-to Name", LXMLNode.selectNodes('cecompanyname').item(0).text)
    //     ELSE
    //         _pSalesHeader.VALIDATE("Ship-to Name", _pSalesHeader."Ship-to Contact");


    //     LidTabAdresse := 0;
    //     IF LXMLNode.selectNodes('pradress1').item(0).text <> '' THEN BEGIN
    //         LidTabAdresse += 1;
    //         LTabAdresse[LidTabAdresse] := LXMLNode.selectNodes('pradress1').item(0).text;
    //     END;
    //     IF LXMLNode.selectNodes('pradress2').item(0).text <> '' THEN BEGIN
    //         LidTabAdresse += 1;
    //         LTabAdresse[LidTabAdresse] := LXMLNode.selectNodes('pradress2').item(0).text;
    //     END;
    //     IF LXMLNode.selectNodes('pradress3').item(0).text <> '' THEN BEGIN
    //         LidTabAdresse += 1;
    //         LTabAdresse[LidTabAdresse] := LXMLNode.selectNodes('pradress3').item(0).text;
    //     END;
    //     IF LXMLNode.selectNodes('pradress4').item(0).text <> '' THEN BEGIN
    //         LidTabAdresse += 1;
    //         LTabAdresse[LidTabAdresse] := LXMLNode.selectNodes('pradress4').item(0).text;
    //     END;


    //     _pSalesHeader.VALIDATE("Ship-to Address", LTabAdresse[1]);
    //     _pSalesHeader.VALIDATE("Ship-to Address 2", LTabAdresse[2]);
    //     //fin point relai
    // end;
    //TODO
    // local procedure ChargerAdresseFacturation(var _pSalesHeader: Record "Sales Header"; var _pXMLNodeList: Automation)
    // var
    //     LXMLNode: Automation;
    //     LpreqtationTransporteur: Record "Shipping Agent Services";
    //     LidTabAdresse: Integer;
    //     LTabAdresse: array[3] of Text[50];
    //     LCust: Record Customer;
    // begin

    //     LoadNode(_pXMLNodeList, LXMLNode, 0);

    //     LCust.GET(_pSalesHeader."Sell-to Customer No.");

    //     // Mise à jour des informations de l'adresse
    //     IF LXMLNode.selectNodes('company').item(0).text <> '' THEN
    //         _pSalesHeader.VALIDATE("Bill-to Name", UPPERCASE(LXMLNode.selectNodes('company').item(0).text))
    //     ELSE
    //         _pSalesHeader.VALIDATE("Bill-to Name", LCust.Particule + ' ' + UPPERCASE(LXMLNode.selectNodes('lastname').item(0).text) + ' ' +
    //                                               UPPERCASE(LXMLNode.selectNodes('firstname').item(0).text));

    //     _pSalesHeader.VALIDATE("Bill-to Address", UPPERCASE(LXMLNode.selectNodes('address1').item(0).text));
    //     _pSalesHeader.VALIDATE("Bill-to Address 2", UPPERCASE(LXMLNode.selectNodes('address2').item(0).text));
    //     _pSalesHeader."Bill-to City" := UPPERCASE(LXMLNode.selectNodes('city').item(0).text);

    //     _pSalesHeader."Bill-to Post Code" := LXMLNode.selectNodes('postcode').item(0).text;
    // end;

    procedure "---"()
    begin
    end;

    procedure BaseTests(): Boolean
    var
        ActiveSession: Record "Active Session";
        LPos: Integer;
    begin
        //a retirer en prod
        //EXIT(TRUE);

        ActiveSession.SETRANGE("Session ID", SESSIONID);
        ActiveSession.FINDFIRST();

        LPos := STRPOS(UPPERCASE(ActiveSession."Server Computer Name"), 'ESKAPE');
        LPos += STRPOS(UPPERCASE(ActiveSession."Database Name"), 'TEST');
        //ERROR('ad %1 %2 %3', LPos, UPPERCASE(ActiveSession."Server Computer Name"), UPPERCASE(ActiveSession."Database Name"));
        EXIT(LPos <> 0);
    end;

    procedure TestPUT()
    //TODO
    // var
    //     LXmlOutCde: Automation;
    //     XMLNodeList: Automation;
    //     XMLNode: Automation;
    begin
        //TODO
        // CompanyInfo.GET();
        // Identifiant := CompanyInfo."Identifiant Http PrestaShop";
        // Debug := TRUE;

        // CLEAR(XmlIn);
        // CREATE(XmlIn, FALSE, TRUE);
        // CLEAR(XmlOut);
        // CREATE(XmlOut, FALSE, TRUE);


        // // On va lire la commande et mettre à jour la commande PRESTASHOP
        // CLEAR(LXmlOutCde);
        // CREATE(LXmlOutCde, FALSE, TRUE);
        // EnvoyerRequeteGET('api/orders/' + '233915', CompanyInfo."Url Boutique Prestashop", LXmlOutCde);
        // LoadNodeList(LXmlOutCde, XMLNodeList, 'order');
        // LoadNode(XMLNodeList, XMLNode, 0);
        // XmlIn := LXmlOutCde;
        // XMLNode.selectNodes('ref_cde_navision').item(0).text := 'xxx';

        // EnvoyerRequetePUT('api/orders/' + XMLNode.selectNodes('id').item(0).text, CompanyInfo."Url Boutique Prestashop", XmlIn);
        // SLEEP(2000);
    end;

    procedure LanceTest()
    var
    //TODO
    // LCompanyInfo: Record "Company Information";
    // LCust: Record Customer;
    // requette: Text[100];
    // XMLNodeList: Automation;
    // XMLNode: Automation;
    // LXmlOutPointRelai: Automation;
    begin
        NoRequete := 0;
        CompanyInfo.GET();

        Debug := TRUE;

        Identifiant := CompanyInfo."Identifiant Http PrestaShop";
        // On execute pour tout les clients PrestaShop

        //TODO
        // requette := 'api/socolissimo_delivery_infos/422';
        // EnvoyerRequeteGET(requette, 'http://www.beautecoiffureonline.fr/', LXmlOutPointRelai);
        // LoadNodeList(LXmlOutPointRelai, XMLNodeList, 'socolissimo_delivery_info');
        // MESSAGE('%1--', XMLNodeList.length);
        // IF XMLNode.selectNodes('id').item(0).text <> '' THEN
        //     MESSAGE('Vrai')
        // ELSE
        //     MESSAGE('Faux');
    end;

    local procedure FctDebug(_pDescription: Text[250])
    begin
        IF NOT Debug2 THEN EXIT;

        idDebug += 1;

        //RecDebug."ID 2" := idDebug;
        //RecDebug.Description := _pDescription;
        //RecDebug.INSERT;
    end;

    local procedure ConvertDecimal(_pTxt: Text[30]): Decimal
    var
        LDecimal: Decimal;
    begin

        IF EVALUATE(LDecimal, _pTxt) THEN
            EXIT(LDecimal);


        _pTxt := CONVERTSTR(_pTxt, ',', '.');
        IF EVALUATE(LDecimal, _pTxt) THEN
            EXIT(LDecimal);

        _pTxt := CONVERTSTR(_pTxt, '.', ',');
        IF EVALUATE(LDecimal, _pTxt) THEN
            EXIT(LDecimal);
    end;

    //TODO
    // local procedure CreerAdresseLivrason(_pXmlOutAdresse: Automation; _pNoClient: Code[10]; var _pCdeWeb: Record 50046): Code[10]
    // var
    //     LShipAddr: Record "Ship-to Address";
    //     LXMLNodeList: Automation;
    //     LXMLNode: Automation;
    //     LCust: Record Customer;
    //     Ltpm: Text;
    //     NomLivraison: Text[80];
    //     PrenomLivraison: Text[80];
    //     Adr1Livraison: Text[100];
    //     Adr2Livraison: Text[100];
    //     CPLivraison: Text[6];
    //     VilleLivraison: Text[50];
    //     PaysLivraison: Text[3];
    //     lPhone: Text[15];
    //     lPhoneMobile: Text[15];
    //     lPhoneIsMobileType: Boolean;
    //     lPhoneMobileIsMobileType: Boolean;
    // begin


    //     LoadNodeList(_pXmlOutAdresse, LXMLNodeList, 'address');
    //     LoadNode(LXMLNodeList, LXMLNode, 0);

    //     // GB Le 12-10-2016 : FE20161005 Gestion DPD
    //     // On a déjà récupéré l'adresse de livraison avant, pas besoin de la récupérer de nouveau
    //     /*  AD + GB => Le 04-11-2016 Car recupéré + haut
    //     IF _pCdeWeb."Nom Livraison Web" = '' THEN
    //     //FIN GB Le 12-10-2016
    //      BEGIN
    //       _pCdeWeb.VALIDATE("Nom Livraison Web",  LXMLNode.selectNodes('firstname').item(0).text + ' ' +  LXMLNode.selectNodes('lastname').item(0).text);
    //       _pCdeWeb.VALIDATE("Adresse Livraison Web", LXMLNode.selectNodes('address2').item(0).text);
    //       _pCdeWeb.VALIDATE("Adresse 2 Livraison Web", LXMLNode.selectNodes('address1').item(0).text);
    //       _pCdeWeb.VALIDATE("Code Postal Livraison Web", LXMLNode.selectNodes('postcode').item(0).text);
    //       _pCdeWeb.VALIDATE("Ville Livraison Web", LXMLNode.selectNodes('city').item(0).text);
    //       _pCdeWeb.VALIDATE("Pays Livraison Web", TrouverPaysPrestashop(LXMLNode.selectNodes('id_country').item(0).text));
    //      END;
    //     */

    //     IF (_pCdeWeb.Address = _pCdeWeb."Adresse Livraison Web") AND
    //        (_pCdeWeb."Address 2" = _pCdeWeb."Adresse 2 Livraison Web") AND
    //        (_pCdeWeb."Post Code" = _pCdeWeb."Code Postal Livraison Web") AND
    //        (_pCdeWeb.City = _pCdeWeb."Ville Livraison Web") THEN
    //         EXIT('');

    //     LCust.GET(_pNoClient);

    //     CLEAR(LShipAddr);
    //     LShipAddr.VALIDATE("Customer No.", _pNoClient);
    //     LShipAddr.VALIDATE(Code, LXMLNode.selectNodes('id').item(0).text);

    //     IF LXMLNode.selectNodes('company').item(0).text <> '' THEN
    //         LShipAddr.VALIDATE(Name, UPPERCASE(LXMLNode.selectNodes('company').item(0).text))
    //     ELSE BEGIN
    //         LShipAddr.VALIDATE(Particule, LCust.Particule);
    //         LShipAddr.VALIDATE("Nom Personne", UPPERCASE(LXMLNode.selectNodes('lastname').item(0).text));
    //         LShipAddr.VALIDATE("Prénom Personne", UPPERCASE(LXMLNode.selectNodes('firstname').item(0).text));
    //     END;
    //     /* AD + GB LE 04-11-2016
    //     LShipAddr.VALIDATE(Address, UPPERCASE(FctEDI.PurgeAddresse(LXMLNode.selectNodes('address2').item(0).text)));
    //     LShipAddr.VALIDATE("Address 2", UPPERCASE(FctEDI.PurgeAddresse(LXMLNode.selectNodes('address1').item(0).text)));
    //     LShipAddr."Post Code" := LXMLNode.selectNodes('postcode').item(0).text;
    //     LShipAddr.City :=  UPPERCASE(FctEDI.PurgeAddresse(LXMLNode.selectNodes('city').item(0).text));
    //     */

    //     // AD Le 04-05-2017 => Ticket 17268
    //     IF (LShipAddr.Particule = '') AND (_pCdeWeb.Particule <> '') THEN
    //         LShipAddr.VALIDATE(Particule, _pCdeWeb.RécupérerGenre(_pCdeWeb.Particule));
    //     // FIN AD Le 04-05-2017

    //     LShipAddr.VALIDATE("Nom Personne", _pCdeWeb."Nom Personne Livraison Web");
    //     LShipAddr.VALIDATE("Prénom Personne", _pCdeWeb."Prénom Personne Livraison Web");

    //     LShipAddr.VALIDATE(Name, _pCdeWeb."Nom Livraison Web");
    //     LShipAddr.VALIDATE(Address, _pCdeWeb."Adresse Livraison Web");
    //     LShipAddr.VALIDATE("Address 2", _pCdeWeb."Adresse 2 Livraison Web");

    //     //GB LE 15/12/2016 : Traitement pb récupération données ville et code postal
    //     LShipAddr.County := _pCdeWeb."Adresse 3 livraison Web";
    //     LShipAddr."Post Code" := _pCdeWeb."Code Postal Livraison Web";
    //     LShipAddr.City := _pCdeWeb."Ville Livraison Web";
    //     LShipAddr."Country/Region Code" := _pCdeWeb."Pays Livraison Web";

    //     //Affectation donnée communication pour l'adresse de chute
    //     LShipAddr."E-Mail" := _pCdeWeb."E-Mail";
    //     //LShipAddr."GSM No." := _pCdeWeb."GSM dest";
    //     //FIN GB Le 15/12/2106

    //     //GB Le 30/03/2017
    //     lPhone := LXMLNode.selectNodes('phone').item(0).text;
    //     lPhoneMobile := LXMLNode.selectNodes('phone_mobile').item(0).text;

    //     lPhoneIsMobileType := FALSE;
    //     lPhoneMobileIsMobileType := FALSE;


    //     // AD Le 06-04-2020 => Ticket 51162 -> La règle est surrement à compléter car, là je ne gère que la france. jene sais pas comment gérer les autres pays.
    //     IF STRPOS(lPhoneMobile, '+33') = 1 THEN lPhoneMobile := '0' + COPYSTR(lPhoneMobile, 4);


    //     IF COPYSTR(lPhone, 1, 2) IN ['06', '07'] THEN lPhoneIsMobileType := TRUE;
    //     IF COPYSTR(lPhoneMobile, 1, 2) IN ['06', '07'] THEN lPhoneMobileIsMobileType := TRUE;

    //     IF (lPhoneIsMobileType AND lPhoneMobileIsMobileType) THEN BEGIN
    //         IF (lPhone = lPhoneMobile) THEN BEGIN
    //             LShipAddr.VALIDATE("GSM No.", lPhoneMobile);
    //             LShipAddr.VALIDATE("Phone No.", '');
    //             LShipAddr.VALIDATE("Telex No.", lPhoneMobile);
    //         END
    //         ELSE BEGIN
    //             LShipAddr.VALIDATE("GSM No.", lPhoneMobile);
    //             LShipAddr.VALIDATE("Phone No.", lPhone);
    //             LShipAddr.VALIDATE("Telex No.", lPhoneMobile);
    //         END
    //     END
    //     ELSE BEGIN
    //         IF lPhoneIsMobileType THEN BEGIN
    //             LShipAddr.VALIDATE("GSM No.", lPhone);
    //             LShipAddr.VALIDATE("Phone No.", '');          // FBO le 31-07-2018
    //             LShipAddr.VALIDATE("Telex No.", lPhone);
    //         END
    //         ELSE
    //             LShipAddr.VALIDATE("Phone No.", lPhone);

    //         IF lPhoneMobileIsMobileType THEN BEGIN
    //             LShipAddr.VALIDATE("GSM No.", lPhoneMobile);
    //             LShipAddr.VALIDATE("Telex No.", lPhoneMobile);
    //         END
    //         // Modif FBO le 21-09-2017 -> ticket 26032
    //         //  ELSE LShipAddr.VALIDATE("Phone No.", lPhoneMobile);
    //         ELSE IF lPhoneMobile <> '' THEN BEGIN                                           // FBO le 31-07-2018
    //             LShipAddr.VALIDATE("Phone No.", lPhoneMobile);
    //             LShipAddr.VALIDATE("GSM No.", '');            // FBO le 31-07-2018
    //         END
    //         ELSE
    //             LShipAddr.VALIDATE("GSM No.", '');              // FBO le 31-07-2018
    //     END;

    //     IF (LShipAddr."GSM No." = '') AND (_pCdeWeb."GSM dest" <> '') THEN
    //         LShipAddr.VALIDATE("GSM No.", _pCdeWeb."GSM dest");

    //     // Affectation du N° de téléphone portable avec celui de la commande Web (PMA le 18-07-2018)
    //     // IF (LShipAddr."GSM No." = '') THEN               // FBO le 31-07-2018
    //     //  LShipAddr."GSM No." := _pCdeWeb."GSM No.";      // FBO le 31-07-2018

    //     IF (LShipAddr."Phone No." = '') AND (LShipAddr."GSM No." <> '') THEN
    //         LShipAddr.VALIDATE("Phone No.", LShipAddr."GSM No.");
    //     //FIN GB Le 30/03/17


    //     //LShipAddr.VALIDATE("E-Mail", LXMLNode.selectNodes('other').item(0).text);
    //     // AD Le 08-06-2018
    //     LShipAddr."Mode Création" := 'CU : 50073 Fct : CreerAdresseLivrason';
    //     IF LShipAddr.INSERT(TRUE) THEN;
    //     LShipAddr.GestionNomComplet;
    //     LShipAddr.GestionSearchName;
    //     LShipAddr.MODIFY(TRUE);
    //     EXIT(LShipAddr.Code);

    // end;

    procedure TrouverPaysPrestashop(_pIdPays: Code[10]): Code[10]
    //TODO
    // var
    //     LXMLNodeList: Automation;
    //     LXMLNode: Automation;
    //     LXmlOutPays: Automation;
    begin
        //TODO
        // IF (_pIdPays = '8') OR (_pIdPays = '') THEN EXIT('FR');

        // EnvoyerRequeteGET('api/countries/' + _pIdPays,
        //         CompanyInfo."Url Boutique Prestashop", LXmlOutPays);

        // LoadNodeList(LXmlOutPays, LXMLNodeList, 'country');
        // LoadNode(LXMLNodeList, LXMLNode, 0);

        // EXIT(LXMLNode.selectNodes('iso_code').item(0).text);
    end;

    procedure FNulGetPointRelais(pTxtCompany: Text; var pCodPointRelais: Code[6])
    var
        lIntPosParentheseOuverte: Integer;
        lCodPointRelais: Code[6];
    begin
        // Détection de la parenthèse ouvrante
        lIntPosParentheseOuverte := STRPOS(pTxtCompany, '(');

        // On vérifie que le code entre parenthèse fait 6 caractère
        IF (lIntPosParentheseOuverte <> 0) AND (COPYSTR(pTxtCompany, lIntPosParentheseOuverte + 7, 1) = ')') THEN BEGIN
            // On récupère le code à 6 chiffres
            lCodPointRelais := COPYSTR(pTxtCompany, lIntPosParentheseOuverte + 1, 6);
            // On vérifie qu'il commence par un P
            IF COPYSTR(lCodPointRelais, 1, 1) = 'P' THEN
                pCodPointRelais := lCodPointRelais;
        END;
    end;

    procedure DetectionMontantTVALigne(var lParametreTVAIntracom: Record ParametreTVAIntracom; MontantHT: Decimal; MontantTTC: Decimal)
    begin

        lBuffer.SETRANGE("G/L Account No.", lParametreTVAIntracom.CompteComptable);
        IF lBuffer.FINDFIRST() THEN BEGIN
            lBuffer."VAT %" := lParametreTVAIntracom.TauxTVA;
            lBuffer.Amount := lBuffer.Amount + MontantHT;
            lBuffer."Amount Incl. VAT" := lBuffer."Amount Incl. VAT" + MontantTTC;
            lBuffer.MODIFY(TRUE);
        END
        ELSE BEGIN
            lBuffer."VAT %" := lParametreTVAIntracom.TauxTVA;
            lBuffer."G/L Account No." := lParametreTVAIntracom.CompteComptable;
            lBuffer.Amount := MontantHT;
            lBuffer."Amount Incl. VAT" := lBuffer."Amount Incl. VAT" + MontantTTC;
            lBuffer.INSERT(TRUE);
        END;
    end;

    procedure FormatPhoneNumber(PhoneNumber: Text[30]) PhoneFormat: Text[30]
    begin
        IF PhoneNumber <> '' THEN BEGIN
            PhoneNumber := ReplaceString(ReplaceString(ReplaceString(ReplaceString(PhoneNumber, ' ', ''), '+33', '0'), '+0033', '0'), '+', '');

            //Si le téléphone commence par 0033 alors le remplacé par 0
            IF COPYSTR(PhoneNumber, 1, 4) = '0033' THEN BEGIN
                PhoneNumber := DELSTR(PhoneNumber, 1, 4);
                PhoneNumber := '0' + PhoneNumber;
            END;
        END;

        EXIT(PhoneNumber)
    end;

    procedure ReplaceString(String: Text[250]; FindWhat: Text[250]; ReplaceWith: Text[250]) NewString: Text[250]
    begin
        WHILE STRPOS(String, FindWhat) > 0 DO
            String := DELSTR(String, STRPOS(String, FindWhat)) + ReplaceWith + COPYSTR(String, STRPOS(String, FindWhat) + STRLEN(FindWhat));

        NewString := String;
    end;
}

