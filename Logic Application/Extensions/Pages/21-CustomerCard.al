pageextension 50050 "Customer Card" extends "Customer Card"//21
{
    layout
    {
        addfirst(content)
        {
            usercontrol(SetFieldFocus; SetFieldFocus)
            {
                ApplicationArea = All;

            }

        }

        modify("No.")
        {
            Visible = false;
        }
        addfirst(General)
        {
            field("No"; Rec."No.")
            {
                ApplicationArea = All;
                Importance = Standard;

                trigger OnAssistEdit()
                begin
                    if Rec.AssistEdit(xRec) then BEGIN
                        COMMIT();
                        CurrPage.Update();

                    end;
                end;
            }
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = All;
            }

            /*   field(CtlFocus; Focus)
              {
                  ApplicationArea = All;
                  ShowCaption = false;

                  // Control Add-In
                  AddIn = "Ahead_EXFocus"; // Nom court du Add-In
                  PublicKeyToken = "41567e7a458383d3";

                  // Note : si l'Add-In n'est pas déjà enregistré dans le système, 
                  // il faudra le déclarer dans un fichier app.json ou via un controladdin object séparé.
              }


   */
            field(Particule; Rec.Particule)
            {
                ApplicationArea = All;
            }
            field("Prénom Personne"; Rec."Prénom Personne")
            {
                ApplicationArea = All;
            }
            field("Nom Personne"; Rec."Nom Personne")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    // ANI Le 22-03-2016 : FE20160316 => gestion du focus vers Adresse
                    // ...ajout du champ CtlFocus
                    //  Focus := 'ID1000000006;MD' + Format(Time, 0, 1);
                    CurrPage.SetFieldFocus.SetFocusOnField('Address');
                    // FIN ANI Le 22-03-2016
                end;
            }
        }
        addafter("Country/Region Code")
        {
            field("GSM1 No."; Rec."GSM No.")
            {
                ApplicationArea = All;
            }
        }
        modify("Responsibility Center")
        {
            Importance = Additional;
        }
        modify("Service Zone Code")
        {
            Importance = Additional;
        }
        addafter(Blocked)
        {
            field("Creation  Date"; Rec."Creation  Date")
            {
                ApplicationArea = All;

            }

        }
        addafter("Last Date Modified")
        {
            field("Date Première Facture"; Rec."Date Première Facture")
            {
                ApplicationArea = All;
            }

            field("Divers Informix"; Rec."Divers Informix")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("Message Informix"; Rec."Message Informix")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field(Commentaire; CommentaireExistant)
            {
                ApplicationArea = All;
                Caption = 'Commentaire';
                Editable = false;

                trigger OnAssistEdit()
                var
                    PageCommentSheet: Page "Comment Sheet";
                    CommentLine: Record "Comment Line";
                begin
                    CommentLine.SetRange("Table Name", CommentLine."Table Name"::Customer);
                    CommentLine.SetRange("No.", Rec."No.");
                    PageCommentSheet.SetTableView(CommentLine);
                    PageCommentSheet.RunModal();
                end;
            }

        }
        addafter("Prepayment %")
        {
            field("Email Facturation"; Rec."Email Facturation")
            {
                ApplicationArea = All;
            }
        }
        addafter("Customized Calendar")
        {
            field("Default Ship-to Code"; Rec."Default Ship-to Code")
            {
                ApplicationArea = All;
            }

        }
        addafter("VAT Registration No.")
        {
            group(NavinégoceGrp)
            {
                Caption = 'NAViNégoce';
                field("Number of Fees"; Rec."Number of Fees")
                {
                    ApplicationArea = All;
                }
                field("Invoice Customer No. Navi"; Rec."Invoice Customer No.")
                {
                    ApplicationArea = All;
                }


            }
            field("Code APE"; Rec."Code APE")
            {
                ApplicationArea = All;
            }
            field("Centrale Code"; Rec."Centrale Code")
            {
                ApplicationArea = All;
            }
            field("Coef Sales Commission"; Rec."Coef Sales Commission")
            {
                ApplicationArea = All;
            }
            group("NAViNégoces - EDI")
            {
                Caption = 'NAViNégoces - EDI';

                field("Customer EDI Code"; Rec."Customer EDI Code")
                {
                    ApplicationArea = All;
                }
                field("Code AR EDI"; Rec."Code AR EDI")
                {
                    ApplicationArea = All;
                }
                field("Date Début Export AR EDI"; Rec."Date Début Export AR EDI")
                {
                    ApplicationArea = All;
                }
                field("Code Livraison EDI"; Rec."Code Livraison EDI")
                {
                    ApplicationArea = All;
                }
                field("Date Début Export Livr. EDI"; Rec."Date Début Export Livr. EDI")
                {
                    ApplicationArea = All;
                }
                field("No. Récépissé obligatoire"; Rec."No. Récépissé obligatoire")
                {
                    ApplicationArea = All;
                }
                field("Export Format Liste Colisage"; Rec."Export Format Liste Colisage")
                {
                    ApplicationArea = All;
                }
                field("Code Facturation EDI"; Rec."Code Facturation EDI")
                {
                    ApplicationArea = All;
                }
                field("Date Début Export Facture EDI"; Rec."Date Début Export Facture EDI")
                {
                    ApplicationArea = All;
                }
                field("Envoyer Les Avoirs par EDI"; Rec."Envoyer Les Avoirs par EDI")
                {
                    ApplicationArea = All;
                }
            }
            group(ABBAYE)
            {
                Caption = 'ABBAYE';

                field("Sous centrale nationale"; Rec."Sous centrale nationale")
                {
                    ApplicationArea = All;
                }
                field("Lot Intégration LAD"; Rec."Lot Intégration LAD")
                {
                    ApplicationArea = All;
                }
                field("Doublon Vérifié"; Rec."Doublon Vérifié")
                {
                    ApplicationArea = All;
                }
                field("Identifiant PrestaShop"; Rec."Identifiant PrestaShop")
                {
                    ApplicationArea = All;
                }
                field("Code Nature Cde"; Rec."Code Nature Cde")
                {
                    ApplicationArea = All;
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                }
                field("Source Campaign No."; Rec."Source Campaign No.")
                {
                    ApplicationArea = All;
                }
                field("A Supprimer"; Rec."A Supprimer")
                {
                    ApplicationArea = All;
                }
                field("Pas de circulaire"; Rec."Pas de circulaire")
                {
                    ApplicationArea = All;
                }
                field("Pas de diffusion"; Rec."Pas de diffusion")
                {
                    ApplicationArea = All;
                }
                field("Retour 1"; Rec."Retour 1")
                {
                    ApplicationArea = All;
                }
                field("Retour 2"; Rec."Retour 2")
                {
                    ApplicationArea = All;
                }
                field("Nb Circulaire par An"; Rec."Nb Circulaire par An")
                {
                    ApplicationArea = All;
                }
                field(SIREN; Rec.SIREN)
                {
                    ApplicationArea = All;
                }
                field("Port Obligatoire"; Rec."Port Obligatoire")
                {
                    ApplicationArea = All;
                }
                field("Alerte Solde échu"; Rec."Alerte Solde échu")
                {
                    ApplicationArea = All;
                }
                field("Tolerance Echeance Web"; Rec."Tolerance Echeance Web")
                {
                    ApplicationArea = All;
                }
            }
        }
        moveafter("Invoice Customer No. Navi"; "Shipping Instructions")

    }



    // Add changes to page layout here


    actions
    {
        addafter(Quotes)
        {
            action("Facture V.P.C.")
            {
                Caption = 'Facture V.P.C.';
                RunObject = Page "Mini Sales Invoice 2";
                RunPageLink = "Sell-to Customer No." = FIELD("No."),
                                  "Nature Commande" = FIELD("Nature Commande");
                Promoted = true;
                PromotedIsBig = true;
                Image = Invoice;
                RunPageMode = Create;
                ApplicationArea = All;
            }
            action("Abbaye Invoices")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Invoices';
                Image = Invoice;
                RunObject = Page "Sales Invoice List";
                RunPageLink = "Sell-to Customer No." = field("No."), "Nature Commande" = FIELD("Nature Commande");
                RunPageView = sorting("Document Type", "Sell-to Customer No.");
                ToolTip = 'View a list of ongoing sales invoices for the customer.';

            }
            action("Abbaye Orders")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Orders';
                Image = Order;
                RunObject = Page "Sales Order List";
                RunPageLink = "Sell-to Customer No." = field("No."), "Nature Commande" = FIELD("Nature Commande");
                RunPageView = sorting("Document Type", "Sell-to Customer No.");
                ToolTip = 'View a list of ongoing sales orders for the customer.';
            }
            action("CreditMemos")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Sales Credit Memo";
                RunPageLink = "Sell-to Customer No." = field("No."), "Nature Commande" = FIELD("Nature Commande");
                RunPageView = sorting("Document Type", "Sell-to Customer No.");
                ToolTip = 'View a list of ongoing credit memos for the customer.';
            }


        }

        modify(Invoices)
        {
            Visible = false;
        }
        modify(Orders)
        {
            Visible = false;
        }

        // Add changes to page actions here
    }
    trigger OnAfterGetRecord()
    var
        lcuFonctionPresta: Codeunit "Requete REST Prestashop";
        lWebImportData: Record "Web Import Données";
    begin
        // FBO le 07-06-2017 => FE20170503 : gestion des commentaires
        CommentaireExistant := '';
        Rec.PremierCommentaire(CommentaireExistant);

        Rec.VALIDATE("Phone No.", lcuFonctionPresta.FormatPhoneNumber(Rec."Phone No."));
        Rec.VALIDATE("GSM No.", lcuFonctionPresta.FormatPhoneNumber(Rec."GSM No."));
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    VAR
        LRecRef: RecordRef;
        LTemplateHeader: Record "Config. Template Header";
        LTemplateMgt: Codeunit "Config. Template Management";
        SalesSetup: Record "Sales & Receivables Setup";
    BEGIN
        // ANI Le 22-03-2016 : FE20160316 => gestion modŠle client
        SalesSetup.GET();
        IF CONFIRM(STRSUBSTNO('Voulez-vous appliquer le modéle [%1] par défaut', SalesSetup."Modèle Client Création LAD")) THEN BEGIN
            SalesSetup.TESTFIELD("Modèle Client Création LAD");
            Rec.INSERT(TRUE);
            LRecRef.GETTABLE(Rec);
            LTemplateHeader.GET(SalesSetup."Modèle Client Création LAD");
            LTemplateMgt.UpdateRecord(LTemplateHeader, LRecRef);
        END ELSE BEGIN
            LRecRef.GETTABLE(Rec);
            LTemplateMgt.UpdateFromTemplateSelection(LRecRef);
        END;

        LRecRef.MODIFY(TRUE);
        LRecRef.SETTABLE(Rec);
        EXIT(FALSE);
        // FIN ANI Le 22-03-2016
    END;

    var
        CommentaireExistant: Text;
}