report 50028 "EDI Order"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\EDI Order.rdlc';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("EDI Ordes Header__"; "EDI Ordes Header__")
        {
            DataItemTableView = SORTING("EDI Document Type", "EDI Document No")
                                ORDER(Ascending)
                                WHERE("Edition status" = CONST(False));
            RequestFilterFields = "EDI Document Type", "EDI Document No";
            column(PageCaption; DocumentCaption())
            {
            }
            column(PageNo; PageCaptionCap)
            {
            }
            column(PrintDate; FORMAT(TODAY, 0, 4))
            {
            }
            column(UserId; USERID)
            {
            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(DocNo_OrdersHeader; "EDI Document No")
            {
                IncludeCaption = true;
            }
            column(DocDate_OrdersHeader; "EDI Document Date")
            {
                IncludeCaption = true;
            }
            column(DeliveryDate_OrdersHeader; "Delivery Date")
            {
                IncludeCaption = true;
            }
            column(IntegDocNo_OrdersHeader; "Integration Document No.")
            {
                IncludeCaption = true;
            }
            column(SellToCustCode_OrdersHeader; "Sell-To Customer EDI Code")
            {
            }
            column(SellToCustInfo_OrdersHeader; InfoClientSell)
            {
            }
            column(ShipToCustCode_OrdersHeader; "Ship-To Customer EDI Code")
            {
            }
            column(ShipToCustInfo_OrdersHeader; InfoClientShip)
            {
            }
            column(RespName_OrdersHeader; Responsable."Full Name")
            {
            }
            column(ShipToAddr_OrdersHeader; TxtAdrLiv)
            {
            }
            column(SalespersonCode; SalespersonCode)
            {
            }
            column(SalespersonName; SalespersonName)
            {
            }
            dataitem(Comment; Integer)
            {
                DataItemTableView = WHERE(Number = CONST(1));
                column(Comment1_OrdersHeader; "EDI Ordes Header__"."Comment 1")
                {
                }
                column(Comment2_OrdersHeader; "EDI Ordes Header__"."Comment 2")
                {
                }
                column(Comment3_OrdersHeader; "EDI Ordes Header__"."Comment 3")
                {
                }
                column(Comment4_OrdersHeader; "EDI Ordes Header__"."Comment 4")
                {
                }
                column(Comment5_OrdersHeader; "EDI Ordes Header__"."Comment 5")
                {
                }
            }
            dataitem("EDI Orders Line___"; "EDI Orders Line___")
            {
                DataItemLink = "EDI Document Type" = FIELD("EDI Document Type"),
                               "EDI Document No" = FIELD("EDI Document No");
                DataItemTableView = SORTING("EDI Document Type", "EDI Document No", "EDI Document Line No.")
                                    ORDER(Ascending);
                column(DocNo_OrdersLine; "EDI Document No")
                {
                }
                column(LineNo_OrdersLine; "EDI Document Line No.")
                {
                }
                column(ItemEan_OrdersLine; "Item ean")
                {
                    IncludeCaption = true;
                }
                column(ItemNo_OrdersLine; ItemNo)
                {
                }
                column(SalesLineNo_OrdersLine; ItemNoBis)
                {
                }
                column(Desc1_OrdersLine; ItemDesignation1)
                {
                }
                column(Desc2_OrdersLine; ItemDesignation2)
                {
                }
                column(Qty_OrdersLine; Quantity)
                {
                    DecimalPlaces = 0 : 2;
                    IncludeCaption = true;
                }
                column(NetPrice_OrdersLine; "Net price")
                {
                    IncludeCaption = true;
                }
                column(Amount_OrdersLine; Amount)
                {
                }
                column(Comment1_OrdersLine; "Comment 1")
                {
                }
                column(Comment2_OrdersLine; "Comment 2")
                {
                }
                column(Comment3_OrdersLine; "Comment 3")
                {
                }
                column(Comment4_OrdersLine; "Comment 4")
                {
                }
                column(Comment5_OrdersLine; "Comment 5")
                {
                }
                column(Variant_OrdersLine; SalesLine."Variant Code")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    ItemNo := "Item No";
                    ItemDesignation1 := "Description 1";
                    ItemDesignation2 := "Description 2";

                    // Recherche de la commande intégrée
                    CLEAR(SalesLine);
                    IF SalesLine.GET(SalesLine."Document Type"::Order, "EDI Orders Line___"."Integration Document No.",
                            "EDI Orders Line___"."Integration Document Line No.") THEN BEGIN
                        IF ItemDesignation1 = '' THEN BEGIN
                            ItemDesignation1 := SalesLine.Description;
                            ItemDesignation2 := SalesLine."Description 2";
                        END;
                        IF ItemVariant.GET(SalesLine."No.", SalesLine."Variant Code") THEN BEGIN
                            ItemNo := SalesLine."No.";
                            ItemDesignation1 := ItemVariant.Description;
                            ItemDesignation2 := ItemVariant."Description 2"
                        END;
                    END;

                    IF (STRLEN(ItemNo) = 7) THEN
                        ItemNo := COPYSTR(ItemNo, 3, STRLEN(ItemNo) - 2);

                    ItemNoBis := SalesLine."No.";
                    IF (STRLEN(ItemNoBis) = 7) THEN
                        ItemNoBis := COPYSTR(ItemNoBis, 3, STRLEN(ItemNoBis) - 2);

                    Amount := ROUND("EDI Orders Line___".Quantity * "EDI Orders Line___"."Net price", 0.01);
                end;
            }
            dataitem("EDI Error__"; "EDI Error__")
            {
                DataItemLink = "EDI Document No" = FIELD("EDI Document No"),
                               "Document Type" = FIELD("EDI Document Type");
                DataItemTableView = SORTING("Sequence No.")
                                    ORDER(Ascending)
                                    WHERE("Edit Error" = CONST(False));
                column(DocNo_Error; "EDI Document No")
                {
                }
                column(Description_Error; Description)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    IF CurrReport.PREVIEW = FALSE THEN BEGIN
                        "EDI Error__"."Edit Error" := TRUE;
                        "EDI Error__".MODIFY();
                    END;
                end;
            }

            trigger OnAfterGetRecord()
            var
                LSalesHeader: Record "Sales Header";
                LShipAdr: Record "Ship-to Address";
                LSalesperson: Record "Salesperson/Purchaser";
            begin

                IF CurrReport.PREVIEW = FALSE THEN BEGIN
                    "EDI Ordes Header__"."Edition status" := TRUE;
                    "EDI Ordes Header__"."Edition Date" := TODAY;
                    "EDI Ordes Header__"."Edition Time" := TIME;
                    "EDI Ordes Header__"."Edition User" := USERID;
                    "EDI Ordes Header__".MODIFY();
                END;

                Customer.RESET();
                Customer.SETRANGE("Customer EDI Code", "EDI Ordes Header__"."Ship-To Customer EDI Code");
                IF Customer.FINDFIRST() THEN
                    InfoClientShip := Customer."No." + '/' + Customer.Name + '/' + Customer.City
                ELSE
                    InfoClientShip := 'INCONNU';

                IF InfoClientShip = 'INCONNU' THEN BEGIN
                    LShipAdr.RESET();
                    LShipAdr.SETRANGE("Customer EDI Code", "EDI Ordes Header__"."Ship-To Customer EDI Code");
                    IF LShipAdr.FINDFIRST() THEN
                        InfoClientShip := LShipAdr."Customer No." + '_' + LShipAdr.Code + '/' + LShipAdr.Name + '/' + LShipAdr.City
                    ELSE
                        InfoClientShip := 'INCONNU';
                END;


                IF InfoClientShip = 'INCONNU' THEN BEGIN
                    Customer.RESET();
                    Customer.SETRANGE("Customer EDI Code 2", "EDI Ordes Header__"."Ship-To Customer EDI Code");
                    IF Customer.FINDFIRST() THEN
                        InfoClientShip := Customer."No." + '/' + Customer.Name + '/' + Customer.City
                    ELSE
                        InfoClientShip := 'INCONNU';
                END;



                Customer.RESET();
                Customer.SETRANGE("Customer EDI Code", "EDI Ordes Header__"."Sell-To Customer EDI Code");
                IF Customer.FINDFIRST() THEN
                    InfoClientSell := Customer."No." + '/' + Customer.Name + '/' + Customer.City
                ELSE
                    InfoClientSell := 'INCONNU';

                IF InfoClientSell = 'INCONNU' THEN BEGIN
                    Customer.RESET();
                    Customer.SETRANGE("Customer EDI Code 2", "EDI Ordes Header__"."Sell-To Customer EDI Code");
                    IF Customer.FINDFIRST() THEN
                        InfoClientSell := Customer."No." + '/' + Customer.Name + '/' + Customer.City
                    ELSE
                        InfoClientSell := 'INCONNU';
                END;

                //ANI
                //IF NOT Responsable.GET(Customer.Responsable) THEN
                //  CLEAR(Responsable);


                TxtAdrLiv := '';
                SalespersonCode := '';
                SalespersonName := '';
                IF "EDI Ordes Header__"."Integration Document No." <> '' THEN
                    IF LSalesHeader.GET(LSalesHeader."Document Type"::Order, "EDI Ordes Header__"."Integration Document No.") THEN BEGIN
                        LShipAdr.RESET();
                        LShipAdr.SETRANGE("Customer No.", LSalesHeader."Sell-to Customer No.");
                        IF LShipAdr.COUNT <> 0 THEN
                            TxtAdrLiv := ESK001;
                        // Représentant
                        SalespersonCode := LSalesHeader."Salesperson Code";
                        IF LSalesHeader."Salesperson Code" <> '' THEN
                            IF LSalesperson.GET(LSalesHeader."Salesperson Code") THEN BEGIN
                                SalespersonName := LSalesperson.Name;
                            END;
                    END;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        SellToCustCaption = 'Client EDI';
        ShipToCustCaption = 'Client LIV';
        RespNameCaption = 'Responsable';
        SalesLineNoCaption = 'N° article intégré';
        DesignationCaption = 'Désignation';
        ErrorCaption = 'Erreur';
        VariantCodeCaption = 'Code variante';
        NoArticleCaption = 'N° Article';
        SalespersonNameCaption = 'Nom du représentant';
        SalespersonCodeCaption = 'Code du représentant';
        AmountCaption = 'Montant';
    }

    var
        "--Record--": Integer;
        Customer: Record Customer;
        SalesLine: Record "Sales Line";
        Responsable: Record User;
        "--Variables--": Integer;
        InfoClientShip: Text[150];
        InfoClientSell: Text[150];
        TxtAdrLiv: Text[50];
        ESK001: Label 'ATTENTION ! Adresse de livraison';
        PageCaptionCap: Label 'Page %1 of %2';
        ItemVariant: Record "Item Variant";
        CodeVariant: Code[20];
        ItemNo: Code[20];
        ItemDesignation1: Text[50];
        ItemDesignation2: Text[50];
        SalespersonCode: Code[10];
        SalespersonName: Text[50];
        ItemNoBis: Code[20];
        Amount: Decimal;

    local procedure DocumentCaption() _Result: Text[250]
    var
        Text50001: Label 'Commande EDI N° %1';
    begin
        _Result := STRSUBSTNO(Text50001, "EDI Ordes Header__"."EDI Document No");

        EXIT(_Result);
    end;
}

