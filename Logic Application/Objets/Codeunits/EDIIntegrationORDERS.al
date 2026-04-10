codeunit 50017 "EDI Integration ORDERS"
{

    SingleInstance = true;

    trigger OnRun()
    var
        "RPT-Orders": Report "EDI Order";
        "CU-Import": Codeunit "Insertion Fichiers EDI";
    begin
        // Gestion des commandes
        // ---------------------
        IF NOT CONFIRM('Intégration des commande EDI ?') THEN
            EXIT;


        IF NOT "CU-Import".RUN THEN BEGIN
            MESSAGE(GETLASTERRORTEXT);
            ERROR('Erreur dans l''importation');
        END;

        "CU-Import".ArchiveFichier;
        COMMIT();

        InsertOrders;
        "RPT-Orders".USEREQUESTPAGE(FALSE);
        "RPT-Orders".RUNMODAL;
    end;

    var
        Text001: Label 'ERREUR : Code EDI Client %1 inexistant pour la commande %2 !';
        Text002: Label 'ERREUR : Aucune ligne EDI pour la commande %1 !';
        Text003: Label 'ERREUR : Impossible d''affecter l''article %1 pour la commande %2 ligne %3 !';
        Text004: Label 'ALERTE : Le prix EDI (%4) de l''article %1 pour la ligne %3 de la commande %2 est faux !';
        Text005: Label 'ALERTE : Le conditionnement EDI (%4) de l''article %1 pour la ligne %3 de la commande %2 est faux !';
        Text006: Label 'ERREUR : L''article %1 pour la commande %2 ligne %3 est bloqué ';
        Text007: Label 'ERREUR : n° doc externe %1 déjà existant pour la commande %2 !';
        Text008: Label 'ALERTE : L''article %1 est interdit à la vente pour la commande %2, Ligne %3.';

    procedure InsertOrders()
    var
        "-- ENTETE ---": Integer;
        OrdersHeader: Record "EDI Ordes Header__";
        "Sell-Customer": Record Customer;
        "Ship-Customer": Record Customer;
        SalesHeader: Record "Sales Header";
        CommentHeader: Record "Sales Comment Line";
        LigComment: Integer;
        LShipToAdrr: Record "Ship-to Address";
        "--- LIGNE ---": Integer;
        OrdersLine: Record "EDI Orders Line___";
        Item: Record Item;
        "Item Cross Reference": Record "Item Reference";
        ItemVariant: Record "Item Variant";
        SalesLine: Record "Sales Line";
        noLigne: Integer;
        OrdersAdress: Record "EDI Orders Adress___";
        err: Boolean;
        errL: Boolean;
        SalesHeader2: Record "Sales Header";
        ImpEDI: Record "Lot VPC";
        InfoSoc: Record "Company Information";
    begin
        // MCO Le 06-02-2019 => FE20180730
        InfoSoc.GET();
        // FIN MCO Le 06-02-2019

        // Recherche des commande à intégrer
        // ---------------------------------
        OrdersHeader.RESET();
        OrdersHeader.SETRANGE("Integration status", FALSE);
        OrdersHeader.SETRANGE("EDI Document Type", 'ORDERS');

        // Boucle sur les entetes
        // ----------------------
        IF OrdersHeader.FINDSET(TRUE) THEN
            REPEAT

                err := FALSE;

                // Recherche des clients
                // ---------------------
                "Sell-Customer".RESET();
                "Sell-Customer".SETRANGE("Customer EDI Code", OrdersHeader."Sell-To Customer EDI Code");
                IF NOT "Sell-Customer".FINDFIRST() THEN BEGIN
                    "Sell-Customer".RESET();
                    "Sell-Customer".SETRANGE("Customer EDI Code 2", OrdersHeader."Sell-To Customer EDI Code");
                    IF NOT "Sell-Customer".FINDFIRST() THEN BEGIN

                        LogErr('ORDERS', OrdersHeader."EDI Document No", STRSUBSTNO(Text001, OrdersHeader."Sell-To Customer EDI Code",
                                         OrdersHeader."EDI Document No"));
                        // MCO Le 06-02-2019 => FE20180730
                        IF InfoSoc."Default Cust EDI Code" = '' THEN
                            err := TRUE
                        ELSE BEGIN
                            "Sell-Customer".RESET();
                            "Sell-Customer".GET(InfoSoc."Default Cust EDI Code");
                        END;
                        // FIN MCO Le 06-02-2019
                    END;
                END;

                "Ship-Customer".RESET();
                "Ship-Customer".SETRANGE("Customer EDI Code", OrdersHeader."Ship-To Customer EDI Code");
                // MCO Le 06-02-2019 => FE20180730
                //IF NOT "Sell-Customer".FINDFIRST() THEN
                IF NOT "Ship-Customer".FINDFIRST() THEN
                  // MCO Le 06-02-2019 => FE20180730
                  BEGIN
                    "Ship-Customer".RESET();
                    "Ship-Customer".SETRANGE("Customer EDI Code 2", OrdersHeader."Ship-To Customer EDI Code");
                    // MCO Le 06-02-2019 => FE20180730
                    //IF NOT "Sell-Customer".FINDFIRST() THEN
                    IF NOT "Ship-Customer".FINDFIRST() THEN

                          // MCO Le 06-02-2019 => FE20180730
                          BEGIN
                        LogErr('ORDERS', OrdersHeader."EDI Document No", STRSUBSTNO(Text001, OrdersHeader."Ship-To Customer EDI Code",
                                         OrdersHeader."EDI Document No"));
                        // MCO Le 06-02-2019 => FE20180730
                        IF InfoSoc."Default Cust EDI Code" = '' THEN
                            err := TRUE
                        ELSE BEGIN
                            "Ship-Customer".RESET();
                            "Ship-Customer".GET(InfoSoc."Default Cust EDI Code");
                        END;
                        // FIN MCO Le 06-02-2019

                    END;
                END;

                // AD Le 27-10-2014
                CLEAR(LShipToAdrr);
                LShipToAdrr.SETRANGE("Customer EDI Code", OrdersHeader."Ship-To Customer EDI Code");
                IF LShipToAdrr.FINDFIRST() THEN;



                //CPH 18/07/11 : ajout contrôle sur n° doc externe
                IF OrdersHeader."EDI Document No" <> '' THEN BEGIN
                    CLEAR(SalesHeader2);
                    SalesHeader2.SETCURRENTKEY("Sell-to Customer No.", "External Document No.");
                    SalesHeader2.SETRANGE("Sell-to Customer No.", "Sell-Customer"."No.");
                    SalesHeader2.SETRANGE("External Document No.", OrdersHeader."EDI Document No");
                    IF SalesHeader2.FINDFIRST() THEN BEGIN
                        LogErr('ORDERS', OrdersHeader."EDI Document No", STRSUBSTNO(Text007, OrdersHeader."EDI Document No",
                                         SalesHeader2."No."));
                        err := TRUE;
                    END;
                END;
                //CPH 18/07/11 FIN

                // Fin de Recherche des clients
                // ----------------------------

                IF err THEN BEGIN
                    OrdersHeader."Integration status" := TRUE;
                    OrdersHeader."Integration Date" := TODAY;
                    OrdersHeader."Integration Time" := TIME;
                    OrdersHeader."Integration User" := USERID;
                    OrdersHeader."Integration Document No." := 'ERROR';
                    OrdersHeader."Edition status" := FALSE;
                    OrdersHeader.MODIFY();
                END
                ELSE BEGIN
                    // Intégration de l'entête
                    // -----------------------
                    SalesHeader.INIT();
                    SalesHeader.SetHideValidationDialog(TRUE);
                    SalesHeader."No." := '';
                    SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
                    SalesHeader.INSERT(TRUE);

                    noLigne := 0;

                    // AD Le 21-09-2009 => FARGROUP -> Type de document
                    //SalesHeader.VALIDATE("Document Code", 'CDI');
                    // FIN AD Le 21-09-2009

                    SalesHeader.VALIDATE("Sell-to Customer No.", "Sell-Customer"."No.");
                    SalesHeader."External Document No." := OrdersHeader."EDI Document No";
                    SalesHeader."Your Reference" := OrdersHeader."EDI Document No";
                    SalesHeader.VALIDATE("Document Date", OrdersHeader."EDI Document Date");

                    // AD Le 27-10-2014
                    IF LShipToAdrr.Code <> '' THEN
                        SalesHeader.VALIDATE("Ship-to Code", LShipToAdrr.Code);

                    SalesHeader.VALIDATE("Requested Delivery Date", OrdersHeader."Delivery Date");

                    SalesHeader."EDI Document" := TRUE;
                    SalesHeader."EDI Document No." := OrdersHeader."EDI Document No";
                    SalesHeader."EDI Integration Date" := TODAY;
                    SalesHeader."EDI Integration Time" := TIME;
                    SalesHeader."EDI Integration User" := USERID;

                    /*IF ImpEDI.GET(OrdersHeader."EDI Document No") THEN
                      BEGIN
                        SalesHeader.VALIDATE("Requested Delivery Date", ImpEDI."Date Expédition");
                        IF ImpEDI."Type Lot" <> '' THEN
                          SalesHeader.VALIDATE("Campaign No.", ImpEDI."Type Lot");
                      END;*/


                    SalesHeader.MODIFY();

                    // Modification de l'entete EDI
                    // ----------------------------
                    OrdersHeader."Integration status" := TRUE;
                    OrdersHeader."Integration Date" := TODAY;
                    OrdersHeader."Integration Time" := TIME;
                    OrdersHeader."Integration User" := USERID;
                    OrdersHeader."Integration Document No." := SalesHeader."No.";
                    OrdersHeader."Edition status" := FALSE;
                    OrdersHeader.MODIFY();


                    // AD Le 25-03-2013 => Gestion des adresses
                    OrdersAdress.RESET();
                    OrdersAdress.SETRANGE("EDI Document Type", OrdersHeader."EDI Document Type");
                    OrdersAdress.SETRANGE("EDI Document No", OrdersHeader."EDI Document No");
                    OrdersAdress.SETFILTER("EDI Adress Type", '%1|%2', 'LIV', 'DP');

                    IF OrdersAdress.FINDFIRST() THEN BEGIN
                        SalesHeader.VALIDATE("Ship-to Name", OrdersAdress.Name);
                        SalesHeader.VALIDATE("Ship-to Name 2", OrdersAdress."Name 2");
                        SalesHeader.VALIDATE("Ship-to Contact", OrdersAdress.Contact);
                        SalesHeader.VALIDATE("Ship-to Address", OrdersAdress.Address);
                        SalesHeader.VALIDATE("Ship-to Address 2", OrdersAdress."Address 2");
                        SalesHeader."Ship-to City" := OrdersAdress.City;
                        SalesHeader."Ship-to Post Code" := OrdersAdress."Post Code";
                        //SalesHeader.VALIDATE("Ship-To Phone No.", COPYSTR(OrdersAdress."Phone No.",1 ,30));
                        //SalesHeader.VALIDATE("Instructions of Delivery", OrdersAdress."E-Mail");
                        SalesHeader."Ship-to Country/Region Code" := OrdersAdress."Country Code";
                        SalesHeader.MODIFY();
                    END;

                    // FIN AD Le 25-03-2013

                    // Intégration des commentaires de l'entête
                    // ----------------------------------------
                    CLEAR(CommentHeader);
                    CommentHeader.VALIDATE("Document Type", SalesHeader."Document Type");
                    CommentHeader.VALIDATE("No.", SalesHeader."No.");
                    CommentHeader.VALIDATE(Date, TODAY);
                    LigComment := 10000;

                    IF OrdersHeader."Comment 1" <> '' THEN BEGIN
                        LigComment += 10000;
                        CommentHeader."Line No." := LigComment;
                        CommentHeader.Comment := OrdersHeader."Comment 1";
                        CommentHeader.INSERT;
                    END;
                    IF OrdersHeader."Comment 2" <> '' THEN BEGIN
                        LigComment += 10000;
                        CommentHeader."Line No." := LigComment;
                        CommentHeader.Comment := OrdersHeader."Comment 2";
                        CommentHeader.INSERT;
                    END;
                    IF OrdersHeader."Comment 3" <> '' THEN BEGIN
                        LigComment += 10000;
                        CommentHeader."Line No." := LigComment;
                        CommentHeader.Comment := OrdersHeader."Comment 3";
                        CommentHeader.INSERT;
                    END;
                    IF OrdersHeader."Comment 4" <> '' THEN BEGIN
                        LigComment += 10000;
                        CommentHeader."Line No." := LigComment;
                        CommentHeader.Comment := OrdersHeader."Comment 4";
                        CommentHeader.INSERT;
                    END;
                    IF OrdersHeader."Comment 5" <> '' THEN BEGIN
                        LigComment += 10000;
                        CommentHeader."Line No." := LigComment;
                        CommentHeader.Comment := OrdersHeader."Comment 5";
                        CommentHeader.INSERT;
                    END;



                    // Recheche des lignes pour la commande
                    // ------------------------------------
                    OrdersLine.RESET();
                    OrdersLine.SETRANGE("EDI Document Type", OrdersHeader."EDI Document Type");
                    OrdersLine.SETRANGE("EDI Document No", OrdersHeader."EDI Document No");
                    IF NOT OrdersLine.FINDSET(TRUE) THEN
                        LogErr('ORDERS', OrdersHeader."EDI Document No", STRSUBSTNO(Text002, OrdersHeader."EDI Document No"))
                    ELSE
                        REPEAT
                            CLEAR("Item Cross Reference");
                            CLEAR(Item);
                            CLEAR(ItemVariant);
                            errL := FALSE;
                            Item.RESET();
                            IF NOT Item.GET(OrdersLine."Item No") THEN BEGIN
                                "Item Cross Reference".RESET();
                                "Item Cross Reference".SETRANGE("Reference Type", "Item Cross Reference"."Reference Type"::"Bar Code");
                                "Item Cross Reference".SETRANGE("Reference No.", OrdersLine."Item ean");
                                IF "Item Cross Reference".FINDFIRST() THEN
                                    Item.GET("Item Cross Reference"."Item No.")
                                ELSE BEGIN
                                    Item.RESET();
                                    Item.SETRANGE(GTIN, OrdersLine."Item ean");
                                    IF NOT Item.FINDFIRST() THEN BEGIN
                                        CLEAR(ItemVariant);
                                        ItemVariant.SETRANGE(Gencod, OrdersLine."Item ean");
                                        IF ItemVariant.FINDFIRST() THEN BEGIN
                                            Item.GET(ItemVariant."Item No.")
                                        END
                                        ELSE BEGIN
                                            LogErr('ORDERS', OrdersHeader."EDI Document No",
                                                STRSUBSTNO(Text003, OrdersLine."Item ean" + '/' + OrdersLine."Item No", OrdersHeader."EDI Document No",
                                                OrdersLine."EDI Document Line No."));
                                            errL := TRUE;
                                        END;
                                    END;
                                END;
                            END;

                            // AD Le 12-11-2009 => gestion des articles bloqués
                            IF Item.Blocked THEN BEGIN
                                LogErr('ORDERS', OrdersHeader."EDI Document No",
                                      STRSUBSTNO(Text006, OrdersLine."Item ean" + '/' + OrdersLine."Item No", OrdersHeader."EDI Document No",
                                      OrdersLine."EDI Document Line No."));
                                errL := TRUE; // MCO Le 07-02-2019 => On skip les articles bloqués : FE20180730
                                              // FIN MCO Le 01-10-2014

                            END;
                            // FIN AD Le 12-11-2009

                            // FIN MCO Le 01-10-2014 => FARGROUP -> FE20141002 -> Gestion des articles bloqués
                            // Insertion de la ligne de commande
                            // ---------------------------------
                            IF errL THEN BEGIN
                                OrdersLine."Integration Document No." := 'ERROR';
                                OrdersLine."Integration Document Line No." := 0;
                                OrdersLine.MODIFY();
                            END
                            ELSE BEGIN
                                noLigne += 10000;

                                SalesLine.INIT();
                                SalesLine.SetHideValidationDialog(TRUE);
                                SalesLine."Document Type" := SalesHeader."Document Type";
                                SalesLine."Document No." := SalesHeader."No.";
                                SalesLine."Line No." := noLigne;
                                SalesLine.Type := SalesLine.Type::Item;
                                SalesLine.VALIDATE("No.", Item."No.");
                                // AD Le 27-10-2014
                                IF ItemVariant.Code <> '' THEN
                                    SalesLine.VALIDATE("Variant Code", ItemVariant.Code);
                                // FIN AD Le 27-10-2014
                                SalesLine."Currency Code" := SalesHeader."Currency Code";
                                SalesLine.VALIDATE(Quantity, OrdersLine.Quantity);
                                SalesLine.INSERT(TRUE);

                                SalesLine."EDI Document Line" := TRUE;
                                SalesLine."EDI Line No." := OrdersLine."EDI Document Line No.";
                                SalesLine."EDI Quantity" := OrdersLine.Quantity;
                                SalesLine."EDI Net Price" := OrdersLine."Net price";
                                SalesLine.MODIFY();
                                /*
                                   // AD Le 27-11-2006 => DEEE -> Insertion des charges associées
                                   IF TransferItemCharge.SalesCheckIfAnyLink(SalesLine) THEN
                                      BEGIN
                                        TransferItemCharge.InsertSalesLink(SalesLine);
                                        IF TransferItemCharge.MakeUpdate THEN
                                          BEGIN
                                             TransferItemCharge.UpdateQtySalesLink(SalesLine);
                                             noLigne := noLigne + 10000;
                                          END;
                                      END;
                                   // FIN AD Le 27-11-2006
                                */

                                // AD Le 16-04-2009 => Contrôle cohérence ligne
                                IF SalesLine."Net Unit Price" <> OrdersLine."Net price" THEN
                                    LogErr('ORDERS', OrdersHeader."EDI Document No",
                                        STRSUBSTNO(Text004, OrdersLine."Item ean" + '/' + OrdersLine."Item No", OrdersHeader."EDI Document No",
                                        OrdersLine."EDI Document Line No.", OrdersLine."Net price"));

                                // Modification de la ligne EDI
                                // ----------------------------
                                OrdersLine."Integration Document No." := SalesLine."Document No.";
                                OrdersLine."Integration Document Line No." := SalesLine."Line No.";
                                OrdersLine.MODIFY();

                            END;

                        UNTIL OrdersLine.NEXT() = 0;

                    // AD Le 18-03-2013 => Calcul auto du port
                    // SalesLine.InsertPortLine(0); // En fait pas utilisé pour le moment,
                    // FIN AD Le 18-03-2013
                END;
            // FIN du test err = FALSE


            UNTIL OrdersHeader.NEXT() = 0;

    end;

    procedure LogErr(DocumentType: Code[20]; DocumentNo: Code[25]; Err: Text[250])
    var
        Erreur: Record "EDI Error__";
    begin
        IF Erreur.FINDLAST() then
            Erreur."Sequence No." += 1
        ELSE
            Erreur."Sequence No." := 1;

        Erreur."Document Type" := DocumentType;
        Erreur."EDI Document No" := DocumentNo;
        Erreur.Description := Err;

        Erreur."Error Date" := TODAY;
        Erreur."Error Time" := TIME;
        Erreur."Edit Error" := FALSE;
        Erreur.INSERT;
    end;

    procedure VerifOrders(SalesHeader: Record "Sales Header")
    begin
        // AD Le 21-09-2009 => Cette fonction est lancé après l'intégration de la cde pour faire les tests classiques
    end;
}

