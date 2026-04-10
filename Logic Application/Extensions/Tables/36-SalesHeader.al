tableextension 50595 "Sales Header Logic" extends "Sales Header" //36
{
    fields
    {
        modify("Date départ")
        {
            trigger OnAfterValidate()
            var
                CalendarMgmt: Codeunit "Calendar Management";
                CalChange: Record "Customized Calendar Change";
            begin

                //AD Le 12-10-2015 => SIDAMO -> FE20150805 -> Date on la marchandise doit partir

                TestField(Status, Status::Open);

                if "Date départ" <> 0D then
                    Validate("Shipment Date", CalcShipmentDate());
            end;
        }
        modify("Vérification VPC OK")
        {
            trigger OnAfterValidate()
            var
                LGestionVPC: Codeunit "Générer Lot VPC";
            begin
                // AD Le 21-03-2016
                if "Vérification VPC OK" then begin
                    if STRPOS(UPPERCASE(UserId()), 'ADAG') <> 0 then Message('ad %1 %2', xRec."GSM No.", "GSM No.");
                    // ANI Le 18-10-2016 FE20161003 Mise à jour données client (Ticket 15587)
                    UpdCustDatas();

                    if STRPOS(UPPERCASE(UserId()), 'ADAG') <> 0 then Message('ad %1 %2', xRec."GSM No.", "GSM No.");

                    LGestionVPC.VerifierFactureVPC(Rec); // AD Le 13-06-2016

                    if STRPOS(UPPERCASE(UserId()), 'ADAG') <> 0 then Message('ad %1 %2', xRec."GSM No.", "GSM No.");

                    "Date Vérification VPC" := TODAY;
                    "Heure Vérification VPC" := Time;
                    "Utilisateur Vérification VPC" := UserId();
                end else begin
                    "Date Vérification VPC" := 0D;
                    "Heure Vérification VPC" := 0T;
                    "Utilisateur Vérification VPC" := '';
                end;
                // FIN AD Le 21-03-2016

                if "Vérification VPC OK" then
                    if STRPOS(UPPERCASE(UserId()), 'ADAG') <> 0 then Error('ad %1 %2', xRec."GSM No.", "GSM No.");
            end;
        }


        modify("Invoice Customer No.")
        {
            Caption = 'Bill-to Customer No.';
            Description = 'Adresse de facturation';
            TableRelation = Customer;

            trigger OnAfterValidate()
            begin
                ChargerAdresseCLientFacturer();
            end;
        }
    }

    procedure ValidateSellCustNo()
    var
        lCustomer: Record Customer;
    begin
        lCustomer := Rec.GetCust("Sell-to Customer No.");
        //FBR Le 11-09-2013 =>Modification du libéllé comptable
        if "Document Type" = "Document Type"::"Credit Memo" then
            "Posting Description" := 'A.' + ' ' + "Sell-to Customer Name"
        else
            "Posting Description" := 'F.' + ' ' + "Ship-to Name";
        //FIN FBR Le 11-09-2013

        // //FBR Le 11-09-201IF 3 => Gestion des commentaires

        // CommentManagement.DeleteComment(Rec);
        // CommentManagement.InsertComment(Rec);
        // IF (NOT HideValidationDialog) THEN
        //     CommentManagement.ShowComment(Rec);

        // //FIN FBR Le 11-09-2013

        //FBR Le 13-09-2013 => Gestion des reliquats
        // "Abandon reliquat" := lCustomer."remaining abandonment";
        //FIN FBR Le 13-09-2013

        //FBR Le 07-10-2013 => Gestion du port
        // "Transport Sector Code" := lCustomer."Transport Sector Code";
        //FIN FBR Le 07-10-2013

        //FBR Le 23-10-2013 => type de facturation
        // "Invoice Type" := lCustomer."Invoice Type";
        //FIN FBR Le 23-10-2013
    end;


    procedure ChargerAdresseCLientFacturer()
    var
        LCust: Record Customer;
    begin
        LCust.Get("Bill-to Customer No.");
        "Bill-to Customer Templ. Code" := '';
        "Bill-to Name" := LCust.Name;
        "Bill-to Name 2" := LCust."Name 2";
        "Bill-to Address" := LCust.Address;
        "Bill-to Address 2" := LCust."Address 2";
        "Bill-to City" := LCust.City;
        "Bill-to Post Code" := LCust."Post Code";
        "Bill-to County" := LCust.County;
        "Bill-to Country/Region Code" := LCust."Country/Region Code";
    end;


    procedure GetHtAmount(Type: Integer): Decimal
    var
        TotalSalesLine: Array[4] of Record "Sales Line";
        TotalSalesLineLCY: Array[4] of Record "Sales Line";
        Cust: Record Item;
        TempVATAmountLine1: Record "VAT Amount Line" temporary;
        TempVATAmountLine2: Record "VAT Amount Line" temporary;
        TempVATAmountLine3: Record "VAT Amount Line" temporary;
        TempVATAmountLine4: Record "VAT Amount Line" temporary;
        SalesSetup: Record "Sales & Receivables Setup";
        SalesPost: Codeunit "Sales-Post";
        TotalAmount1: Array[4] of Decimal;
        TotalAmount2: Array[4] of Decimal;
        VATAmount: Array[4] of Decimal;
        VATAmountText: Array[4] of Text[30];
        ProfitLCY: Array[4] of Decimal;
        ProfitPct: Array[4] of Decimal;
        i: Integer;
        AllowInvDisc: Boolean;
        AllowVATDifference: Boolean;
        TempSalesLine: Record "Sales Line" temporary;
        SalesLine: Record "Sales Line";
        TotalAdjCostLCY: Array[4] of Decimal;
        AdjProfitLCY: Array[4] of Decimal;
        AdjProfitPct: Array[4] of Decimal;
        "--- ESKAPE ---": Integer;
        Header: Record "Sales Header";
    begin
        // AD Le 04-03-2008 => Cette fonction le montant HT d'un document
        //                  => Avec un peu d'adaptation elle retourne le TTC, TVA ...

        Header.Reset();
        Header.SetRange("Document Type", "Document Type");
        Header.SetRange("No.", "No.");
        Header.Get("Document Type", "No.");

        Clear(SalesLine);
        Clear(TotalSalesLine);
        Clear(TotalSalesLineLCY);

        //FOR i := 1 TO 3 DO BEGIN
        i := Type;
        TempSalesLine.DeleteAll();
        Clear(TempSalesLine);
        Clear(SalesPost);
        SalesPost.GetSalesLines(Rec, TempSalesLine, i - 1);
        Clear(SalesPost);
        case i of
            1:
                SalesLine.CalcVATAmountLines(0, Rec, TempSalesLine, TempVATAmountLine1);
            2:
                SalesLine.CalcVATAmountLines(0, Rec, TempSalesLine, TempVATAmountLine2);
            3:
                SalesLine.CalcVATAmountLines(0, Rec, TempSalesLine, TempVATAmountLine3);
        end;

        SalesPost.SumSalesLinesTemp(
          Rec, TempSalesLine, i - 1, TotalSalesLine[i], TotalSalesLineLCY[i],
          VATAmount[i], VATAmountText[i], ProfitLCY[i], ProfitPct[i], TotalAdjCostLCY[i]);

        if i = 3 then
            TotalAdjCostLCY[i] := TotalSalesLineLCY[i]."Unit Cost (LCY)";

        AdjProfitLCY[i] := TotalSalesLineLCY[i].Amount - TotalAdjCostLCY[i];
        if TotalSalesLineLCY[i].Amount <> 0 then
            AdjProfitPct[i] := Round(AdjProfitLCY[i] / TotalSalesLineLCY[i].Amount * 100, 0.1);

        if "Prices Including VAT" then begin
            TotalAmount2[i] := TotalSalesLine[i].Amount;
            TotalAmount1[i] := TotalAmount2[i] + VATAmount[i];
            TotalSalesLine[i]."Line Amount" := TotalAmount1[i] + TotalSalesLine[i]."Inv. Discount Amount";
        end else begin
            TotalAmount1[i] := TotalSalesLine[i].Amount;
            TotalAmount2[i] := TotalSalesLine[i]."Amount Including VAT";
        end;

        exit(TotalSalesLine[i]."Line Amount");

        TempVATAmountLine1.ModifyAll(Modified, false);
        TempVATAmountLine2.ModifyAll(Modified, false);
        //TempVATAmountLine3.modifyALL(Modified,FALSE);
        //TempVATAmountLine4.modifyALL(Modified,FALSE);
    end;

    procedure GetFrancoOrder(): Boolean
    var
        ShipmentMethod: Record "Shipment Method";
        MtCde: Decimal;
        MtAutre: Decimal;
    begin
        // ----------------------------------------------------- //
        // CETTE FONCTION TEST SI LA COMMANDE EST FRANCO DE PORT
        // ----------------------------------------------------- //
        if not ("Document Type" in ["Document Type"::Order, "Document Type"::Quote]) then
            exit(true);

        Clear("Shipment Method Code");
        //TESTFIELD("Shipment Method Code") ; AD Le 14-09-2015 => 7FONS
        if "Shipment Method Code" <> '' then
            ShipmentMethod.Get("Shipment Method Code");

        MtCde := GetHtAmount(1); // Montant HT

        // On enlève l'emballage et le port
        MtAutre := GetMontantPortEmballage();

        MtCde := MtCde - MtAutre;

        if (MtCde >= ShipmentMethod."Transport Free") then
            exit(true)
        else
            exit(false);
    end;

    procedure GetSalesPersonCommission() dec_rtn: Decimal
    var
        rec_SalesPerson: Record "Salesperson/Purchaser";
        LCust: Record Customer;
    begin
        // ESKVN1.0 => Récupère le montant de commission  du vendeur associé
        dec_rtn := 0;

        // AD Le 15-09-2015 => 7FONS -> Au Client
        if ("Sell-to Customer No." <> '') and (LCust.Get("Sell-to Customer No.")) then
            dec_rtn := LCust."Commission %";
        exit;
        // FIN AD Le 15-09-2015

        if ("Salesperson Code" <> '') and (rec_SalesPerson.Get("Salesperson Code")) then
            dec_rtn := rec_SalesPerson."Commission %";
    end;

    procedure CopyAddress()
    var
        cust: Record Customer;
    begin

        if not Confirm(ESK001) then exit;

        "Bill-to Name" := "Sell-to Customer Name";
        "Bill-to Name 2" := "Sell-to Customer Name 2";
        "Bill-to Contact" := "Sell-to Contact";
        "Bill-to Address" := "Sell-to Address";
        "Bill-to Address 2" := "Sell-to Address 2";
        "Bill-to City" := "Sell-to City";
        "Bill-to Post Code" := "Sell-to Post Code";
        "Bill-to Country/Region Code" := "Sell-to Country/Region Code";

        "Ship-to Name" := "Sell-to Customer Name";
        "Ship-to Name 2" := "Sell-to Customer Name 2";
        "Ship-to Contact" := "Sell-to Contact";
        "Ship-to Address" := "Sell-to Address";
        "Ship-to Address 2" := "Sell-to Address 2";
        "Ship-to City" := "Sell-to City";
        "Ship-to Post Code" := "Sell-to Post Code";
        "Ship-to Country/Region Code" := "Sell-to Country/Region Code";

        Modify();
    end;

    procedure LigneDeSolde()
    var
        LSolde: Decimal;
        LCust: Record Customer;
        LSalesLine: Record "Sales Line";
        LNoLigne: Integer;
        LDevise: Code[10];
    begin
        // AD Le 22-07-2015 => Permet d'ajouter une ligne de commentaire pour rappeler son solde au client
        LCust.Get("Sell-to Customer No.");
        LSolde := LCust.GetTotalAmountLCY() - "Montant paiement";
        if LSolde > 0 then begin
            LSalesLine.SetRange("Document Type", "Document Type");
            LSalesLine.SetRange("Document No.", "No.");
            if LSalesLine.FindLast() then
                LNoLigne := LSalesLine."Line No." + 1000
            else
                LNoLigne := 10000;

            Clear(LSalesLine);
            LSalesLine.Validate("Document Type", "Document Type");
            LSalesLine.Validate("Document No.", "No.");
            LSalesLine.Validate("Line No.", LNoLigne);
            LSalesLine.Validate(Type, LSalesLine.Type::" ");

            GLSetup.Get();
            LDevise := GLSetup."LCY Code";

            LSalesLine.Validate(Description, StrSubstNo(ESK002, Format(LSolde, 0, '<Precision,2:2><Standard Format,2>'), LDevise));
            LSalesLine.Insert(true);
        end;
    end;

    procedure LigneRemiseEcartAuto()
    var
        LSalesLine: Record "Sales Line";
        LNoLigne: Integer;
        LTotalSalesHeader: Record "Sales Header";
        VATAmount: Decimal;
        //TODO LTotalsOnLinesSubforms: Codeunit 1301;
        LCust: Record Customer;
        LMtCde: Decimal;
        LPaiement: Decimal;
        LSeuil: Decimal;
        LsoldeAnterieur: Decimal;
        LCumul: Decimal;
    begin
        // AD Le 22-07-2015 => Ajoute une ligne de remise si le montant du solde de la cde est < à 1%
        LCust.Get("Sell-to Customer No.");
        LCust.CalcFields("Balance (LCY)");

        LSalesLine.SetRange("Document Type", "Document Type");
        LSalesLine.SetRange("Document No.", "No.");
        if LSalesLine.FindLast() then
            LNoLigne := LSalesLine."Line No." + 1000
        else
            exit;
        //TODO LTotalsOnLinesSubforms.CalculateSalesHeaderTotals(LTotalSalesHeader, VATAmount, LSalesLine);

        // Je passe pas des variables pour avoir le même discours que frere Alexis
        LMtCde := LTotalSalesHeader."Amount Including VAT";
        LsoldeAnterieur := LCust."Balance (LCY)";
        LCumul := LsoldeAnterieur + LMtCde;
        LSeuil := LCumul * (1 / 100); //(1% a mettre en paramètre)
        LPaiement := "Montant paiement";

        if (LCumul - LPaiement) < 0 then exit;
        if (LCumul - LPaiement) > LSeuil then exit;

        Clear(LSalesLine);
        LSalesLine.Validate("Document Type", "Document Type");
        LSalesLine.Validate("Document No.", "No.");
        LSalesLine.Validate("Line No.", LNoLigne);
        LSalesLine.Validate(Type, LSalesLine.Type::Resource);
        LSalesLine.Validate("No.", 'REMISE');
        LSalesLine.Validate(Description, StrSubstNo(ESK003));
        LSalesLine.Validate(Quantity, 1);
        LSalesLine.Validate("Unit Price", (LCumul - LPaiement) * -1);
        if LSalesLine."Unit Price" <> 0 then LSalesLine.Insert(true);
    end;

    procedure OuvrirFichierLAD()
    var
        LGestionLAD: Codeunit 50006;
    begin
        TestField("Nom Fichier LAD");
        LGestionLAD.OuvrirImageLAD("Nom Fichier LAD");
    end;

    procedure "InverserAdresse1&2"()
    var
        LAdr1: Text;
        LAdr2: Text;
    begin
        if not Confirm(ESK004, true) then exit;

        LAdr1 := "Sell-to Address";
        LAdr2 := "Sell-to Address 2";

        "Sell-to Address 2" := LAdr1;
        "Sell-to Address" := LAdr2;

        if ("Ship-to Address" = LAdr1) and ("Ship-to Address 2" = LAdr2) then begin
            "Ship-to Address 2" := LAdr1;
            "Ship-to Address" := LAdr2;
        end;

        if ("Bill-to Address" = LAdr1) and ("Bill-to Address 2" = LAdr2) then begin
            "Bill-to Address 2" := LAdr1;
            "Bill-to Address" := LAdr2;
        end;

        MajAdresseClient(false);
    end;

    procedure MajAdresseClient(_pConfirm: Boolean)
    var
        LCust: Record Customer;
    begin
        if _pConfirm then
            if not Confirm(ESK005, true) then exit; // AD Le 18-03-2016 => Oui par defaut

        LCust.Get("Sell-to Customer No.");
        LCust.Validate(Address, "Sell-to Address");
        LCust.Validate("Address 2", "Sell-to Address 2");
        LCust.Validate(County, "Sell-to County");
        // AD Le 27-01-2016
        LCust."Post Code" := "Sell-to Post Code";
        LCust.City := "Sell-to City";
        // FIN AD Le 27-01-2016

        LCust.GestionSearchName();// AD Le 26-12-2017 -> ticket 28062

        // ANI Le 30-03-2016 : FE20160316 => synchronisation téléphone et mobile fiche client
        if "Phone No." <> '' then
            LCust.Validate("Phone No.", "Phone No.");

        if "GSM No." <> '' then
            LCust.Validate("GSM No.", "GSM No.");
        // FIN ANI Le 30-03-2016

        // AD Le 11-07-2016
        // FBO le 28-07-2017 => Ne plus mettre à jour le portable de la chute par celui du client
        // IF "Ship-to GSM No." = '' THEN // AD Le 03-05-2016 => Ticket 17263 ->
        //  IF "GSM No." <> '' THEN VALIDATE("Ship-to GSM No.", "GSM No.");
        // IF "Ship-To Phone No." = '' THEN // AD Le 03-05-2016 => Ticket 17263 ->
        //  IF "Phone No." <> '' THEN VALIDATE("Ship-To Phone No.", "Phone No.");
        // FIN FBO le 28-07-2017
        LCust.Modify();
    end;

    procedure AjouterCataloguePremiereCde()
    var
        LCust: Record Customer;
        LSalesLine: Record "Sales Line";
    begin
        // AD Le 03-03-2016
        LCust.Get("Sell-to Customer No.");
        if LCust.PremiereCommande() then begin
            SalesSetup.Get();

            Clear(LSalesLine);
            LSalesLine.SetRange("Document Type", "Document Type");
            LSalesLine.SetRange("Document No.", "No.");
            if not LSalesLine.IsEmpty() then exit;

            Clear(LSalesLine);
            LSalesLine.Init();
            LSalesLine.SetHideValidationDialog(true);
            LSalesLine."Document Type" := "Document Type";
            LSalesLine."Document No." := "No.";
            LSalesLine."Line No." := 1000;
            LSalesLine.Type := LSalesLine.Type::Item;
            LSalesLine.Validate("No.", SalesSetup."Code produit catalogue LAD");
            LSalesLine.Validate(Quantity, 1);
            if not LSalesLine.Insert(true) then
                Error(ESK006);
        end;
    end;

    procedure AjouterLignePort()
    var
        lLineNo: Integer;
        lSalesLine: Record "Sales Line";
    begin
        // ANI Le 29-03-2016 : FE20160316 => ajout ligne de port
        if ("Canal Création VPC" = "Canal Création VPC"::Manuel)
           and ("Nature Commande" = "Nature Commande"::"V.P.C.") then begin
            // pour une commande VPC manuelle...
            SalesSetup.Get();
            lLineNo := 10000;
            lSalesLine.SetRange("Document Type", "Document Type");
            lSalesLine.SetRange("Document No.", "No.");
            // on recherche d'abords si la ligne de port existe déjà
            lSalesLine.SetRange(Type, lSalesLine.Type::Resource);
            lSalesLine.SetRange("No.", SalesSetup."Code Ressource Port LAD");

            if lSalesLine.IsEmpty() then begin
                // on recherche le dernier numéro de ligne
                lSalesLine.SetRange(Type);
                lSalesLine.SetRange("No.");

                if lSalesLine.FindLast() then
                    lLineNo += lSalesLine."Line No.";

                lSalesLine.Init();
                lSalesLine.SetHideValidationDialog(true);
                lSalesLine."Document Type" := "Document Type";
                lSalesLine."Document No." := "No.";
                lSalesLine."Line No." := lLineNo;
                lSalesLine.Type := lSalesLine.Type::Resource;

                lSalesLine.Validate("No.", SalesSetup."Code Ressource Port LAD");
                lSalesLine.Validate(Quantity, 1);
                //lSalesLine.VALIDATE("Unit Price", 0); // quel montant ???
                lSalesLine.Insert(true);
            end;
        end;
        // FIN ANI Le 29-03-2016
    end;

    procedure MessageCde(_pHiddenMsg: Boolean; var _pNvClient: Code[20]; var _pNvClientFrm: Boolean; var _pContientFromageFrm: Boolean): Boolean
    var
        LCust: Record Customer;
        LCustEcr: Record "Cust. Ledger Entry";
        LSalesSetup: Record "Sales & Receivables Setup";
        LSalesHeader: Record "Sales Header";
    begin
        _pNvClient := '';
        _pNvClientFrm := false;
        _pContientFromageFrm := false;
        if "Sell-to Customer No." = '' then exit;
        if LCust.Get("Sell-to Customer No.") then begin
            if LCust."Lot Intégration LAD" = "Lot Intégration LAD" then
                _pNvClient := "Lot Intégration LAD";

            LCustEcr.SETCURRENTKEY("Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code");
            LCustEcr.SetRange("Document Type", LCustEcr."Document Type"::Invoice);
            LCustEcr.SetRange("Customer No.", LCust."No.");
            if LCustEcr.IsEmpty() then
                _pNvClient := 'PREMIERE CDE';
            if _pNvClient <> '' then
                _pNvClientFrm := true;

        end;

        // AD Le 22-10-2015
        LSalesSetup.Get();
        LSalesSetup.TestField("Période Vérif. dernier Doc");
        Clear(LCustEcr);
        LCustEcr.SETCURRENTKEY("Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code");
        LCustEcr.SetRange("Document Type", LCustEcr."Document Type"::Invoice);
        LCustEcr.SetRange("Sell-to Customer No.", LCust."No."); // AD Le 23-08-2016 => Avant ->"Customer No."
        LCustEcr.SetRange("Posting Date", CALCDATE(LSalesSetup."Période Vérif. dernier Doc", WORKDATE()), WORKDATE());
        if not LCustEcr.IsEmpty() then begin
            if _pHiddenMsg then exit(true);
            Message(ESK013, CALCDATE(LSalesSetup."Période Vérif. dernier Doc", WORKDATE()), LCustEcr.Count());
        end;

        Clear(LSalesHeader);
        LSalesHeader.SetFilter("No.", '<>%1', "No.");
        LSalesHeader.SetRange("Sell-to Customer No.", LCust."No.");
        if not LSalesHeader.IsEmpty() then begin
            if _pHiddenMsg then exit(true);
            Message(ESK014);
        end
    end;

    procedure CommentairesALire(var _pCommentaireexistant: Text; var _pCommentaireexistantFrm: Boolean)
    var
        LsalesCommentLine: Record "Sales Comment Line";
        LNvClient: Code[20];
        LNvClientFrm: Boolean;
        LContientFromageFrm: Boolean;
        LCommentaireexistant: Text;
        LsalesCommentLine2: Record "Sales Comment Line";
    begin
        _pCommentaireexistant := '';
        _pCommentaireexistantFrm := false;
        LsalesCommentLine.Reset();
        LsalesCommentLine.SetRange("Document Type", "Document Type");
        LsalesCommentLine.SetRange("No.", "No.");
        LsalesCommentLine.SetRange("Show in Input", true);
        LsalesCommentLine.SETCURRENTKEY("Document Type", "No.", Date);
        // FBO le 07-06-2017 => FE20170503
        //IF NOT LsalesCommentLine.ISEMPTY  THEN BEGIN
        if LsalesCommentLine.FindLast() then begin
            LsalesCommentLine2.Reset();
            LsalesCommentLine2.SetRange("Document Type", "Document Type");
            LsalesCommentLine2.SetRange("No.", "No.");
            LsalesCommentLine2.SetRange("Show in Input", true);
            LsalesCommentLine2.SetRange(Date, LsalesCommentLine.Date);
            if LsalesCommentLine2.FindFirst() then
                LCommentaireexistant += LsalesCommentLine2.Comment;
            // FIN FBO le 07-06-2017
        end;

        if MessageCde(true, LNvClient, LNvClientFrm, LContientFromageFrm) then begin
            if LCommentaireexistant <> '' then
                LCommentaireexistant := ESK015 + ' + ' + LCommentaireexistant
            else
                LCommentaireexistant := ESK015;

        end;

        _pCommentaireexistant := LCommentaireexistant;
        _pCommentaireexistantFrm := _pCommentaireexistant <> '';
    end;

    procedure UpdCustDatas()
    var
        lCustomer: Record Customer;
        lShiptoAddress: Record "Ship-to Address";
    begin
        // mise à jour des données client à partir de la fiche client
        if lCustomer.Get("Sell-to Customer No.") then begin                            // pb entre sell-to customer no et sell-to customer name DrillDown !!!
            "Sell-to Customer Name" := lCustomer.Name; // nom
            "Sell-to Address" := lCustomer.Address; // adresse 1
            "Sell-to Address 2" := lCustomer."Address 2"; // adresse 2
            "Sell-to County" := lCustomer.County; // adresse 3
            "Sell-to Post Code" := lCustomer."Post Code"; // code postal
            "Sell-to City" := lCustomer.City; // ville
            "Sell-to Country/Region Code" := lCustomer."Country/Region Code"; // pays
            Particule := lCustomer.Particule;
            "Nom Personne" := lCustomer."Nom Personne";
            "Prénom Personne" := lCustomer."Prénom Personne";
            "Phone No." := lCustomer."Phone No.";
            "GSM No." := lCustomer."GSM No.";
            "E-Mail" := lCustomer."E-Mail";
            // FBO le 30-07-2018
            // "Ship-To Phone No." := lCustomer."Phone No."; // n° téléphone livraison
            // "Ship-to GSM No." := lCustomer."GSM No."; // portable livraison
            "Ship-to E-mail" := lCustomer."E-Mail"; // email livraison

            // si on a un code adresse de livraison...
            if "Ship-to Code" <> '' then begin
                lShiptoAddress.Get("Sell-to Customer No.", "Ship-to Code");
                "Ship-to Name" := lShiptoAddress.Name;
                "Ship-to Address" := lShiptoAddress.Address;
                "Ship-to Address 2" := lShiptoAddress."Address 2";
                "Ship-to County" := lShiptoAddress.County;
                "Ship-to Post Code" := lShiptoAddress."Post Code";
                "Ship-to City" := lShiptoAddress.City;
                "Ship-to Country/Region Code" := lShiptoAddress."Country/Region Code";
                Particule := lShiptoAddress.Particule;
                "Nom Personne" := lShiptoAddress."Nom Personne";
                "Prénom Personne" := lShiptoAddress."Prénom Personne";
                // FBO le 31-07-2018
                //  "Phone No." := lShiptoAddress."Phone No.";
                //  "GSM No." := lShiptoAddress."GSM No.";
                // FIN FBO le 31-07-2018
                "E-Mail" := lShiptoAddress."E-Mail";
                "Ship-To Phone No. VN" := lShiptoAddress."Phone No.";
                "Ship-to E-mail" := lShiptoAddress."E-Mail";
                "Ship-to GSM No." := lShiptoAddress."GSM No.";
            end;
        end;
    end;

    procedure GestPrestationParDefaut()
    var
        LTransp: Record "Shipping Agent";
    begin
        // AD Le 04-11-2016 => FE20161003
        if "Shipping Agent Code" = '' then exit;
        if not LTransp.Get("Shipping Agent Code") then exit;

        IF LTransp."Prestation Par Defaut" <> '' THEN
            VALIDATE("Shipping Agent Service Code", LTransp."Prestation Par Defaut");
    end;

    procedure MajAdresseDestinataire()
    var
        LrecShipToAdd: Record "Ship-to Address";
    begin
        // FBO le 07-06-2017 => FE20170503

        if "Ship-to Code" <> '' then
            if LrecShipToAdd.Get("Sell-to Customer No.", "Ship-to Code") then begin
                LrecShipToAdd.Validate(Name, "Ship-to Name");
                LrecShipToAdd.Validate(Address, "Ship-to Address");
                LrecShipToAdd.Validate("Address 2", "Ship-to Address 2");
                LrecShipToAdd."Post Code" := "Ship-to Post Code";
                LrecShipToAdd.City := "Ship-to City";
                LrecShipToAdd.Validate("Country/Region Code", "Ship-to Country/Region Code");
                LrecShipToAdd.Validate(Contact, "Ship-to Contact");
                LrecShipToAdd.Validate(County, "Ship-to County");
                if "Ship-To Phone No. VN" <> '' then
                    LrecShipToAdd.Validate("Phone No.", "Ship-To Phone No. VN");
                if "Ship-to GSM No." <> '' then
                    LrecShipToAdd.Validate("GSM No.", "Ship-to GSM No.");
                LrecShipToAdd.Modify();
            end;
    end;

    procedure ShowCreditLimit()
    var
        LrecCust: Record Customer;
    begin
        // FBO le 07-06-2017 => FE20170503
        CustCheckCreditLimit.SalesHeaderCheck(Rec);
    end;

    var
        CalendarMgmt: Codeunit "Calendar Management";
        CalChange: Record "Customized Calendar Change";
        GLSetup: Record "General Ledger Setup";
        CustCheckCreditLimit: Codeunit "Cust-Check Cr. Limit";
        BankCompanyDefault: Codeunit "Banque Société Par Défaut";
        ESK001: Label 'Souhaitez vous copier l''adresse du donneur d''ordre en adresse facturation et adresse de livraison ?';
        ESK002: Label '*** Il vous reste à régler : %1 %2 ***';
        ESK003: Label '*** Remise Arrondie ***';
        ESK004: Label 'Inverser l''adresse 1 & 2 et mettre la fiche client à jour ?';
        ESK005: Label 'Mise à jour des adresses 1,2 et 3 et des n° de téléphone de la fiche client ?';
        ESK006: Label 'Impossible d''insérer la ligne de catalogue. Celle-ci existe peut être déjà veuillez la supprimer.';
        ESK013: Label 'Il existe déja %2 facture(s) enregistrée(s) entre depuis le %1 !';
        ESK014: Label 'Il existe déja des documents en cours pour ce client !';
        ESK015: Label 'Encours ou commande récente !';

    procedure CalcShipmentDate(): Date
    var
        LLocation: Record Location;
        CustomCalendarChange: Array[2] of Record "Customized Calendar Change";
        ShipmentDate: Date;
    begin
        if "Date départ" = 0D then
            exit("Shipment Date");

        LLocation.Get("Location Code");
        if Format(LLocation."Outbound Whse. Handling Time") <> '' then begin
            CustomCalendarChange[1].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
            CustomCalendarChange[2].SetSource(CalChange."Source Type"::"Shipping Agent", "Shipping Agent Code", "Shipping Agent Service Code", '');
            exit(CalendarMgmt.CalcDateBOC2(Format(LLocation."Outbound Whse. Handling Time"), "Date départ", CustomCalendarChange, false));
        end;

        CustomCalendarChange[1].SetSource(CalChange."Source Type"::"Shipping Agent", "Shipping Agent Code", "Shipping Agent Service Code", '');
        CustomCalendarChange[2].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
        exit(CalendarMgmt.CalcDateBOC(Format(Format('')), "Date départ", CustomCalendarChange, false));
    end;
}
