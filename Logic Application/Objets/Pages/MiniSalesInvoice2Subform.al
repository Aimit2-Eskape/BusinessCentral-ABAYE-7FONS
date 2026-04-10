page 50005 "Mini Sales Invoice 2 Subform"
{

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Sales Line";
    SourceTableView = WHERE("Document Type" = FILTER(Invoice));

    layout
    {
        area(content)
        {
            fixed(Fix)
            {
                /*   group(General)
                  {
                      field('';'')
                      {
                          Editable = false;
                          Enabled = false;
                      }
                  } */
            }
            group(Control)
            {
                ShowCaption = false;
                grid(Details)
                {
                    GridLayout = Columns;
                    group(General)
                    {
                        ShowCaption = false;
                        group(Control1)
                        {
                            ShowCaption = false;
                            field("Nombre de ligne"; GlbNbLine)
                            {
                                Caption = 'Nombre de ligne';
                                // DecimalPlaces = 0:2;
                                Editable = false;
                                ApplicationArea = All;
                            }
                            field("Solde Futur"; SoldeActuel)
                            {
                                Editable = false;
                                StyleExpr = StyleSoldeFutur;
                                ApplicationArea = All;
                                Caption = 'Solde Futur';
                            }
                        }

                        group(Empty1)
                        {
                            ShowCaption = false;

                            group(GrpEmpty1)
                            {
                                ShowCaption = false;
                                field(Blank1; '')
                                {
                                    showcaption = false;
                                    Editable = false;
                                    Enabled = false;
                                    ApplicationArea = All;
                                }
                            }


                            group(GrpEmpty2)
                            {
                                ShowCaption = false;
                                field(Blank2; '')
                                {
                                    Editable = false;
                                    Enabled = false;
                                    ApplicationArea = All;
                                }
                            }


                        }
                        group(PGrp)
                        {
                            ShowCaption = false;
                            group(PoidsGrp)
                            {
                                ShowCaption = false;
                                field(Poids; GlbNbPoids)
                                {
                                    Caption = 'Poids';
                                    Editable = false;
                                    ApplicationArea = All;
                                }
                            }
                        }
                        group(GrpEmpty3)
                        {
                            ShowCaption = false;
                            group(GEmpty3)
                            {
                                ShowCaption = false;

                                group(Empty3)
                                {
                                    ShowCaption = false;
                                    field(Blank3; '')
                                    {
                                        Editable = false;
                                        Enabled = false;
                                        ApplicationArea = All;
                                    }
                                }
                            }
                        }
                    }
                }
                group(GrpTotals)
                {
                    ShowCaption = false;
                    group(TQ)
                    {
                        ShowCaption = false;
                        field("Quantité de produit"; GlbNbProduit)
                        {
                            //  DecimalPlaces = 0 : 2;
                            Editable = false;
                            ApplicationArea = All;
                        }
                        field("Total Amount Incl. VAT"; TotalSalesHeader."Amount Including VAT")
                        {
                            //TODO  CaptionClass = TotalsOnLinesSubforms.GetTotalInclVATCaption(TotalSalesHeader."Currency Code");
                            Editable = false;
                            Style = Strong;
                            StyleExpr = TRUE;
                            ApplicationArea = All;
                            ToolTip = 'Specifies the sum of the value in the Line Amount field on all lines on the sales invoice minus any discount amount in the Invoice Discount Amount field.';
                        }
                    }
                }
            }


            repeater(Rep)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the number of the product that you want to sell. The product can be either an inventory item or a service. Choose the field to select an item card that represents the item or service.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        NoOnAfterValidate;
                        UpdateEditableOnRow;
                        UpdatePage;
                    end;
                }
                field("Raccourci Article"; Rec."Raccourci Article")
                {
                    Visible = true;
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CrossReferenceNoOnAfterValidat;
                    end;
                }
                field("Cross-Reference No."; Rec."Item Reference No.")
                {
                    QuickEntry = false;
                    ToolTip = 'Specifies an item cross-reference number.';
                    Visible = false;
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    begin

                        //TODO CrossReferenceNoLookUp;
                        InsertExtendedText(FALSE);
                    end;

                    trigger OnValidate()
                    begin
                        CrossReferenceNoOnAfterValidat;
                    end;
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description/Comment';
                    QuickEntry = false;
                    ToolTip = 'Specifies the description of the product that you entered in Item No. field. To add a message for the customer, enter text in the Description/Comment field on an empty line.';
                    ApplicationArea = All;
                    // trigger OnValidate()
                    // var
                    //     MiniLinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
                    // begin
                    //     MiniLinesInstructionMgt.ShowCreateLineInstruction(Rec."No.");
                    // end;
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    ToolTip = 'Specifies how many units of the item you want to sell. This field affects the values in the Line Amount and Line Discount Amount fields.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Specifies the unit of measure code to use to determine the unit price. If the Sales Unit of Measure field on the item card is filled in, the value is automatically copied from that field when the sales line is filled in.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    BlankZero = true;
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Specifies the unit price of the item.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    BlankZero = true;
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Contains the line discount percentage that is valid for the item quantity on the line.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    Editable = false;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Specifies the amount of the discount that will be given on the invoice line. The program uses the Line Discount %, Quantity and Unit Price tables to calculate the amount.';
                    Visible = false;
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    BlankZero = true;
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Specifies whether the invoice line is included when the invoice discount is calculated.';
                    Visible = false;
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    BlankZero = true;
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Specifies the net amount (excluding the invoice discount amount) of the line, in the currency of the sales document. If you have placed a check mark in the Prices Including VAT field, the amount displayed will include VAT.';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
                field("Inv. Discount Amount"; Rec."Inv. Discount Amount")
                {
                    Editable = RowEditable;
                    Enabled = RowEditable;
                    QuickEntry = false;
                    ToolTip = 'Specifies the invoice discount amount that is calculated on the line if you click Actions, point to Functions, and then click Calculate Invoice Discount. If you have placed a check mark in the Prices Including VAT field, the amount displayed include VATs.';
                    Visible = false;
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        UpdatePage;
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(InsertExtText)
            {
                Caption = 'Insert &Ext. Text';
                Image = Text;
                ToolTip = 'Insert the extended item description that is set up for the item on the sales document line.';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    InsertExtendedText(TRUE);
                end;
            }
            action(Dimensions)
            {
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';
                ToolTip = 'View or edit the dimension sets that are set up for the combination of customer and item on the sales document line.';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec.ShowDimensions;
                end;
            }
            action("Solde Non réglé")
            {
                ApplicationArea = All;
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    // AD Le 22-07-2015
                    SalesHeader.GET(Rec."Document Type", Rec."Document No.");
                    SalesHeader.LigneDeSolde;

                    UpdatePage;
                end;
            }
            /*   action("Insert TVA Intra")
              {
                  Caption = 'Insérer TVA Intra';
                  Image = VATEntries;
                  ToolTip = 'Insertion des lignes de TVA Intra en fin de commande';

                  trigger OnAction()
                  var
                      lTauxTVA: Decimal;
                      lParametreTVAIntracom: Record ParametreTVAIntracom;
                      lMontantHT: Decimal;
                      lMontantTTC: Decimal;
                      lSalesLine: Record "Sales Line";
                      lSalesHeader: Record "Sales Header";
                      lCodePaysFacturation: Code[20];
                      lCURestPresta: Codeunit "Requete REST Prestashop";
                      lNoLigneCde: Integer;
                  begin
                      // On va lire les lignes pour intégrer les produits
                      //Vider la table temporaire
                      lBuffer.SETRANGE("G/L Account No.");
                      lBuffer.DELETEALL();

                      //Récupérer les infos de commande
                      IF lSalesHeader.GET(Rec."Document Type", Rec."Document No.") THEN BEGIN
                          lCodePaysFacturation := lSalesHeader."Bill-to Country/Region Code";
                      END;

                      lSalesLine.SETRANGE("Document Type", Rec."Document Type");
                      lSalesLine.SETRANGE("Document No.", Rec."Document No.");
                      IF lSalesLine.FINDSET() THEN BEGIN
                          REPEAT

                              //FA20210531
                              lMontantTTC := ROUND(lSalesLine."Amount Including VAT", 0.01, '=');
                              lMontantHT := ROUND(lSalesLine."VAT Base Amount", 0.01, '=');
                              lTauxTVA := ROUND(lSalesLine."VAT %", 0.01, '=');

                              IF lSalesLine.Type = lSalesLine.Type::Item THEN BEGIN
                                  IF lParametreTVAIntracom.GET(lCodePaysFacturation, lTauxTVA) AND (lTauxTVA > 0) THEN BEGIN
                                      lCURestPresta.DetectionMontantTVALigne(lParametreTVAIntracom, lMontantHT, lMontantTTC);
                                  END;
                              END;

                              //Vérifier si la ligne a déjà été inséré
                              lBuffer.SETRANGE("G/L Account No.", lSalesLine."No.");
                              IF (lBuffer.FINDFIRST()) AND (lSalesLine.Type = lSalesLine.Type::"G/L Account") AND (lSalesLine."No." = lBuffer."G/L Account No.") THEN BEGIN
                                  lSalesLine.DELETE(TRUE);
                              END
                              ELSE
                                  lNoLigneCde += 10000;

                          UNTIL lSalesLine.NEXT() = 0;
                      END;

                      //FA20210531
                      //Si des données comptables sont présentes alors les rajouter en fin de commande
                      lBuffer.SETRANGE("G/L Account No.");
                      IF lBuffer.FINDSET() THEN BEGIN
                          REPEAT
                              lNoLigneCde += 10000;
                              lSalesLine.INIT();
                              lSalesLine.SetHideValidationDialog(TRUE);
                              lSalesLine."Document Type" := lSalesHeader."Document Type";
                              lSalesLine."Document No." := lSalesHeader."No.";
                              lSalesLine."Line No." := lNoLigneCde;
                              lSalesLine.Type := lSalesLine.Type::"G/L Account";

                              lSalesLine.VALIDATE("No.", lBuffer."G/L Account No.");
                              lSalesLine.VALIDATE(Quantity, 1);
                              IF lBuffer."Amount Incl. VAT" - lBuffer.Amount >= 0 THEN BEGIN
                                  lSalesLine.VALIDATE("Unit Price", lBuffer."Amount Incl. VAT" - lBuffer.Amount);
                                  lSalesLine.VALIDATE(TVAIntra, lBuffer."VAT %");
                                  lSalesLine.VALIDATE(CodePaysCustomer, lCodePaysFacturation);
                              END;
                              lSalesLine.VALIDATE(Amount, lBuffer.Amount);
                              lSalesLine.VALIDATE("Amount Including VAT", lBuffer."Amount Incl. VAT");
                              lSalesLine.INSERT(TRUE);


                          UNTIL lBuffer.NEXT() = 0;
                      END;
                  end;
              } */
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        //TODO  TotalsOnLinesSubforms.CalculateSalesHeaderTotals(TotalSalesHeader, VATAmount, Rec);
        UpdateEditableOnRow;

        TotauxEskape; // AD Le 16-09-2015
        SoldeFutureOnFormat(); // ANI Le 23-03-2016 : FE20160316 => style sur le champ Solde futur
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        Rec.DELETE;
        UpdatePage;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Type := Rec.Type::Item;
    end;

    var
        TotalSalesHeader: Record "Sales Header";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        //TODO  SalesCalcDiscByType: Codeunit 1300;
        //TODO  TotalsOnLinesSubforms: Codeunit 1301;
        VATAmount: Decimal;
        RowEditable: Boolean;
        SoldeActuel: Decimal;
        GlbNbLine: Integer;
        GlbNbProduit: Decimal;
        GlbNbPoids: Decimal;
        StyleSoldeFutur: Text[20];
        SoldeDS: Decimal;
    //  lBuffer: Record "Prepayment Inv. Line Buffer" temporary;

    procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        IF TransferExtendedText.SalesCheckIfAnyExtText(Rec, Unconditionally) THEN BEGIN
            CurrPage.SAVERECORD;
            COMMIT();
            TransferExtendedText.InsertSalesExtText(Rec);
        END;
        IF TransferExtendedText.MakeUpdate THEN
            UpdatePage;
    end;

    procedure UpdatePage()
    var
        SalesHeader: Record "Sales Header";
    begin
        CurrPage.UPDATE;
        SalesHeader.GET(Rec."Document Type", Rec."Document No.");
        //TODO SalesCalcDiscByType.ApplyDefaultInvoiceDiscount(TotalSalesHeader."Invoice Discount Amount", SalesHeader);
    end;

    local procedure NoOnAfterValidate()
    begin
        InsertExtendedText(FALSE);
        //TESTFIELD(Type,Type::Item);
    end;

    local procedure CrossReferenceNoOnAfterValidat()
    begin
        InsertExtendedText(FALSE);
    end;

    local procedure UpdateEditableOnRow()
    begin
        // AD Le 23-07-2015
        //RowEditable := "No." <> '';
        RowEditable := TRUE;
    end;

    procedure "--- FctESKAPE ---"()
    begin
    end;

    procedure CalculNvSolde()
    var
        LCust: Record Customer;
        LSalesHeader: Record "Sales Header";
    begin
        // AD Le 23-07-2015
        IF NOT LSalesHeader.GET(Rec."Document Type", Rec."Document No.") THEN EXIT;
        LCust.GET(LSalesHeader."Sell-to Customer No.");
        LCust.CALCFIELDS("Balance (LCY)");
        SoldeActuel := LCust."Balance (LCY)" + TotalSalesHeader."Amount Including VAT" - LSalesHeader."Montant paiement";
        SoldeDS := LCust."Balance (LCY)";
    end;

    procedure TotauxEskape()
    var
        LSalesLine: Record "Sales Line";
    begin
        CalculNvSolde;// AD Le 23-07-2015

        LSalesLine.SETRANGE("Document Type", Rec."Document Type");
        LSalesLine.SETRANGE("Document No.", Rec."Document No.");
        LSalesLine.SETRANGE(Type, Rec.Type);
        LSalesLine.SETFILTER("Type Produit", '%1|%2', LSalesLine."Type Produit"::Normal, LSalesLine."Type Produit"::Fromage);
        GlbNbLine := LSalesLine.COUNT;
        LSalesLine.CALCSUMS(Quantity);
        GlbNbProduit := LSalesLine.Quantity;
        GlbNbPoids := 0;
        IF LSalesLine.FINDFIRST() THEN
            REPEAT
                GlbNbPoids += LSalesLine."Outstanding Quantity" * LSalesLine."Gross Weight";
            UNTIL LSalesLine.NEXT() = 0;
    end;

    local procedure SoldeFutureOnFormat()
    begin
        // ANI Le 23-03-2016 : FE20160316 => style sur le champ Solde futur
        IF (SoldeActuel = 0) THEN
            StyleSoldeFutur := 'StrongAccent'
        ELSE IF (SoldeActuel = SoldeDS) THEN
            StyleSoldeFutur := 'Ambiguous'
        ELSE IF (SoldeActuel > 0) THEN
            StyleSoldeFutur := 'Unfavorable'
        ELSE IF (SoldeActuel < 0) THEN
            StyleSoldeFutur := 'Standard'
        ELSE
            StyleSoldeFutur := 'Strong';
    end;
}

