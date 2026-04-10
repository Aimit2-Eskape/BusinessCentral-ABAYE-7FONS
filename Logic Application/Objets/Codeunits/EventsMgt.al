codeunit 50008 "Events Mgt"
{
    //>> Mig T18
    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterInsertEvent, '', false, false)]
    local procedure T18_OnAfterInsertEvent(var Rec: Record Customer; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        if not RunTrigger then
            exit;
        Rec."Creation  Date" := TODAY; // AD Le 26-01-2016

        // AD Le 03-05-2017
        if Rec."Bill-to Customer No." = '' then
            Rec."Bill-to Customer No." := Rec."No.";
        if Rec."Invoice Customer No." = '' then
            Rec."Invoice Customer No." := Rec."No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Report Selection Mgt.", OnAfterInitReportSelectionSales, '', false, false)]
    local procedure OnAfterInitReportSelectionSales()
    var
        CodeunitFunctions: Codeunit "Codeunit Functions";
    begin
        CodeunitFunctions.InitReportSelection("Report Selection Usage"::"S.Quote");
        CodeunitFunctions.InitReportSelection("Report Selection Usage"::"S.Invoice");
        CodeunitFunctions.InitReportSelection("Report Selection Usage"::"S.Cr.Memo");
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeValidateCity, '', false, false)]
    local procedure T18_OnBeforeValidateCity(var Customer: Record Customer; var PostCodeRec: Record "Post Code"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    begin
        Customer.City := UPPERCASE(Customer.City); // AD Le 15-09-2015 => 7FONS
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterValidatePostCode, '', false, false)]
    local procedure T18_OnAfterValidatePostCode(var Customer: Record Customer; xCustomer: Record Customer)
    begin
        Customer.GestionSearchName(); // AD Le 14-09-2015
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeCheckBlockedCust, '', false, false)]
    local procedure T18_OnBeforeCheckBlockedCust(Customer: Record Customer; Source: Option Journal,Document; DocType: Option; Shipment: Boolean; Transaction: Boolean; var IsHandled: Boolean)
    begin
        if Source <> Source::Journal then
            exit;

        if Customer."Privacy Blocked" then
            Customer.CustPrivacyBlockedErrorMessage(Customer, Transaction);

        if (Customer.Blocked = Customer.Blocked::All) or
        //    ((Customer.Blocked = Customer.Blocked::Invoice) and (DocType in [DocType::Invoice, DocType::" "]))
                   ((Customer.Blocked = Customer.Blocked::Invoice) and (DocType in [Enum::"Gen. Journal Document Type"::Invoice.AsInteger()]))
        then
            Customer.CustBlockedErrorMessage(Customer, Transaction)
    end;
    //<< Mig T18
    //>> Mig T27
    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeInsertEvent, '', false, false)]
    local procedure T27_OnBeforeInsertEvent(var Rec: Record Item; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        //InitValue
        Rec."Automatic Ext. Texts" := true;
        Rec."Flushing Method" := Rec."Flushing Method"::Backward;
        Rec."Rounding Precision" := 0.00001;
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeTestNoItemLedgEntiesExist, '', false, false)]
    local procedure T27_OnBeforeTestNoItemLedgEntiesExist(var Item: Record Item; CurrentFieldName: Text[100]; var IsHandled: Boolean)
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        Text007Lbl: Label 'You cannot change %1 because there are one or more ledger entries for this item.';
    begin
        IsHandled := true;
        ItemLedgEntry.SetRange("Item No.", Item."No.");
        if not ItemLedgEntry.IsEmpty() then
            if Today > 20150101D then // AD Le 03-11-2014 =>
                Error(Text007Lbl, CurrentFieldName);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeTestNoOpenEntriesExist, '', false, false)]
    local procedure T27_OnBeforeTestNoOpenEntriesExist(Item: Record Item; var ItemLedgerEntry: Record "Item Ledger Entry"; CurrentFieldName: Text[100]; var IsHandled: Boolean)
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        Text019Lbl: Label 'You cannot change %1 because there are one or more open ledger entries for this item.';
    begin
        IsHandled := true;

        ItemLedgEntry.SetCurrentKey("Item No.", Open);
        ItemLedgEntry.SetRange("Item No.", Item."No.");
        ItemLedgEntry.SetRange(Open, true);
        if not ItemLedgEntry.IsEmpty() then
            Error(
              Text019Lbl,
              CurrentFieldName);
    end;
    //<< Mig T27
    //>> Mig T36
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidateSellToCustomerNoOnBeforeCheckBlockedCustOnDocs, '', false, false)]
    local procedure T36_OnValidateSellToCustomerNoOnBeforeCheckBlockedCustOnDocs(var SalesHeader: Record "Sales Header"; var Cust: Record Customer; var IsHandled: Boolean)
    begin
        // ESKVN1.0 =>
        SalesHeader."Salesperson Code" := Cust."Salesperson Code";
        // ESKVN1.0 => R‚cupŠre le montant de commission  du vendeur associ‚
        SalesHeader.UpdateSalesLines(SalesHeader.FIELDCAPTION("Salesperson Code"), SalesHeader.FieldNo("Sell-to Customer No.") <> 0);
        // ESKVN1.0 => R‚cupŠre le montant de commission  du vendeur associ‚
        // MIse … jour du
        SalesHeader."Shipping Instructions" := Cust."Shipping Instructions";
        // SalesHeader."Prise rdv transport" := Cust."Prise rdv transport";
        // FIN ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCopySellToCustomerAddressFieldsFromCustomerOnAfterAssignSellToCustomerAddress, '', false, false)]
    local procedure T36_OnCopySellToCustomerAddressFieldsFromCustomerOnAfterAssignSellToCustomerAddress(var SalesHeader: Record "Sales Header"; Customer: Record Customer)
    begin
        // AD Le 03-03-2016
        SalesHeader.Particule := Customer.Particule;
        SalesHeader."Nom Personne" := Customer."Nom Personne";
        SalesHeader."Prénom Personne" := Customer."Prénom Personne";
        // FIN AD Le 03-03-2016

        // ANI Le 07-04-2016
        SalesHeader."Phone No." := Customer."Phone No.";
        SalesHeader."E-Mail" := Customer."E-Mail";
        // FBO le 30-07-2018
        // "Ship-To Phone No." := Customer."Phone No.";
        if SalesHeader."Ship-to E-mail" = '' THEN  // ANI Le 13-12-2016 Ticket 17445 => on ne remplace pas l'email de livraison de la commande si elle a ‚t‚ sp‚cifi‚e par le client au sein de la commande
            SalesHeader."Ship-to E-mail" := Customer."E-Mail";
        //GB LE 19/12/2016 : Je charge que si vide
        if SalesHeader."GSM No." = '' then
            SalesHeader."GSM No." := Customer."GSM No."; // AD Le 11-07-2016
                                                         // FBO le 30-07-2018
                                                         // IF "Ship-to GSM No." = '' THEN
                                                         //    "Ship-to GSM No." := Customer."GSM No."; // AD Le 11-07-2016
                                                         //FIN GB LE 19/12/2016

        // FIN ANI Le 07-04-2016
    end;


    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSetBillToCustomerNo, '', false, false)]
    local procedure T36_OnBeforeSetBillToCustomerNo(var SalesHeader: Record "Sales Header"; var Cust: Record Customer; var IsHandled: Boolean; xSalesHeader: Record "Sales Header"; var CurrentFieldNo: Integer)
    begin
        IsHandled := true;
        // AD Le 06-01-2015
        if Cust."Bill-to Customer No." <> '' then
            SalesHeader.Validate("Bill-to Customer No.", Cust."Bill-to Customer No.")
        else
            SalesHeader.Validate("Bill-to Customer No.", Cust."No.");
        // FIN AD Le 06-01-2015
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidateSellToCustomerNoOnBeforeRecallModifyAddressNotification, '', false, false)]
    local procedure T36_OnValidateSellToCustomerNoOnBeforeRecallModifyAddressNotification(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header")
    var
        lCustomer: Record Customer;
    begin
        //FBR Le 10-09-2013 => Gestion Eskape
        SalesHeader.ValidateSellCustNo();
        //FBR FIN Le 10-09-2013


        // AD Le 04-05-2016 => Pour remettre la chute d'origine
        if (SalesHeader."Document Type" = SalesHeader."Document Type"::Invoice) and
           (SalesHeader."Nature Commande" = SalesHeader."Nature Commande"::"V.P.C.") then
            if (xSalesHeader."Sell-to Customer No." = SalesHeader."Sell-to Customer No.") and
               (xSalesHeader."Sell-to Customer No." <> '') and
               (xSalesHeader."Ship-to Code" <> '') then
                SalesHeader.Validate("Ship-to Code", xSalesHeader."Ship-to Code");

        //fbrun le 21-09-16 FE 20160906
        if SalesHeader."Nature Commande" = SalesHeader."Nature Commande"::Détaillant then
            if (lCustomer.Get(SalesHeader."Sell-to Customer No.")) and (lCustomer."Default Ship-to Code" <> '') then
                SalesHeader.Validate("Ship-to Code", lCustomer."Default Ship-to Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSetBillToCustomerAddressFieldsFromCustomer, '', false, false)]
    local procedure T36_OnBeforeSetBillToCustomerAddressFieldsFromCustomer(var SalesHeader: Record "Sales Header"; var BillToCustomer: Record Customer; var SkipBillToContact: Boolean; var IsHandled: Boolean; xSalesHeader: Record "Sales Header"; var GLSetup: Record "General Ledger Setup"; CurrentFieldNo: Integer)
    var
        PaymentTerms: Record "Payment Terms";
        AltCustVATRegFacade: Codeunit "Alt. Cust. VAT. Reg. Facade";
    begin
        IsHandled := true;
        /*
        //FBR Le 02-10-2013 => Gerer au niveau du client (facturer nouveau champs)
        "Bill-to Customer Templ. Code" := '';
        "Bill-to Name" := BillToCustomer.Name;
        "Bill-to Name 2" := BillToCustomer."Name 2";
        if BillToCustomerIsReplaced() or
            ShouldCopyAddressFromBillToCustomer(BillToCustomer) or
            (HasDifferentBillToAddress(BillToCustomer) and BillToCustomer.HasAddress())
            then begin
                "Bill-to Address" := BillToCustomer.Address;
                "Bill-to Address 2" := BillToCustomer."Address 2";
                "Bill-to City" := BillToCustomer.City;
                "Bill-to Post Code" := BillToCustomer."Post Code";
                "Bill-to County" := BillToCustomer.County;
                "Bill-to Country/Region Code" := BillToCustomer."Country/Region Code";
                OnSetBillToCustomerAddressFieldsFromCustomerOnAfterAssignBillToCustomerAddress(Rec, BillToCustomer);
            end;
        if not SkipBillToContact then
            "Bill-to Contact" := BillToCustomer.Contact;
        */
        // AD Le 06-01-2015 => Mis plus haut car sinon prend les info sur le client comptable
        //IF Cust."Bill-to Customer No."<>'' THEN
        //VALIDATE("Bill-to Customer No.",Cust."Bill-to Customer No.")
        //ELSE
        //VALIDATE("Bill-to Customer No.",Cust."No.");

        //FIN FBR Le 02-10-2013

        SalesHeader."Payment Terms Code" := BillToCustomer."Payment Terms Code";
        SalesHeader."Prepmt. Payment Terms Code" := BillToCustomer."Payment Terms Code";

        if SalesHeader."Document Type" in [SalesHeader."Document Type"::"Credit Memo", SalesHeader."Document Type"::"Return Order"] then begin
            SalesHeader."Payment Method Code" := '';
            if PaymentTerms.Get(SalesHeader."Payment Terms Code") then
                if PaymentTerms."Calc. Pmt. Disc. on Cr. Memos" then
                    SalesHeader."Payment Method Code" := BillToCustomer."Payment Method Code"
        end else
            SalesHeader."Payment Method Code" := BillToCustomer."Payment Method Code";

        // AD Le 05-01-2016 => 7FON -> on garde le mode de rŠglement enregistr‚
        if SalesHeader."Nature Commande" = SalesHeader."Nature Commande"::"V.P.C." then
            if xSalesHeader."Payment Method Code" <> '' then
                SalesHeader."Payment Method Code" := xSalesHeader."Payment Method Code";
        // FIN AD Le 05-01-2016

        AltCustVATRegFacade.UpdateSetupOnBillToCustomerChangeInSalesHeader(SalesHeader, xSalesHeader, BillToCustomer);

        SalesHeader."Customer Posting Group" := BillToCustomer."Customer Posting Group";
        SalesHeader."Currency Code" := BillToCustomer."Currency Code";
        SalesHeader."Customer Price Group" := BillToCustomer."Customer Price Group";
        SalesHeader."Prices Including VAT" := BillToCustomer."Prices Including VAT";
        SalesHeader."Price Calculation Method" := BillToCustomer.GetPriceCalculationMethod();
        SalesHeader."Allow Line Disc." := BillToCustomer."Allow Line Disc.";
        SalesHeader."Invoice Disc. Code" := BillToCustomer."Invoice Disc. Code";
        SalesHeader."Customer Disc. Group" := BillToCustomer."Customer Disc. Group";
        SalesHeader."Language Code" := BillToCustomer."Language Code";
        SalesHeader."Format Region" := BillToCustomer."Format Region";
        /* // ESKVN 1.0 => On prend celui du donneur d'ordre
        if (BilltoCustomer."No." <> SalesHeader."Sell-to Customer No.") or BillToCustomerIsReplaced() then
            UpdateShipToSalespersonCode(SalesHeader.FieldNo("Bill-to Customer No."));
            */
        SalesHeader."Combine Shipments" := BillToCustomer."Combine Shipments";
        SalesHeader.Reserve := BillToCustomer.Reserve;
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::Quote] then
            SalesHeader."Prepayment %" := BillToCustomer."Prepayment %";
        SalesHeader."Tax Area Code" := BillToCustomer."Tax Area Code";
        if (SalesHeader."Ship-to Code" = '') or (SalesHeader."Sell-to Customer No." <> BillToCustomer."No.") then
            SalesHeader."Tax Liable" := BillToCustomer."Tax Liable";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnSetShipToCustomerAddressFieldsFromShipToAddrOnAfterCalcShouldCopyLocationCode, '', false, false)]
    local procedure T36_OnSetShipToCustomerAddressFieldsFromShipToAddrOnAfterCalcShouldCopyLocationCode(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; ShipToAddress: Record "Ship-to Address"; var ShouldCopyLocationCode: Boolean; var ShouldCopySalespersonCode: Boolean)
    begin
        // AD Le 03-03-2016
        SalesHeader.Particule := ShipToAddress.Particule;
        SalesHeader."Nom Personne" := ShipToAddress."Nom Personne";
        SalesHeader."Prénom Personne" := ShipToAddress."Prénom Personne";
        // FIN AD Le 03-03-2016

        // ANI Le 07-04-2016
        // FBO le 31-07-2017
        // IF ShipToAddr."Phone No." <> '' THEN     FBO le 31-07-2018
        // FIN FBO le 31-07-2017
        //  "Phone No." := ShipToAddr."Phone No.";  FBO le 31-07-2018
        SalesHeader."E-Mail" := ShipToAddress."E-Mail";
        SalesHeader."Ship-To Phone No. VN" := ShipToAddress."Phone No.";
        SalesHeader."Ship-to E-mail" := ShipToAddress."E-Mail";
        // FBO le 31-07-2017
        // IF ShipToAddr."GSM No." <> '' THEN       FBO le 31-07-2018
        // FIN FBO le 31-07-2017
        //  "GSM No." := ShipToAddr."GSM No."; // AD Le 11-07-2016 FBO le 31-07-2018

        //FBRUN le 08/03/2018
        if ShipToAddress."GSM No." <> '' then
            //FIn FBRUN
            SalesHeader."Ship-to GSM No." := ShipToAddress."GSM No."; // AD Le 11-07-2016
                                                                      // FIN ANI Le 07-04-2016
                                                                      // -----------------------------------------------------------------------------------------------------
                                                                      // Si on change de code destinataire, il faut modifier AUSSI le nø de t‚l‚phone mobile (PMA le 23-08-18)
                                                                      // -----------------------------------------------------------------------------------------------------
        SalesHeader."Ship-to GSM No." := ShipToAddress."GSM No.";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnSetShipToCustomerAddressFieldsFromShipToAddrOnBeforeValidateShippingAgentFields, '', false, false)]
    local procedure T36_OnSetShipToCustomerAddressFieldsFromShipToAddrOnBeforeValidateShippingAgentFields(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; ShipToAddr: Record "Ship-to Address"; var IsHandled: Boolean)
    begin
        IsHandled := true;
        //IF ShipToAddr."Shipping Agent Code" <>'' THEN // AD Le 17-11-2014 => Savebag // AD Le 12-07-2016 => Demamde de fralexi on vire
        if (ShipToAddr."Shipping Agent Code" <> '') AND (SalesHeader."Shipping Agent Code" = '') then  //GB Le 04012017 Ticket 17690
            SalesHeader.Validate("Shipping Agent Code", ShipToAddr."Shipping Agent Code");
        //IF ShipToAddr."Shipping Agent Service Code" <>'' THEN // AD Le 17-11-2014 => Savebag // AD Le 12-07-2016 => Demamde de fralexi on vire
        if (ShipToAddr."Shipping Agent Service Code" <> '') AND (SalesHeader."Shipping Agent Service Code" = '') then //GB Le 04012017 Ticket 17690
            SalesHeader.Validate("Shipping Agent Service Code", ShipToAddr."Shipping Agent Service Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCopyShipToCustomerAddressFieldsFromCustOnAfterAssignAddressFromSellToCustomer, '', false, false)]
    local procedure T36_OnCopyShipToCustomerAddressFieldsFromCustOnAfterAssignAddressFromSellToCustomer(var SalesHeader: Record "Sales Header"; SellToCustomer: Record Customer)
    begin
        // AD Le 03-03-2016
        SalesHeader.Particule := SellToCustomer.Particule;
        SalesHeader."Nom Personne" := SellToCustomer."Nom Personne";
        SalesHeader."Prénom Personne" := SellToCustomer."Prénom Personne";
        // FIN AD Le 03-03-2016
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCopyShipToCustomerAddressFieldsFromCustOnBeforeValidateShippingAgentFields, '', false, false)]
    local procedure T36_OnCopyShipToCustomerAddressFieldsFromCustOnBeforeValidateShippingAgentFields(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; SellToCustomer: Record Customer; var IsHandled: Boolean)
    begin
        IsHandled := true;

        // FBO le 28-07-2017 => Pas de mise … jour du code transporteur lors du changement de client, celui de la commande est le principal
        if SalesHeader."Shipping Agent Code" = '' then begin
            SalesHeader.Validate("Shipping Agent Code", SellToCustomer."Shipping Agent Code");
            SalesHeader.Validate("Shipping Agent Service Code", SellToCustomer."Shipping Agent Service Code");
        end;
        // FIN FBO le 28-07-2017
        // --------------------------------------------------------------------
        // Mise … jour des nø de t‚l‚phone du donneur d'ordre (PMA le 23-08-18)
        // --------------------------------------------------------------------
        SalesHeader."Ship-To Phone No. VN" := SellToCustomer."Phone No.";
        SalesHeader."Ship-to GSM No." := SellToCustomer."GSM No.";
    end;



    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidatePaymentTermsCodeOnBeforeValidateDueDate, '', false, false)]
    local procedure T36_OnValidatePaymentTermsCodeOnBeforeValidateDueDate(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    var
        PaymentTerms: Record "Payment Terms";
    begin
        IsHandled := true;

        PaymentTerms.Get(SalesHeader."Payment Terms Code");
        //FBR Le 23-10-2013 => Calcul de la date d'ech‚ance pour les avoirs
        SalesHeader."Due Date" := CALCDATE(PaymentTerms."Due Date Calculation", SalesHeader."Document Date");
        //FIN FBR Le 23-10-2013

    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Salesperson Code", false, false)]
    local procedure T36_OnAfterValidateEventSalespersonCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Salesperson Code") then
            exit;
        // ESKVN1.0 => R‚cupŠre le montant de commission  du vendeur associ‚
        Rec.UpdateSalesLines(Rec.FIELDCAPTION("Salesperson Code"), CurrFieldNo <> 0);
        // ESKVN1.0 => R‚cupŠre le montant de commission  du vendeur associ‚
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Customer Name", false, false)]
    local procedure T36_OnAfterValidateEventSelltoCustomerName(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Sell-to Customer Name") then
            exit;
        // AD Le 05-01-2015 => 7FONS
        // ANI Le 07-04-2016 => ajout test VPC
        if Rec."Nature Commande" = Rec."Nature Commande"::"V.P.C." then begin
            Rec.Validate("Bill-to Name", Rec."Sell-to Customer Name");
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to Name" = xRec."Sell-to Customer Name") then
                Rec.Validate("Ship-to Name", Rec."Sell-to Customer Name");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Address", false, false)]
    local procedure T36_OnAfterValidateEventSelltoAddress(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Sell-to Address") then
            exit;
        // AD Le 05-01-2015 => 7FONS
        // ANI Le 07-04-2016 => ajout test VPC
        if Rec."Nature Commande" = Rec."Nature Commande"::"V.P.C." then begin
            Rec.Validate("Bill-to Address", Rec."Sell-to Address");
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to Address" = xRec."Sell-to Address") then
                Rec.Validate("Ship-to Address", Rec."Sell-to Address");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Address 2", false, false)]
    local procedure T36_OnAfterValidateEventSelltoAddress2(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Sell-to Address 2") then
            exit;
        // AD Le 05-01-2015 => 7FONS
        // ANI Le 07-04-2016 => ajout test VPC
        if Rec."Nature Commande" = Rec."Nature Commande"::"V.P.C." then begin
            Rec.Validate("Bill-to Address 2", Rec."Sell-to Address 2");
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to Address 2" = xRec."Sell-to Address 2") then
                Rec.Validate("Ship-to Address 2", Rec."Sell-to Address 2");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to City", false, false)]
    local procedure T36_OnAfterValidateEventSelltoCity(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Sell-to City") then
            exit;
        // ANI Le 07-04-2016 => ticket 9378
        if Rec."Nature Commande" = Rec."Nature Commande"::"V.P.C." then begin
            Rec."Bill-to City" := Rec."Sell-to City";
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to City" = xRec."Sell-to City") then
                Rec."Ship-to City" := Rec."Sell-to City";
        end;
        // FIN ANI Le 07-04-2016
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to Post Code", false, false)]
    local procedure T36_OnAfterValidateEventSelltoPostCode(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Sell-to Post Code") then
            exit;
        // ANI Le 07-04-2016 => ticket 9378
        if Rec."Nature Commande" = Rec."Nature Commande"::"V.P.C." then begin
            Rec."Bill-to Post Code" := Rec."Sell-to Post Code";
            Rec."Bill-to City" := Rec."Sell-to City";  // AD Le 03-05-2016
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to Post Code" = xRec."Sell-to Post Code") then
                Rec."Ship-to Post Code" := Rec."Sell-to Post Code";
            // AD Le 03-05-2016
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to City" = xRec."Sell-to City") then
                Rec."Ship-to City" := Rec."Sell-to City";

        end;
        // FIN ANI Le 07-04-2016
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Sell-to County", false, false)]
    local procedure T36_OnAfterValidateEventSelltoCounty(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Sell-to County") then
            exit;
        // AD Le 05-01-2015 => 7FONS
        // ANI Le 07-04-2016 => ajout test VPC
        if Rec."Nature Commande" = Rec."Nature Commande"::"V.P.C." then begin
            Rec.Validate("Bill-to County", Rec."Sell-to County");
            if (Rec."Ship-to Code" = '') and (Rec."Ship-to County" = xRec."Sell-to County") then
                Rec.Validate("Ship-to County", Rec."Sell-to County");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnValidateShippingAgentCodeOnBeforeUpdateLines, '', false, false)]
    local procedure T36_OnValidateShippingAgentCodeOnBeforeUpdateLines(var SalesHeader: Record "Sales Header"; CallingFieldNo: Integer; HideValidationDialog: Boolean)
    begin
        // AD Le 04-11-2014 => SAVEBAG -> Pour ne pas poser la question lors du changement de transporteur
        CallingFieldNo := 0;
        // FIN AD Le 04-11-2014
        SalesHeader.GestPrestationParDefaut();// AD Le 04-11-2016 => FE20161003
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Campaign No.", false, false)]
    local procedure T36_OnAfterValidateEventCampaignNo(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo("Campaign No.") then
            exit;
        Rec.AjouterLignePort(); // AD Le 12-07-2016 => Demande de fralexis, branch‚ sur le code campagne
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeUpdateShipToAddress, '', false, false)]
    local procedure T36_OnBeforeUpdateShipToAddress(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean; CurrFieldNo: Integer)
    var
        BankCompanyDefault: Codeunit "Banque Société Par Défaut";
    begin
        if CurrFieldNo <> SalesHeader.FieldNo("Responsibility Center") then
            exit;
        // AD Le 22-11-2013 => ESKVN1.0 -> Banque soci‚t‚ par d‚faut
        SalesHeader.Validate("Company Bank Account Code", BankCompanyDefault.GetBank('', SalesHeader."Responsibility Center"));
        // FIN AD Le 22-11-2013
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, "Requested Delivery Date", false, false)]
    local procedure T36_OnAfterValidateEventRequestedDeliveryDate(var Rec: Record "Sales Header"; var xRec: Record "Sales Header"; CurrFieldNo: Integer)
    var
        // CalChange: Record "Customized Calendar Change";
        CalendarMgmt: Codeunit "Calendar Management";
        CalChange: array[2] of Record "Customized Calendar Change";
    begin
        if CurrFieldNo <> Rec.FieldNo("Requested Delivery Date") then
            exit;
        // AD Le 01-02-2016 => SIDAMO -> FE20150805
        CalChange[1]."Source Type" := CalChange[1]."Source Type"::Company;
        CalChange[1]."Source Code" := '';
        CalChange[1]."Additional Source Code" := '';

        // Initialiser le deuxième calendrier (Shipping Agent)
        CalChange[2]."Source Type" := CalChange[2]."Source Type"::"Shipping Agent";
        CalChange[2]."Source Code" := Rec."Shipping Agent Code";
        CalChange[2]."Additional Source Code" := Rec."Shipping Agent Service Code";

        Rec.Validate(
          "Date départ",
        CalendarMgmt.CalcDateBOC2(
            Format(Rec."Shipping Time"),
            Rec."Requested Delivery Date",
            CalChange,
            true));

        // AD Le 11-07-2016 =>
        Rec.Validate("Imperative Delivery Date", Rec."Requested Delivery Date");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeValidateShippingAgentServiceCode, '', false, false)]
    local procedure T36_OnBeforeValidateShippingAgentServiceCode(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
        IsHandled := true;

        SalesHeader.TestStatusOpen();
        SalesHeader.GetShippingTime(SalesHeader.FieldNo("Shipping Agent Service Code"));
        // AD Le 04-11-2014 => SAVEBAG -> Pour ne pas poser la question lors du changement de transporteur
        // SalesHeader.UpdateSalesLinesByFieldNo(SalesHeader.FieldNo("Shipping Agent Service Code"), CurrFieldNo <> 0);
        SalesHeader.UpdateSalesLines(SalesHeader.FIELDCAPTION("Shipping Agent Service Code"), false);
        // FIN AD Le 04-11-2014
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeInitPostingDescription, '', false, false)]
    local procedure T36_OnBeforeInitPostingDescription(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
        IsHandled := true;
        SalesHeader."Posting Description" := Format(SalesHeader."Document Type") + ' ' + SalesHeader."No.";
        // AD Le 27-10-2015 => Modification du lib‚ll‚ comptable
        if SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" then
            SalesHeader."Posting Description" := 'A.' + ' ' + SalesHeader."Sell-to Customer Name"
        else
            SalesHeader."Posting Description" := 'F.' + ' ' + SalesHeader."Ship-to Name";
        // FIN AD Le 27-10-2015 =>
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterInitRecord, '', false, false)]
    local procedure T36_OnAfterInitRecord(var SalesHeader: Record "Sales Header")
    var
        CompanyInfo: Record "Company Information";
        LLocation: Record Location;
        // CalChange: Record "Customized Calendar Change";
        CalendarMgmt: Codeunit "Calendar Management";
        CalChange: array[2] of Record "Customized Calendar Change";
    begin
        // AD Le 06-08-2015
        if SalesHeader.GETFILTER("Nature Commande") = '' then
            case SalesHeader."Document Type" of
                SalesHeader."Document Type"::Invoice:
                    SalesHeader.Validate("Nature Commande", SalesHeader."Nature Commande"::"V.P.C.");
                else
                    SalesHeader.Validate("Nature Commande", SalesHeader."Nature Commande"::Détaillant);
            end;

        // AD Le 12-10-2015 => SIDAMO -> FE20150805
        CompanyInfo.Get();
        SalesHeader."Shipping Time" := CompanyInfo."Default Shipping Time";
        LLocation.Get(SalesHeader."Location Code");


        if Format(LLocation."Outbound Whse. Handling Time") <> '' then begin
            CalChange[1]."Source Type" := CalChange[1]."Source Type"::Location;
            CalChange[1]."Source Code" := SalesHeader."Location Code";
            CalChange[1]."Additional Source Code" := '';

            CalChange[2]."Source Type" := CalChange[2]."Source Type"::"Shipping Agent";
            CalChange[2]."Source Code" := SalesHeader."Shipping Agent Code";
            CalChange[2]."Additional Source Code" := SalesHeader."Shipping Agent Service Code";
            SalesHeader.Validate(
              "Date départ",
              CalendarMgmt.CalcDateBOC(
            Format(LLocation."Outbound Whse. Handling Time"),
            WORKDATE(),
            CalChange,
            false))
        end
        else begin
            CalChange[1]."Source Type" := CalChange[1]."Source Type"::Location;
            CalChange[1]."Source Code" := SalesHeader."Location Code";

            CalChange[2]."Source Type" := CalChange[2]."Source Type"::"Shipping Agent";
            CalChange[2]."Source Code" := SalesHeader."Shipping Agent Code";
            CalChange[2]."Additional Source Code" := SalesHeader."Shipping Agent Service Code";

            SalesHeader.Validate(
         "Date départ",
         CalendarMgmt.CalcDateBOC(
             Format(Format('')),
             WORKDATE(),
             CalChange,
             false));

        end;
        // FIN AD Le 12-10-2015
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSalesLineInsert, '', false, false)]
    local procedure T36_OnBeforeSalesLineInsert(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary; SalesHeader: Record "Sales Header")
    begin
        // ESKVN 1.0 => EDI -> Conservation des Infos !
        SalesLine."EDI Document Line" := TempSalesLine."EDI Document Line";
        SalesLine."EDI Line No." := TempSalesLine."EDI Line No.";
        SalesLine."EDI Document No." := TempSalesLine."EDI Document No.";
        SalesLine."EDI Quantity" := TempSalesLine."EDI Quantity";
        SalesLine."EDI Net Price" := TempSalesLine."EDI Net Price";
        // FIN ESKVN 1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnUpdateSalesLineByChangedFieldName, '', false, false)]
    local procedure T36_OnUpdateSalesLineByChangedFieldName(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; ChangedFieldName: Text[100]; ChangedFieldNo: Integer; xSalesHeader: Record "Sales Header")
    begin
        // ESKVN1.0 => R‚cupŠre le montant de commission  du vendeur associ‚
        if ChangedFieldNo = SalesHeader.FieldNo("Sell-to Customer No.") then //FIELDCAPTION("Salesperson Code") : AD Le 15-09-2015 => 7FONS -> Commission au client
            if SalesLine."No." <> '' then
                SalesLine.Validate("Sales Commission", SalesHeader.GetSalesPersonCommission());
        // ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeGetShippingTime, '', false, false)]
    local procedure T36_OnBeforeGetShippingTime(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header"; var CalledByFieldNo: Integer; var IsHandled: Boolean; CurrentFieldNo: Integer)
    var
        ShippingAgentServices: Record "Shipping Agent Services";
        lCustomer: Record Customer;
        LCompanyInfo: Record "Company Information";
    begin
        IsHandled := true;

        if (CalledByFieldNo <> CurrentFieldNo) and (CurrentFieldNo <> 0) then
            exit;

        ShippingAgentServices.SetLoadFields("Shipping Time");
        if ShippingAgentServices.Get(SalesHeader."Shipping Agent Code", SalesHeader."Shipping Agent Service Code") then
            SalesHeader."Shipping Time" := ShippingAgentServices."Shipping Time"
        else begin
            lCustomer := SalesHeader.GetCust(SalesHeader."Sell-to Customer No.");
            SalesHeader."Shipping Time" := lCustomer."Shipping Time"
        end;
        // AD Le 01-02-2016 => SIDAMO -> FE20150805
        if Format(SalesHeader."Shipping Time") = '' then begin
            LCompanyInfo.Get();
            SalesHeader."Shipping Time" := LCompanyInfo."Default Shipping Time";
        end;
        // FIN AD Le 01-02-2016
        if not (CalledByFieldNo in [SalesHeader.FieldNo("Shipping Agent Code"), SalesHeader.FieldNo("Shipping Agent Service Code")]) then
            SalesHeader.Validate("Shipping Time");
    end;
    //<< Mig T36
    //>> Mig T37

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnCopyFromTempSalesLine, '', false, false)]
    local procedure T37_OnValidateNoOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary; xSalesLine: Record "Sales Line"; CurrentFieldNo: Integer)
    begin
        // AD Le 05-12-2013
        SalesLine."Purchasing Code" := TempSalesLine."Purchasing Code";
        SalesLine."Drop Shipment" := TempSalesLine."Drop Shipment";
        SalesLine."Internal Line Type" := TempSalesLine."Internal Line Type";
        SalesLine."Raccourci Article" := TempSalesLine."Raccourci Article";
        // FIN AD Le 05-12-2013
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeInitHeaderLocactionCode, '', false, false)]
    local procedure T37_OnBeforeInitHeaderLocactionCode(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        lSalesHeader: Record "Sales Header";
    begin
        if not lSalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") then
            lSalesHeader.Init();
        //ESK
        SalesLine."Bill-to Customer No." := lSalesHeader."Bill-to Customer No.";
        SalesLine."invoice Customer No." := lSalesHeader."invoice Customer No.";
        //END
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnCopyFromItemOnAfterCheckInvtPostingSetupInventoryAccount, '', false, false)]
    local procedure T37_OnCopyFromItemOnAfterCheckInvtPostingSetupInventoryAccount(var SalesLine: Record "Sales Line"; Item: Record Item)
    begin
        // AD Le 09-12-2014
        //"Units per Parcel" := Item."Units per Parcel";
        SalesLine."Units per Parcel" := Item."Sales multiple";
        // FIN AD Le 09-12-2014
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnAfterUpdateUnitPrice, '', false, false)]
    local procedure T37_OnValidateNoOnAfterUpdateUnitPrice(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine.ValidateNo();  // ESKVN 1,0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeCheckShipmentDateBeforeWorkDate, '', false, false)]
    local procedure T37_OnBeforeCheckShipmentDateBeforeWorkDate(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; var HasBeenShown: Boolean; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateQuantityOnBeforeCheckAssocPurchOrder, '', false, false)]
    local procedure T37_OnValidateQuantityOnBeforeCheckAssocPurchOrder(var SalesLine: Record "Sales Line"; CurrentFieldNo: Integer)
    var
        lSalesHeader: Record "Sales Header";
        lItem: Record Item;
        "QteProposée": Decimal;
        ESKVN000: Label 'La quantité saisie n''est pas un multiple du conditionnement (%1). Voulez vous ajuster à %2.';
    begin
        lSalesHeader := SalesLine.GetSalesHeader();
        // ESKVN1.0 => Verif du multiple de vente avec ajustement si besoin (si le message doit bloquant mettre dans le validateQte)
        if (SalesLine.Type = SalesLine.Type::Item) and (not SalesLine.GetHideValidationDialog()) and
        (lSalesHeader."Nature Commande" <> lSalesHeader."Nature Commande"::"V.P.C.") then begin
            lItem := SalesLine.GetItem();
            if (lItem."Sales multiple" <> 0) and (SalesLine.Quantity <> 0) then
                if (SalesLine.Quantity mod lItem."Sales multiple") <> 0 then begin
                    QteProposée := Round(SalesLine.Quantity, lItem."Sales multiple", '>');
                    if Confirm(ESKVN000, false, lItem."Sales multiple", QteProposée) then
                        SalesLine.Quantity := QteProposée;
                end;
        end;
        // FIN ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateQuantityOnBeforeSalesLineVerifyChange, '', false, false)]
    local procedure T37_OnValidateQuantityOnBeforeSalesLineVerifyChange(var SalesLine: Record "Sales Line"; StatusCheckSuspended: Boolean; var IsHandled: Boolean)
    begin
        //FBR Le 16-09-2013 => Gestion des reliquats
        IsHandled := SalesLine.GetShortClose();
        //FIN FBR Le 16-09-2013
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Unit Cost (LCY)", false, false)]
    local procedure T37_OnAfterValidateEventUnitCostLCY(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        // ESKVN1.0 => Gestion des prix/Remise ESKAPE
        Rec.Validate("Unit Price");
        // FIN ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateLineDiscountPercentOnBeforeUpdateAmounts, '', false, false)]
    local procedure T37_OnValidateLineDiscountPercentOnBeforeUpdateAmounts(var SalesLine: Record "Sales Line"; CurrFieldNo: Integer)
    var
        lSalesHeader: Record "Sales Header";
        lCurrency: Record Currency;
    begin
        if CurrFieldNo <> SalesLine.FieldNo("Line Discount %") then
            exit;
        if not lSalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") then
            exit;
        lCurrency.Get(lSalesHeader."Currency Code");
        // ESKVN1.0 => Gestion des prix/Remise ESKAPE
        if (SalesLine.Type <> SalesLine.Type::"G/L Account") then
            SalesLine."Line Discount Amount" :=
            (Round(SalesLine."Unit Price", lCurrency."Unit-Amount Rounding Precision") * SalesLine.Quantity -
            Round(SalesLine."Unit Price" - (SalesLine."Unit Price" * SalesLine."Line Discount %") / 100, lCurrency."Unit-Amount Rounding Precision") * SalesLine.Quantity);
        // FIN ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure T37_OnAfterValidateEventVariantCode(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        Rec.ValidateVarianteCode(); // ESKVN 1,0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterAssignItemUOM, '', false, false)]
    local procedure T37_OnAfterAssignItemUOM(var SalesLine: Record "Sales Line"; Item: Record Item; CurrentFieldNo: Integer; xSalesLine: Record "Sales Line")
    begin
        // AD Le 09-12-2014
        //"Units per Parcel" := ROUND(Item."Units per Parcel" / "Qty. per Unit of Measure",0.00001);
        SalesLine."Units per Parcel" := Round(Item."Sales multiple" / SalesLine."Qty. per Unit of Measure", 0.00001);
        // FIN AD Le 09-12-2014
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnUpdateAmountsOnBeforeCheckLineAmount, '', false, false)]
    local procedure T37_OnUpdateAmountsOnBeforeCheckLineAmount(var IsHandled: Boolean; var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    var
        lSalesHeader: Record "Sales Header";
        lCurrency: Record Currency;
    begin
        if not lSalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") then
            exit;
        lCurrency.Get(lSalesHeader."Currency Code");
        // ESKVN1.0 => Gestion des prix/Remise ESKAPE
        if SalesLine."Line Discount %" <> 0 then
            SalesLine."Net Unit Price" := Round(SalesLine."Unit Price" - (SalesLine."Unit Price" * SalesLine."Line Discount %") / 100,
            lCurrency."Unit-Amount Rounding Precision")
        else
            SalesLine."Net Unit Price" := Round(SalesLine."Unit Price", lCurrency."Unit-Amount Rounding Precision");
        // FIN ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeValidateUnitCostLCYOnGetUnitCost, '', false, false)]
    local procedure T37_OnBeforeValidateUnitCostLCYOnGetUnitCost(var IsHandled: Boolean; var SalesLine: Record "Sales Line"; Item: Record Item)
    var
        lSKU: Record "Stockkeeping Unit";
    begin
        IsHandled := true;
        // AD Le 27-01-2015 => SAVEBAG -> Si cout standard, on prend dans la fiche article
        // if GetSKU() then // Code D'origine
        if SalesLine.GetSKU(lSKU) and (Item."Costing Method" <> Item."Costing Method"::Standard) then
            SalesLine.Validate("Unit Cost (LCY)", lSKU."Unit Cost" * SalesLine."Qty. per Unit of Measure")
        else
            SalesLine.Validate("Unit Cost (LCY)", Item."Unit Cost" * SalesLine."Qty. per Unit of Measure");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeIsAsmToOrderRequired, '', false, false)]
    local procedure T37_OnBeforeIsAsmToOrderRequired(SalesLine: Record "Sales Line"; var Result: Boolean; var IsHandled: Boolean)
    var
        lItem: Record Item;
    begin
        IsHandled := true;
        if (SalesLine.Type <> SalesLine.Type::Item) or (SalesLine."No." = '') then
            Result := false;
        SalesLine.GetItem(lItem);
        // AD Le 09-02-2015 => SAVEBAG => Pour simplifier le param‚trage des utilisateurs
        // if SalesLine.GetSKU() then
        // exit(SKU."Assembly Policy" = SKU."Assembly Policy"::"Assemble-to-Order");
        Result := lItem."Assembly Policy" = lItem."Assembly Policy"::"Assemble-to-Order";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterInitType, '', false, false)]
    local procedure T37_OnAfterInitType(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
        SalesLine.Type := SalesLine.Type::Item; // AD Le 22-12-2015
    end;
    //<< Mig T37
    //>> Mig T38
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterValidateEvent, "Buy-from Vendor No.", false, false)]
    local procedure T38_OnAfterValidateEventBuyfromVendorNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        //FBR Le 19-10-2013 => Gestion NAViN‚goce
        Rec."ValidateBuy-fromVendorNo."();
        //FIN FBR Le 19-10-2013
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterInitRecord, '', false, false)]
    local procedure T38_OnAfterInitRecord(var PurchHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.Get();
        // AD Le 27-11-2014 => Savebag
        PurchHeader.Validate("Transport Method", PurchSetup."Default Transport Method");
        PurchHeader."Assigned User ID" := UserId();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnUpdatePurchLinesByFieldNoOnAfterCalcShouldConfirmReservationDateConflict, '', false, false)]
    local procedure T38_OnUpdatePurchLinesByFieldNoOnAfterCalcShouldConfirmReservationDateConflict(var PurchaseHeader: Record "Purchase Header"; ChangedFieldNo: Integer; var ShouldConfirmReservationDateConflict: Boolean)
    begin
        // ESKVN 1.0 => Gestion des dates pour les achats ASIE
        ShouldConfirmReservationDateConflict := (ShouldConfirmReservationDateConflict) or
                                                    (ChangedFieldNo in [
                                                    PurchaseHeader.FieldNo("Date de départ estimée (ETD)"),
                                                    PurchaseHeader.FieldNo("Date d'arrivée estimée (ETA)"),
                                                    PurchaseHeader.FieldNo("Date de départ Réelle"),
                                                    PurchaseHeader.FieldNo("Date d'arrivée Réelle"),
                                                    PurchaseHeader.FieldNo("Heure réception"),
                                                    PurchaseHeader.FieldNo("Nom du bateau / Camion"),
                                                    PurchaseHeader.FieldNo("Port livraison"),
                                                    PurchaseHeader.FieldNo("No Container"),
                                                    PurchaseHeader.FieldNo("No Plomb"),
                                                    PurchaseHeader.FieldNo("Code Transitaire")]);
        // FIN ESKVN 1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnUpdatePurchLinesByChangedFieldName, '', false, false)]
    local procedure T38_OnUpdatePurchLinesByChangedFieldName(PurchHeader: Record "Purchase Header"; var PurchLine: Record "Purchase Line"; ChangedFieldName: Text[100]; ChangedFieldNo: Integer; xPurchaseHeader: Record "Purchase Header")
    begin
        // ESKVN 1.0 => Gestion des dates pour les achats ASIE
        case ChangedFieldNo of
            PurchHeader.FieldNo("Date de départ estimée (ETD)"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Date de dépat estimée (ETD)", PurchHeader."Date de départ estimée (ETD)");

            PurchHeader.FieldNo("Date d'arrivée estimée (ETA)"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Date d'arrivée estimée (ETA)", PurchHeader."Date d'arrivée estimée (ETA)");

            PurchHeader.FieldNo("Date de départ Réelle"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Date de départ Réelle", PurchHeader."Date de départ Réelle");

            PurchHeader.FieldNo("Date d'arrivée Réelle"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Date d'arrivée Réelle", PurchHeader."Date d'arrivée Réelle");

            PurchHeader.FieldNo("Heure réception"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Heure réception", PurchHeader."Heure réception");

            PurchHeader.FieldNo("Nom du bateau / Camion"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Nom du bateau / Camion", PurchHeader."Nom du bateau / Camion");

            PurchHeader.FieldNo("Port livraison"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Port livraison", PurchHeader."Port livraison");

            PurchHeader.FieldNo("No Container"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("No Container", PurchHeader."No Container");

            PurchHeader.FieldNo("No Plomb"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("No Plomb", PurchHeader."No Plomb");

            PurchHeader.FieldNo("Code Transitaire"):
                IF (PurchLine."No." <> '') THEN
                    PurchLine.VALIDATE("Code Transitaire", PurchHeader."Code Transitaire");
        end;
        // FIN ESKVN 1.0
    end;
    //<< Mig T38
    //>> Mig T39
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterInsertEvent, '', false, false)]
    local procedure T39_OnAfterInsertEvent(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        lPurchaseHeader: Record "Purchase Header";
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        lPurchaseHeader := Rec.GetPurchHeader();
        //FBR Le 19-10-2013 =>Gestion des fournisseurs senssible
        Rec."Vendor MArked" := lPurchaseHeader."Vendor Marked";
        //FIN FBR Le 19-10-2013
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnCopyFromItemOnAfterGetItemTranslation, '', false, false)]
    local procedure T39_OnCopyFromItemOnAfterGetItemTranslation(var PurchaseLine: Record "Purchase Line"; var Item: Record Item)
    begin
        // AD Le 09-12-2014 =>
        // "Units per Parcel" := Item."Units per Parcel";
        PurchaseLine."Units per Parcel" := Item."Purch. Multiple";
        // FIN AD Le 09-12-2014
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateNoPurchaseLine, '', false, false)]
    local procedure T39_OnAfterValidateNoPurchaseLine(var PurchaseLine: Record "Purchase Line"; var xPurchaseLine: Record "Purchase Line"; var TempPurchaseLine: Record "Purchase Line" temporary; PurchaseHeader: Record "Purchase Header")
    begin
        PurchaseLine.ValidateNo(); // ESKVN 1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateQuantityOnBeforeDropShptCheck, '', false, false)]
    local procedure T39_OnValidateQuantityOnBeforeDropShptCheck(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        lItem: Record Item;
        "QteProposée": Decimal;
        ESKVN000: Label 'La quantité saisie n''est pas un multiple du conditionnement (%1). Voulez vous ajuster à %2.';
    begin
        // ESKVN1.0 => Verif du multiple d'achat avec ajustement si besoin (si le message doit bloquant mettre dans le validateQte)
        if (PurchaseLine.Type = PurchaseLine.Type::Item) and (not PurchaseLine.GetHideValidationDialog()) then begin
            lItem := PurchaseLine.GetItem();
            if not PurchaseLine.getShortCloseLine() then
                if (lItem."Purch. Multiple" <> 0) and (PurchaseLine.Quantity <> 0) then
                    if (PurchaseLine.Quantity mod lItem."Purch. Multiple") <> 0 then begin
                        QteProposée := Round(PurchaseLine.Quantity, lItem."Purch. Multiple", '>');
                        if Confirm(ESKVN000, false, lItem."Purch. Multiple", QteProposée) then
                            PurchaseLine.Quantity := QteProposée;
                    end;
        end;
        // FIN ESKVN1.0
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateQuantityOnBeforePurchaseLineVerifyChange, '', false, false)]
    local procedure T39_OnValidateQuantityOnBeforePurchaseLineVerifyChange(var PurchaseLine: Record "Purchase Line"; StatusCheckSuspended: Boolean; var IsHandled: Boolean; var xPurchaseLine: Record "Purchase Line")
    begin
        IsHandled := PurchaseLine.GetShortCloseLine();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeUpdateLineDiscPct, '', false, false)]
    local procedure T39_OnBeforeUpdateLineDiscPct(var PurchaseLine: Record "Purchase Line"; Currency: Record Currency; var IsHandled: Boolean; CurrentFiledNo: Integer)
    var
        LineDiscountPct: Decimal;
        LineDiscountPctErr: Label 'The value in the Line Discount % field must be between 0 and 100.';
    begin
        if CurrentFiledNo <> PurchaseLine.FieldNo("Line Discount Amount") then
            exit;

        IsHandled := true;

        if Round(PurchaseLine.Quantity * PurchaseLine."Direct Unit Cost", Currency."Amount Rounding Precision") <> 0 then begin
            LineDiscountPct := Round(
                PurchaseLine."Line Discount Amount" / Round(PurchaseLine.Quantity * PurchaseLine."Direct Unit Cost", Currency."Amount Rounding Precision") * 100,
                0.00001);
            //FBRUN REMISE A 0 des remise
            PurchaseLine."Line Discount 1 %" := PurchaseLine."Line Discount %";
            PurchaseLine."Line Discount 2 %" := 0;
            PurchaseLine."Line Discount 3 %" := 0;
            //FIN FBRUN
            if not (LineDiscountPct in [0 .. 100]) then
                Error(LineDiscountPctErr);
            PurchaseLine."Line Discount %" := LineDiscountPct;
        end else
            PurchaseLine."Line Discount %" := 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnValidateLineAmountOnAfterCalcMaxLineAmount, '', false, false)]
    local procedure T39_OnValidateLineAmountOnAfterCalcMaxLineAmount(var PurchaseLine: Record "Purchase Line"; var MaxLineAmount: Decimal; var Currency: Record Currency)
    begin
        //FBRUN REMISE A 0 des remise
        PurchaseLine."Line Discount 1 %" := 0;
        PurchaseLine."Line Discount 2 %" := 0;
        PurchaseLine."Line Discount 3 %" := 0;
        //FIN FBRUN
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeAssignFieldsForQtyPerUOM, '', false, false)]
    local procedure T39_OnBeforeAssignFieldsForQtyPerUOM(var PurchaseLine: Record "Purchase Line"; Item: Record Item; FieldNo: Integer; var IsHandled: Boolean; xPurchaseLine: Record "Purchase Line")
    var
        UOMMgt: Codeunit "Unit of Measure Management";
    begin
        IsHandled := true;

        PurchaseLine."Qty. per Unit of Measure" := UOMMgt.GetQtyPerUnitOfMeasure(Item, PurchaseLine."Unit of Measure Code");
        PurchaseLine."Gross Weight" := Item."Gross Weight" * PurchaseLine."Qty. per Unit of Measure";
        PurchaseLine."Net Weight" := Item."Net Weight" * PurchaseLine."Qty. per Unit of Measure";
        PurchaseLine."Unit Volume" := Item."Unit Volume" * PurchaseLine."Qty. per Unit of Measure";
        // AD Le 09-12-2014 =>
        // PurchaseLine."Units per Parcel" := Round(Item."Units per Parcel" / PurchaseLine."Qty. per Unit of Measure", UOMMgt.QtyRndPrecision());
        PurchaseLine."Units per Parcel" := Round(Item."Purch. Multiple" / PurchaseLine."Qty. per Unit of Measure", UOMMgt.QtyRndPrecision());
        // FIN AD Le 09-12-2014
        PurchaseLine."Qty. Rounding Precision" := UOMMgt.GetQtyRoundingPrecision(Item, PurchaseLine."Unit of Measure Code");
        PurchaseLine."Qty. Rounding Precision (Base)" := UOMMgt.GetQtyRoundingPrecision(Item, Item."Base Unit of Measure");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeValidateRequestedReceiptDate, '', false, false)]
    local procedure T39_OnBeforeValidateRequestedReceiptDate(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var CustomCalendarChange: array[2] of Record "Customized Calendar Change"; CurrFieldNo: Integer; var IsHandled: Boolean)
    var
        Text023: Label 'You cannot change the %1 when the %2 has been filled in.';
    begin
        IsHandled := true;

        if (CurrFieldNo <> 0) and
           (PurchaseLine."Promised Receipt Date" <> 0D)
        then
            Error(
              Text023,
              PurchaseLine.FieldCaption("Requested Receipt Date"),
              PurchaseLine.FieldCaption("Promised Receipt Date"));

        // AD Le 03-12-2014 => ESKVN
        /* CODE D'ORIGINE
        if "Requested Receipt Date" <> 0D then begin
            CustomCalendarChange[1].SetSource(CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '', '');
            CustomCalendarChange[2].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
            UpdateOrderDateFromRequestedReceiptDate(CustomCalendarChange);
        end else
            if "Requested Receipt Date" <> xRec."Requested Receipt Date" then
                GetUpdateBasicDates();
        */
        if not (PurchaseLine."Requested Receipt Date" <> 0D) then
            if PurchaseLine."Requested Receipt Date" <> xPurchaseLine."Requested Receipt Date" then
                PurchaseLine.GetUpdateBasicDates();
        PurchaseLine."Expected Receipt Date" := PurchaseLine."Requested Receipt Date";
        // AD Le 03-12-2014 => ESKVN
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterShowItemChargeAssgnt, '', false, false)]
    local procedure T39_OnAfterShowItemChargeAssgnt(var PurchaseLine: Record "Purchase Line"; var ItemChargeAssgnmtPurch: Record "Item Charge Assignment (Purch)"; var ItemChargeAssignmentPurchPage: Page "Item Charge Assignment (Purch)")
    begin
        // MCO Le 23-12-2014 => SAVEBAG -> Copie l'affectation des frais sur toutes les autres lignes de frais annexe
        PurchaseLine.SuggestCopyAssignement();
        // FIN MCO Le 23-12-2014 => SAVEBAG -> Copie l'affectation des frais sur toutes les autres lignes de frais annexe
    end;
    //<< Mig T39
    //>> Mig T81
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnBeforeCheckConfirmDifferentCustomerAndBillToCustomer, '', false, false)]
    local procedure T81_OnBeforeCheckConfirmDifferentCustomerAndBillToCustomer(var GenJorunalLine: Record "Gen. Journal Line"; Customer: Record Customer; CallingFieldNo: Integer; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnBeforeCheckConfirmDifferentVendorAndPayToVendor, '', false, false)]
    local procedure T81_OnBeforeCheckConfirmDifferentVendorAndPayToVendor(var GenJorunalLine: Record "Gen. Journal Line"; Vendor: Record Vendor; CallingFieldNo: Integer; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;
    //<< Mig T81
    //>> Mig T110
    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Header", OnBeforePrintRecords, '', false, false)]
    local procedure T110_OnBeforePrintRecords(var SalesShipmentHeader: Record "Sales Shipment Header"; ShowDialog: Boolean; var IsHandled: Boolean)
    var
        lSalesShipmentHeader: Record "Sales Shipment Header";
        ReportSelection: Record "Report Selections";
    begin
        IsHandled := true;
        // AD Le 05-01-2016 =>
        lSalesShipmentHeader.Copy(SalesShipmentHeader);
        lSalesShipmentHeader.FindFirst();
        if lSalesShipmentHeader."Nature Commande" = lSalesShipmentHeader."Nature Commande"::"V.P.C." then
            Report.RunModal(Report::"Sales - Shipment", ShowDialog, false, lSalesShipmentHeader)
        else
            // FIN AD Le 05-01-2016
            ReportSelection.PrintWithDialogForCust(
                ReportSelection.Usage::"S.Shipment", lSalesShipmentHeader, ShowDialog, lSalesShipmentHeader.FieldNo("Bill-to Customer No."));
    end;

    //<< Mig T110
    //>> Mig T111
    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", OnBeforeInsertInvLineFromShptLineBeforeInsertTextLine, '', false, false)]
    local procedure T111_OnBeforeInsertInvLineFromShptLineBeforeInsertTextLine(var SalesShptLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var NextLineNo: Integer; var Handled: Boolean; TempSalesLine: Record "Sales Line" temporary; SalesInvHeader: Record "Sales Header")
    var
        TranslationHelper: Codeunit "Translation Helper";
        ESK001: Label 'N° expédition %1 du %2';
    begin
        // AD Le 27-01-2015
        // SalesLine.Description := STRSUBSTNO(Text000,"Document No."); CODE D'ORIGINE
        TranslationHelper.SetGlobalLanguageByCode(SalesInvHeader."Language Code");
        SalesLine.Description := StrSubstNo(ESK001, SalesShptLine."Document No.", SalesShptLine."Posting Date");
        TranslationHelper.RestoreGlobalLanguage();
        // FIN AD Le 27-01-2015
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", OnInsertInvLineFromShptLineOnBeforeAssigneSalesLine, '', false, false)]
    local procedure T111_OnInsertInvLineFromShptLineOnBeforeAssigneSalesLine(var SalesShipmentLine: Record "Sales Shipment Line"; SalesHeaderInv: Record "Sales Header"; SalesHeaderOrder: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesOrderLine: Record "Sales Line"; Currency: Record Currency)
    var
        lSingleInstance: Codeunit "Single Instance";
    begin
        lSingleInstance.T111_SetParameters(SalesOrderLine, SalesHeaderInv, Currency, SalesHeaderOrder);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", OnAfterClearSalesLineValues, '', false, false)]
    local procedure T111_OnAfterClearSalesLineValues(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line")
    var
        SalesOrderLine: Record "Sales Line";
        SalesInvHeader: Record "Sales Header";
        SalesOrderHeader: Record "Sales Header";
        Currency: Record Currency;
        lSingleInstance: Codeunit "Single Instance";
        ExtTextLine: Boolean;
    begin
        ExtTextLine := (SalesShipmentLine.Type = SalesShipmentLine.Type::" ") and (SalesShipmentLine."Attached to Line No." <> 0) and (SalesShipmentLine.Quantity = 0);
        //FBR Le 06-09-2013 => Gestion frais supl‚mentaire
        if (not ExtTextLine) and (SalesLine.Type <> SalesLine.Type::" ") then
            exit;
        //nouveau code
        if (not ExtTextLine or (SalesLine."Internal Line Type" = SalesLine."Internal Line Type"::Fee))
          and (SalesLine.Type <> SalesLine.Type::" ") then begin
            //FIN FBR Le 06-09-2013
            SalesLine.SetHideValidationDialog(true); // AD Le 27-01-2015
            if SalesLine."Deferral Code" <> '' then
                SalesLine.Validate("Deferral Code");
            SalesLine.Validate(Quantity, SalesShipmentLine.Quantity - SalesShipmentLine."Quantity Invoiced");
            SalesLine.SetHideValidationDialog(false); // AD Le 27-01-2015
            SalesShipmentLine.CalcBaseQuantities(SalesLine, SalesShipmentLine."Quantity (Base)" / SalesShipmentLine.Quantity);

            lSingleInstance.T111_GetParameters(SalesOrderLine, SalesInvHeader, Currency, SalesOrderHeader);
            SalesLine.Validate("Unit Price", SalesOrderLine."Unit Price");
            SalesLine."Allow Line Disc." := SalesOrderLine."Allow Line Disc.";
            SalesLine."Allow Invoice Disc." := SalesOrderLine."Allow Invoice Disc.";
            SalesOrderLine.Validate("Line Discount Amount",
              Round(
                SalesOrderLine."Line Discount Amount" * SalesLine.Quantity / SalesOrderLine.Quantity,
                Currency."Amount Rounding Precision"));
            if SalesInvHeader."Prices Including VAT" then begin
                if not SalesOrderHeader."Prices Including VAT" then
                    SalesOrderLine."Line Discount Amount" :=
                      Round(
                        SalesOrderLine."Line Discount Amount" *
                        (1 + SalesOrderLine."VAT %" / 100), Currency."Amount Rounding Precision");
            end else
                if SalesOrderHeader."Prices Including VAT" then
                    SalesOrderLine."Line Discount Amount" :=
                      Round(
                        SalesOrderLine."Line Discount Amount" /
                        (1 + SalesOrderLine."VAT %" / 100), Currency."Amount Rounding Precision");
            SalesLine.Validate("Line Discount Amount", SalesOrderLine."Line Discount Amount");
            SalesLine."Line Discount %" := SalesOrderLine."Line Discount %";
            //FBR Le 14-11-2013 => Remise supl‚mentaire
            SalesLine."Line Discount 1 %" := SalesOrderLine."Line Discount 1 %";
            SalesLine."Line Discount 2 %" := SalesOrderLine."Line Discount 2 %";
            SalesLine."Line Discount 3 %" := SalesOrderLine."Line Discount 3 %";
            // SalesLine.validate("Net Unit Price", SalesOrderLine."Net Unit Price");
            //FIN FBR Le 14-11-2013
            SalesLine.UpdatePrePaymentAmounts();

            if SalesOrderLine.Quantity = 0 then
                SalesLine.Validate("Inv. Discount Amount", 0)
            else begin
                if not SalesLine."Allow Invoice Disc." then
                    if SalesLine."VAT Calculation Type" <> SalesLine."VAT Calculation Type"::"Full VAT" then
                        SalesLine."Allow Invoice Disc." := SalesOrderLine."Allow Invoice Disc.";
                if SalesLine."Allow Invoice Disc." then
                    SalesLine.Validate(
                      "Inv. Discount Amount",
                      Round(
                        SalesOrderLine."Inv. Discount Amount" * SalesLine.Quantity / SalesOrderLine.Quantity,
                        Currency."Amount Rounding Precision"))
                else
                    SalesLine.Validate("Inv. Discount Amount", 0);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", OnInsertInvLineFromShptLineOnAfterUpdatePrepaymentsAmounts, '', false, false)]
    local procedure T111_OnInsertInvLineFromShptLineOnAfterUpdatePrepaymentsAmounts(var SalesLine: Record "Sales Line"; var SalesOrderLine: Record "Sales Line"; var SalesShipmentLine: Record "Sales Shipment Line")
    begin
        //FBR Le 14-11-2013 => Remise supl‚mentaire
        SalesLine."Line Discount 1 %" := SalesOrderLine."Line Discount 1 %";
        SalesLine."Line Discount 2 %" := SalesOrderLine."Line Discount 2 %";
        SalesLine."Line Discount 3 %" := SalesOrderLine."Line Discount 3 %";
        // SalesLine.validate("Net Unit Price", SalesOrderLine."Net Unit Price");
    end;
    //<< Mig T111
    //>> Mig T121
    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterCopyFromPurchRcptLine, '', false, false)]
    local procedure T121_OnAfterCopyFromPurchRcptLine(var PurchaseLine: Record "Purchase Line"; PurchRcptLine: Record "Purch. Rcpt. Line"; var TempPurchLine: Record "Purchase Line")
    var
        lSingleInstance: Codeunit "Single Instance";
    begin
        lSingleInstance.T121_SetPurchLine(PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnInsertInvLineFromRcptLineOnAfterCalcShouldProcessAsRegularLine, '', false, false)]
    local procedure T121_OnInsertInvLineFromRcptLineOnAfterCalcShouldProcessAsRegularLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; var ShouldProcessAsRegularLine: Boolean)
    var
        lPurchaseLine: Record "Purchase Line";
        lSingleInstance: Codeunit "Single Instance";
        ExtTextLine: Boolean;
    begin
        //FBR Le 06-09-2013 => Gestion frais supl‚mentaire
        //Encien code
        // ShouldProcessAsRegularLine := not ExtTextLine;
        //nouveau code
        lSingleInstance.T121_GetPurchLine(lPurchaseLine);
        ExtTextLine := (PurchRcptLine.Type = PurchRcptLine.Type::" ") and (PurchRcptLine."Attached to Line No." <> 0) and (PurchRcptLine.Quantity = 0);
        ShouldProcessAsRegularLine := (not ExtTextLine or (lPurchaseLine."Internal Line Type" = lPurchaseLine."Internal Line Type"::Fee)) and (lPurchaseLine.Type <> lPurchaseLine.Type::" ");
        //FIN FBR Le 06-09-2013
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnInsertInvLineFromRcptLineOnBeforePurchLineUpdatePrePaymentAmounts, '', false, false)]
    local procedure T121_OnInsertInvLineFromRcptLineOnBeforePurchLineUpdatePrePaymentAmounts(var PurchaseLine: Record "Purchase Line"; PurchOrderLine: Record "Purchase Line")
    begin
        // AD Le 03-12-2013 => Remise supl‚mentaire
        PurchaseLine."Line Discount 1 %" := PurchOrderLine."Line Discount 1 %";
        PurchaseLine."Line Discount 2 %" := PurchOrderLine."Line Discount 2 %";
        PurchaseLine."Line Discount 3 %" := PurchOrderLine."Line Discount 3 %";
        // SalesLine.validate("Net Unit Price", SalesOrderLine."Net Unit Price");
        // FIN AD Le 03-12-2013
    end;
    //<< Mig T121
    //>> Mig T222
    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnBeforeInsertEvent, '', false, false)]
    local procedure T222_OnBeforeInsertEvent(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    var
        LShip: Record "Ship-to Address";
        PostCode: Record "Post Code";
        i: Integer;
        LNoCode: Integer;
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        // AD Le 03-03-2016
        if Rec.Code = '' then begin
            Clear(LShip);
            LShip.SetFilter("Customer No.", Rec."Customer No.");
            // AD Le 17-05-2016
            //IF LShip.FINDLAST() then
            //Code := INCSTR(LShip.Code)
            if LShip.FindFirst() then begin
                repeat
                    if Evaluate(i, LShip.Code) then
                        if i > LNoCode then
                            LNoCode := i;
                until LShip.NEXT() = 0;
                Rec.Code := Format(LNoCode + 1);
            end
            else
                Rec.Code := '1';
        end;
        // FIN AD Le 03-03-2016

        //GB Le 27-10-2016: Forcer pays si correspondance trouv‚e
        Clear(PostCode);
        if PostCode.Get(Rec."Post Code", Rec.City) then
            Rec.Validate("Country/Region Code", PostCode."Country/Region Code");
        //FIN GB Le 27-10-2016

        Rec.TestField(Code);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnAfterInsertEvent, '', false, false)]
    local procedure T222_OnAfterInsertEvent(var Rec: Record "Ship-to Address"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        // AD Le 08-06-2018
        Rec."Date Création" := WorkDate();
        Rec."Heure Création" := Time();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Ship-to Address", OnAfterModifyEvent, '', false, false)]
    local procedure T222_OnAfterModifyEvent(var Rec: Record "Ship-to Address"; var xRec: Record "Ship-to Address"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        Rec."Date Modification" := WorkDate();
        Rec."Heure Modification" := Time();
    end;
    //<< Mig T222
    //>> Mig T225
    [EventSubscriber(ObjectType::Table, Database::"Post Code", OnValidateCityOnAfterSelectPostCode, '', false, false)]
    local procedure T225_OnValidateCityOnAfterSelectPostCode(var PostCodeRec: Record "Post Code"; var CityTxt: Text[30]; var PostCode: Code[20]; var CountyTxt: Text[30]; var CountryCode: Code[10]; UseDialog: Boolean)
    begin
        CountyTxt := '';  //AD Le 04-03-2016 => Pas a l'abbaye car conuty = adresse3
    end;

    [EventSubscriber(ObjectType::Table, Database::"Post Code", OnValidatePostCodeOnAfterSelectPostCode, '', false, false)]
    local procedure T225_OnValidatePostCodeOnAfterSelectPostCode(var PostCodeRec: Record "Post Code"; var CityTxt: Text[30]; var PostCode: Code[20]; var CountyTxt: Text[30]; var CountryCode: Code[10]; UseDialog: Boolean)
    begin
        CountyTxt := ''; //AD Le 04-03-2016 => Pas a l'abbaye car conuty = adresse3
    end;
    //<< Mig T225
    //>> Mig T279
    [EventSubscriber(ObjectType::Table, Database::"Extended Text Header", OnBeforeInsertEvent, '', false, false)]
    local procedure T279_OnBeforeInsertEvent(var Rec: Record "Extended Text Header"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        //InitValues
        Rec."Sales Quote" := false;
        Rec."Sales Invoice" := false;
        Rec."Sales Order" := false;
        Rec."Sales Credit Memo" := false;
        Rec."Purchase Quote" := false;
        Rec."Purchase Invoice" := false;
        Rec."Purchase Order" := false;
        Rec."Purchase Credit Memo" := false;
        Rec."Reminder" := false;
        Rec."Finance Charge Memo" := false;
        Rec."Sales Blanket Order" := false;
        Rec."Purchase Blanket Order" := false;
        Rec."Prepmt. Sales Invoice" := false;
        Rec."Prepmt. Sales Credit Memo" := false;
        Rec."Prepmt. Purchase Invoice" := false;
        Rec."Prepmt. Purchase Credit Memo" := false;
        Rec."Service Order" := false;
        Rec."Service Quote" := false;
        Rec."Service Invoice" := false;
        Rec."Service Credit Memo" := false;
        Rec."Sales Return Order" := false;
        Rec."Purchase Return Order" := false;
    end;
    //<< Mig T279
    //>> Mig T295
    [EventSubscriber(ObjectType::Table, Database::"Reminder Header", OnValidateCustomerNoOnAfterAssignCustomerValues, '', false, false)]
    local procedure T295_OnValidateCustomerNoOnAfterAssignCustomerValues(var ReminderHeader: Record "Reminder Header"; Customer: Record Customer)
    var
        CustLedgEntry2: Record "Cust. Ledger Entry";
    begin
        CustLedgEntry2.Reset();
        CustLedgEntry2.SetCurrentKey("Customer No.", "Posting Date");
        CustLedgEntry2.SetRange("Customer No.", ReminderHeader."Customer No.");
        CustLedgEntry2.SetRange("Document Type", CustLedgEntry2."Document Type"::Invoice);
        if CustLedgEntry2.FindLast() then begin
            ReminderHeader."N° de dernière facture" := CustLedgEntry2."Document No.";
            ReminderHeader."date de dernière facture" := CustLedgEntry2."Posting Date";
            CustLedgEntry2.CalcFields(Amount);
            ReminderHeader."Montant de dernière facture" := CustLedgEntry2.Amount;
        end;
    end;
    //<< Mig T295
    //>> Mig T901
    [EventSubscriber(ObjectType::Table, Database::"Assembly Line", OnBeforeCheckItemAvailable, '', false, false)]
    local procedure T901_OnBeforeCheckItemAvailable(var AssemblyLine: Record "Assembly Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    begin
        // AD Le 09-02-2015 => Sinon plante NAV et je sais pas pourquoi
        IsHandled := CalledByFieldNo = 12;
    end;
    //<< Mig T901
    //>> Mig T5404
    [EventSubscriber(ObjectType::Table, Database::"Item Unit of Measure", OnBeforeValidateEvent, Cubage, false, false)]
    local procedure T5404_OnBeforeValidateEventCubage(var Rec: Record "Item Unit of Measure"; var xRec: Record "Item Unit of Measure"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Cubage) then
            exit;
        // ESKVN1.0 -> Mise a jour des infos de la fiche articles
        Rec.ModifArticle();
        // FIN ESKVN1.0 -> Mise a jour des infos de la fiche articles
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Unit of Measure", OnBeforeValidateEvent, Weight, false, false)]
    local procedure T5404_OnBeforeValidateEventWeight(var Rec: Record "Item Unit of Measure"; var xRec: Record "Item Unit of Measure"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Weight) then
            exit;
        // ESKVN1.0 -> Mise a jour des infos de la fiche articles
        Rec.ModifArticle();
        // FIN ESKVN1.0 -> Mise a jour des infos de la fiche articles
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Unit of Measure", OnAfterCalcCubage, '', false, false)]
    local procedure T5404_OnAfterCalcCubage(var ItemUnitOfMeasure: Record "Item Unit of Measure")
    begin
        // ESKVN1.0 -> Mise a jour des infos de la fiche articles
        ItemUnitOfMeasure.Cubage := ItemUnitOfMeasure.Cubage / 1000000;
        ItemUnitOfMeasure.ModifArticle();
        // FIN ESKVN1.0 -> Mise a jour des infos de la fiche articles
    end;
    //<< Mig T5404
    //>> Mig T5405
    [EventSubscriber(ObjectType::Table, Database::"Production Order", OnBeforeAssignItemNo, '', false, false)]
    local procedure T5405_OnBeforeAssignItemNo(var ProdOrder: Record "Production Order"; xProdOrder: Record "Production Order"; var Item: Record Item; CallingFieldNo: Integer)
    begin
        // FBO le 11-09-2017 => FE20170905
        ProdOrder."Recipe version" := Item."Recipe version";
        // FIN FBO le 11-09-2017
    end;
    //<< Mig T5405

    //>> Mig T7317
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Line", OnBeforeValidateQtyToReceive, '', false, false)]
    local procedure T7317_OnBeforeValidateQtyToReceive(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean; CurrentFieldNo: Integer; xWarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        // AdditionalReceiptManagement: Codeunit "Warehouse Receipt Management"; //Ne pas reprendre
        Text60000: Label 'Etes-vous sûr de vouloir réceptionner plus que la quantité commandée?';
    begin
        //FBR Le 10-09-2013 => R‚ceptionn‚ plus que la commande initiale.
        IF ((WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"Purchase Order") OR
        (WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"Inbound Transfer"))
        AND ((WarehouseReceiptLine."Qty. to Receive" + WarehouseReceiptLine."Qty. Received") > WarehouseReceiptLine.Quantity) THEN
            IF CONFIRM(Text60000) THEN BEGIN
                // AdditionalReceiptManagement.AdditionalReceipt(WarehouseReceiptLine); //Ne pas reprendre
                WarehouseReceiptLine."Qty. to Receive" := (WarehouseReceiptLine.Quantity - WarehouseReceiptLine."Qty. Received");
            END ELSE
                WarehouseReceiptLine.VALIDATE("Qty. to Receive", xWarehouseReceiptLine."Qty. to Receive");
        //FIN FBR Le 10-09-2013
    end;
    //<< Mig T7317
    //>> Mig T7320
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Shipment Header", OnDeleteOnBeforeDeleteWarehouseShipmentLines, '', false, false)]
    local procedure T7320_OnDeleteOnBeforeDeleteWarehouseShipmentLines(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; HideValidationDialog: Boolean)
    begin
        // ESKVN1.0 => Mise en pr‚paration de chaque commande en reliquat
        WarehouseShipmentHeader.SetOrdersToPreparate();
        // ESKVN1.0 => Mise en pr‚paration de chaque commande en reliquat
    end;
    //<< Mig T7320
    //>> Mig T10865
    [EventSubscriber(ObjectType::Table, Database::"Payment Header", OnBeforeValidateEvent, "Status No.", false, false)]
    local procedure T10865_OnBeforeValidateEventStatusNo(var Rec: Record "Payment Header"; var xRec: Record "Payment Header"; CurrFieldNo: Integer)
    var
        lSingleInstance: Codeunit "Single Instance";
    begin
        if CurrFieldNo <> Rec.FieldNo("Status No.") then
            exit;
        lSingleInstance.T10865_SetSourceCode(Rec."Source Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Payment Header", OnAfterValidateEvent, "Status No.", false, false)]
    local procedure T10865_OnAfterValidateEventStatusNo(var Rec: Record "Payment Header"; var xRec: Record "Payment Header"; CurrFieldNo: Integer)
    var
        lSingleInstance: Codeunit "Single Instance";
    begin
        if CurrFieldNo <> Rec.FieldNo("Status No.") then
            exit;
        Rec."Source Code" := lSingleInstance.T10865_GetSourceCode();
        lSingleInstance.T10865_SetSourceCode('');
    end;
    //<< Mig T10865
    //>> Mig T99000772
    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnBeforeModifyEvent, '', false, false)]
    local procedure T99000772_OnBeforeModifyEvent(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        Rec.TestStatus();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure T99000772_OnBeforeDeleteEvent(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        if Rec.IsTemporary() then
            exit;
        Rec.TestStatus();// AD Le 22-01-2015 => Demande de Francoise, on ne peut pas modifier les commentaires non plus.*
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnValidateNoOnAfterAssignItemFields, '', false, false)]
    local procedure T99000772_OnValidateNoOnAfterAssignItemFields(var ProductionBOMLine: Record "Production BOM Line"; Item: Record Item; var xProductionBOMLine: Record "Production BOM Line"; CallingFieldNo: Integer)
    begin
        ProductionBOMLine."Description 2" := Item."Descriptif 2"; // AD Le 03-11-2014 => SAVEBAG
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnBeforeValidateRoutingLinkCode, '', false, false)]
    local procedure T99000772_OnBeforeValidateRoutingLinkCode(var ProductionBOMLine: Record "Production BOM Line"; xProductionBOMLine: Record "Production BOM Line"; CallingFieldNo: Integer; var IsHandled: Boolean)
    begin
        IsHandled := true;
        // ANI Le 16-12-2014 => SAVEBAG : retrait TESTFIELD pour ‚dition 99000753
        ProductionBOMLine.TestRoutingLinkCode();
        // Fin ANI Le 16-12-2014
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure T99000772_OnAfterValidateEvent(var Rec: Record "Production BOM Line"; var xRec: Record "Production BOM Line"; CurrFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        if ItemVariant.Get(Rec."No.", Rec."Variant Code") then
            Rec."Description 2" := ItemVariant."Description 2";      // AD Le 03-11-2014 => SAVEBAG
    end;
    //<< Mig T99000772


    //<< Mig PAG5805
    [EventSubscriber(ObjectType::Page, Page::"Item Charge Assignment (Purch)", OnGetReceiptLinesOnActionOnAfterItemChargeAssgntPurchSetFilters, '', false, false)]
    local procedure P5805_OnGetReceiptLinesOnActionOnAfterItemChargeAssgntPurchSetFilters(PurchLine: Record "Purchase Line"; var ItemChargeAssignmentPurch: Record "Item Charge Assignment (Purch)"; var PurchReceiptLines: Record "Purch. Rcpt. Line")
    var
    begin
        // MCO Le 10-12-2014 => ne pas prendre en compte les lignes cl“tur‚es
        PurchReceiptLines.FILTERGROUP(2);
        PurchReceiptLines.SETRANGE(Closed, FALSE);
        PurchReceiptLines.FILTERGROUP(0);
        //  ReceiptLines.SetFilterOnTransitaire(TRUE);
        // FIN MCO Le 10-12-2014
    end;
    //>> Mig PAG5805
    //<< Mig PAG381
    [EventSubscriber(ObjectType::Page, Page::"Apply Bank Acc. Ledger Entries", OnBeforeGetSelectedRecords, '', false, false)]
    local procedure P381_OnBeforeGetSelectedRecords(var TempBankAccountLedgerEntry: Record "Bank Account Ledger Entry" temporary; var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; var IsHandled: Boolean)
    var
        BankAccLedgerEntry: Record "Bank Account Ledger Entry";
    begin
        IsHandled := true;
        // CurrPage.SetSelectionFilter(BankAccountLedgerEntry);
        BankAccLedgerEntry.COPY(BankAccountLedgerEntry);
        BankAccLedgerEntry.SETRANGE(Select, TRUE);
        if BankAccLedgerEntry.FindSet() then
            repeat
                TempBankAccountLedgerEntry := BankAccLedgerEntry;
                TempBankAccountLedgerEntry.Insert();
            until BankAccLedgerEntry.Next() = 0;
    end;
    //>> Mig PAG381
    //<< Mig Pag343
    [EventSubscriber(ObjectType::Page, Page::"Check Credit Limit", OnBeforeSalesHeaderShowWarning, '', false, false)]
    local procedure P343_OnBeforeSalesHeaderShowWarning(sender: Page "Check Credit Limit"; var Customer: Record Customer; var DeltaAmount: Decimal; var IsHandled: Boolean; var Result: Boolean; var SalesHeader: Record "Sales Header")
    var
        SalesSetup: Record "Sales & Receivables Setup";
        Cust3: Record customer;
    begin

        // FBO le 07-06-2017 => FE20170503
        IF Cust3.GET(SalesHeader."Bill-to Customer No.") THEN
            IF Cust3."Alerte Solde échu" = Cust3."Alerte Solde échu"::Non THEN begin
                Result := false;
                IsHandled := true;
            end;
        // FIN FBO le 07-06-2017

    end;

    [EventSubscriber(ObjectType::Page, Page::"Check Credit Limit", OnBeforeSalesLineShowWarning, '', false, false)]
    local procedure P343_OnBeforeSalesLineShowWarning(sender: Page "Check Credit Limit"; var Customer: Record Customer; var DeltaAmount: Decimal; var IsHandled: Boolean; var Result: Boolean; var SalesLine: Record "Sales Line")
    var
        SalesSetup: Record "Sales & Receivables Setup";
        SalesHeader: Record "Sales Header";
    begin

        SalesSetup.Get();
        if SalesSetup."Credit Warnings" =
           SalesSetup."Credit Warnings"::"No Warning"
        then begin
            IsHandled := true;
            Result := false;
        end;
        SalesHeader.GET(SalesLine."Document Type", SalesLine."Document No.");
        IF SalesHeader."Nature Commande" = SalesHeader."Nature Commande"::"V.P.C." THEN begin
            IsHandled := true;
            Result := false;
            // AD Le 06-06-2016
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Check Credit Limit", OnCalcCreditLimitLCYOnAfterCalcAmounts, '', false, false)]
    local procedure P343_OnCalcCreditLimitLCYOnAfterCalcAmounts(var Customer: Record Customer; var CustCreditAmountLCY: Decimal; var ShippedRetRcdNotIndLCY: Decimal)
    begin
        Customer.CalcFields("Payment in progress (LCY)");
        CustCreditAmountLCY += Customer."Payment in progress (LCY)";
    end;


    //>> Mig Pag343
    //<< Mig Rep5753
    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnBeforeWhseShptHeaderInsert, '', false, false)]
    local procedure R5753_OnBeforeWhseShptHeaderInsert(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line"; var WarehouseRequest: Record "Warehouse Request")
    begin
        // ESKVN 1,0 => Information du document d'origine
        WarehouseShipmentHeader."Source No." := WarehouseRequest."Source No.";
        WarehouseShipmentHeader."Source Type" := WarehouseRequest."Source Document".AsInteger();
        WarehouseShipmentHeader."Destination Type" := WarehouseRequest."Destination Type".AsInteger();
        WarehouseShipmentHeader."Destination No." := WarehouseRequest."Destination No.";
        // FIN ESKVN 1,0

        WarehouseShipmentHeader."Sorting Method" := WarehouseShipmentHeader."Sorting Method"::"Shelf or Bin";// AD Le 02-05-2016

    end;
    //>> Mig Rep5753
    //<< Mig Rep5195
    [EventSubscriber(ObjectType::Report, Report::"Create Conts. from Customers", OnBeforeSetSkipDefaults, '', false, false)]
    local procedure R5195_OnBeforeSetSkipDefaults(var Customer: Record Customer; var Contact: Record Contact)
    begin
        // AD Le 14-03-2014 =< Pour que le contact ai le mˆme num‚ro que le client
        Contact."No." := Customer."No.";
        // FIN AD Le 14-03-2014
    end;
    //>> Mig Rep5195


    //<< Mig Rep295
    [EventSubscriber(ObjectType::Report, Report::"Combine Shipments", 'OnSalesOrderHeaderOnPreDataItem', '', false, false)]
    local procedure R295_OnSalesOrderHeaderOnPreDataItem(var SalesOrderHeader: Record "Sales Header")
    var
        Text60001: Label 'Filtre sur %1 obligatoire';
    begin
        //FBR Le 23-10-2013 => Type de facturation
        IF SalesOrderHeader.GETFILTER("Invoice Type") = '' THEN
            ERROR(Text60001, SalesOrderHeader.FIELDCAPTION("Invoice Type"));
        //FIN FBR Le 23-10-2013
    end;

    [EventSubscriber(ObjectType::Report, Report::"Combine Shipments", 'OnBeforeValidateCustomerNo', '', false, false)]
    local procedure R295_OnBeforeValidateCustomerNo(var ToSalesHeader: Record "Sales Header"; var FromSalesOrderHeader: Record "Sales Header"; SalesShipmentHeader: Record "Sales Shipment Header"; SalesShipmentLine: Record "Sales Shipment Line"; var IsHandled: Boolean)
    begin
        IsHandled := true;

        //FBR Le 19-11-2013 => Ne pas affich‚ les commantaires clients
        ToSalesHeader.SetHideValidationDialog(true);
        //FIN FBR Le 19-11-2013

        ToSalesHeader.Validate("Sell-to Customer No.", FromSalesOrderHeader."Sell-to Customer No.");
        ToSalesHeader.Validate("Bill-to Customer No.", FromSalesOrderHeader."Bill-to Customer No.");

        //FBR Le 19-11-2013 => Ne pas affich‚ les commantaires clients
        ToSalesHeader.SetHideValidationDialog(false);
        //FIN FBR Le 19-11-2013
    end;
    //>> Mig Rep295
    [EventSubscriber(ObjectType::Table, Database::"Bank Account Statement", OnBeforeDeleteEvent, '', false, false)]
    local procedure T275_OnBeforeDeleteEvent(var Rec: Record "Bank Account Statement"; RunTrigger: Boolean)
    var
        EcrBanque: Record "Bank Account Ledger Entry";
        BankAccStmtLine: Record "Bank Account Statement Line";
    begin
        BankAccStmtLine.SETRANGE("Bank Account No.", Rec."Bank Account No.");
        BankAccStmtLine.SETRANGE("Statement No.", Rec."Statement No.");
        IF BankAccStmtLine.FINDFIRST() THEN
            REPEAT
                EcrBanque.SETRANGE("Bank Account No.", Rec."Bank Account No.");
                EcrBanque.SETRANGE(Open, FALSE);
                EcrBanque.SETRANGE("Statement No.", Rec."Statement No.");
                EcrBanque.SETRANGE("Statement Line No.", BankAccStmtLine."Statement Line No.");
                IF EcrBanque.FINDFIRST() THEN BEGIN
                    EcrBanque.MODIFYALL("Statement Status", EcrBanque."Statement Status"::Open);
                    EcrBanque.MODIFYALL(Open, TRUE);
                    EcrBanque.MODIFYALL("Statement No.", '');
                    EcrBanque.MODIFYALL("Statement Line No.", 0);
                END;
            UNTIL BankAccStmtLine.NEXT() = 0;
    end;
    //<< Mig Tab36
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnValidateSellToCustomerNoAfterInit', '', false, false)]
    local procedure T36_OnValidateSellToCustomerNoAfterInit(var SalesHeader: Record "Sales Header"; xSalesHeader: Record "Sales Header")
    begin
        SalesHeader."Ship-To E-Mail" := '';
        SalesHeader."GSM No." := '';
        SalesHeader."Ship-to GSM No." := '';
    end;
    //>> Mig Tab36
    [EventSubscriber(ObjectType::Table, Database::"Sales Line Discount ESK", OnBeforeTestfieldCodeOnInsert, '', false, false)]
    local procedure T7004_OnBeforeTestfieldCodeOnInsert(var Rec: Record "Sales Line Discount ESK"; var IsHandled: Boolean)
    begin

        // ESKVN1.0 => Gestion du type 'TousLesArticles'
        IF Rec.Type = Rec.Type::"All Items" THEN
            // ESKVN1.0 => Gestion du type 'TousLesArticles'
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line Discount ESK", OnBeforeTestfieldCodeOnRename, '', false, false)]
    local procedure T7004_OnBeforeTestfieldCodeOnRename(var Rec: Record "Sales Line Discount ESK"; var IsHandled: Boolean)
    begin

        // ESKVN1.0 => Gestion du type 'TousLesArticles'
        IF Rec.Type = Rec.Type::"All Items" THEN
            // ESKVN1.0 => Gestion du type 'TousLesArticles'
            IsHandled := true;
    end;

    //<< Mig Tab7316
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", OnAfterOnInsert, '', false, false)]
    local procedure Tab7316_(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var xWarehouseReceiptHeader: Record "Warehouse Receipt Header"; Location: Record Location)
    VAR
        LWhseEmployee: Record "Warehouse Employee";
    begin
        // AD Le 03-12-2014
        CLEAR(LWhseEmployee);
        LWhseEmployee.SETRANGE("User ID", USERID);
        LWhseEmployee.SETRANGE(Default, TRUE);
        IF LWhseEmployee.FINDFIRST() THEN
            WarehouseReceiptHeader.VALIDATE("Location Code", LWhseEmployee."Location Code");
        // FIN AD Le 03-12-2014

    end;
    //>> Mig Tab7316
}
