report 50000 "Export Vers Armoire picking"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = SORTING("Rang Impression")
                                ORDER(Ascending);
            RequestFilterFields = "Lot Validation VPC";

            trigger OnAfterGetRecord()
            var
                LShipAgent: Record "Shipping Agent";
                LShipAgentService: Record "Shipping Agent Services";
                LInvoiceLine: Record "Sales Invoice Line";
                LPoidsBrut: Decimal;
                LPoidsNet: Decimal;
                LSalesInvHeader: Record "Sales Invoice Header";
                LCClient: Code[10];
                LDeLaPart: Text;
                LLineNo: Integer;
                Ligne: Text[1024];
                Ligne2: Text[1024];
                LCust: Record Customer;
                _LCodePresta: Code[20];
                _LTelFixe: Text[50];
                _LTelGSM: Text[50];
            begin

                // On regarde si le transporteur doit être exporté
                LShipAgent.GET("Sales Invoice Header"."Shipping Agent Code");
                IF NOT LShipAgent."Export Armoire Picking" THEN CurrReport.SKIP();

                LSalesInvHeader := "Sales Invoice Header";
                LDeLaPart := LSalesInvHeader."Ship-to Contact";
                IF ("Sales Invoice Header"."Nature Commande" = "Sales Invoice Header"."Nature Commande"::"V.P.C.") AND
                  ((NOT GestionExpedition.PaysExport(LSalesInvHeader."Ship-to Country/Region Code") OR NouveauFormat)) THEN BEGIN
                    IF GestionExpedition.PointDeChuteFacture("Sales Invoice Header") AND
                      ("Sales Invoice Header"."Ship-to Name" <> "Sales Invoice Header"."Sell-to Customer Name") THEN
                        LDeLaPart := STRSUBSTNO(ESK002, "Sales Invoice Header"."Sell-to Customer Name");
                END ELSE BEGIN

                    LSalesInvHeader."Ship-to Name" := 'XXX';
                    LSalesInvHeader."Ship-to Name 2" := 'XXX';
                    LSalesInvHeader."Ship-to Address" := 'XXX';
                    LSalesInvHeader."Ship-to Address 2" := 'XXX';
                    LSalesInvHeader."Ship-to City" := 'XXX';
                    LSalesInvHeader."Ship-to Contact" := 'XXX';
                    LSalesInvHeader."Ship-to Post Code" := 'XXX';
                    LSalesInvHeader."Ship-to County" := 'XXX';
                    LSalesInvHeader."Ship-to Country/Region Code" := 'XXX';
                END;

                // FBO le 28-07-2017 => Modification alimentation mail et GSM
                CLEAR(LCust);
                LCust.GET("Sales Invoice Header"."Sell-to Customer No.");
                IF LSalesInvHeader."Ship-to E-mail" = '' THEN LSalesInvHeader."Ship-to E-mail" := LCust."E-Mail";
                // FIN FBO le 28-07-2017

                IF LSalesInvHeader."Ship-to E-mail" = '' THEN LSalesInvHeader."Ship-to E-mail" := ESK001;
                //GB Le 04/01/2017 : Retrait des adresses tests septfons.com
                IF STRPOS(UPPERCASE(TmpExport."Ship-to Email"), 'SEPTFONS.COM') > 0 THEN TmpExport."Ship-to Email" := '';


                IF LSalesInvHeader."Ship-to Name 2" = '' THEN LSalesInvHeader."Ship-to Name 2" := '.';
                IF LSalesInvHeader."Ship-to Address" = '' THEN LSalesInvHeader."Ship-to Address" := '.';
                IF LSalesInvHeader."Ship-to Address 2" = '' THEN LSalesInvHeader."Ship-to Address 2" := '.';
                IF LSalesInvHeader."Ship-to County" = '' THEN LSalesInvHeader."Ship-to County" := '.';
                IF LSalesInvHeader."Prénom Personne" = '' THEN LSalesInvHeader."Prénom Personne" := '.';

                IF NOT NouveauFormat THEN IF LSalesInvHeader."Ship-To Phone No." = '' THEN LSalesInvHeader."Ship-To Phone No." := TextTelSeptFONS;

                // On va calculer le poids Les lignes
                CLEAR(LInvoiceLine);
                LInvoiceLine.SETRANGE("Document No.", "Sales Invoice Header"."No.");
                LInvoiceLine.SETRANGE(Type, LInvoiceLine.Type::Item);
                LInvoiceLine.SETFILTER("Type Produit", '<>%1', LInvoiceLine."Type Produit"::Don);// AD Le 03-03-2016 => Pas les dons dans le picking
                LInvoiceLine.SETFILTER("Quantity (Base)", '<>%1', 0);
                LPoidsBrut := 0;
                LPoidsNet := 0;
                IF NOT LInvoiceLine.FINDFIRST() THEN CurrReport.SKIP();
                REPEAT
                    LPoidsBrut += LInvoiceLine."Gross Weight" * LInvoiceLine."Quantity (Base)";
                    LPoidsNet += LInvoiceLine."Net Weight" * LInvoiceLine."Quantity (Base)";
                UNTIL LInvoiceLine.NEXT() = 0;


                LCClient := LSalesInvHeader."Sell-to Customer No.";
                IF COPYSTR(LCClient, 1, 2) = 'C0' THEN
                    LCClient := '90' + DELSTR(LCClient, 1, 3);

                LLineNo += 1;
                NoLigneFichier += 1;

                IF NouveauFormat THEN BEGIN
                    CLEAR(LCust);
                    LCust.GET("Sales Invoice Header"."Sell-to Customer No.");
                    CLEAR(LShipAgentService);
                    IF LShipAgentService.GET(LSalesInvHeader."Shipping Agent Code", LSalesInvHeader."Shipping Agent Service") THEN
                        IF LShipAgentService."Product Code" = '' THEN
                            _LCodePresta := LSalesInvHeader."Shipping Agent Service"
                        ELSE
                            _LCodePresta := LShipAgentService.Code;
                END;

                LInvoiceLine.FINDFIRST();
                REPEAT
                    IF NouveauFormat THEN BEGIN
                        Ligne := '';
                        Ligne2 := '';

                        _LTelFixe := LSalesInvHeader."Ship-To Phone No.";
                        IF _LTelFixe = ' ' THEN _LTelFixe := ''; // GB Le 27-10-2016 : FE20161003 Suppression tel avec uniquement espace

                        _LTelGSM := LSalesInvHeader."Ship-to GSM No.";
                        IF _LTelGSM = ' ' THEN _LTelGSM := '';  // GB Le 27-10-2016 : FE20161003 Suppression tel avec uniquement espace

                        //GB Le 16-0-12017 : Ticket 19804
                        // FBO le 28-07-2017 => Modification alimentation mail et GSM
                        // IF (_LTelGSM='') AND (LCust."GSM No." <> '') THEN _LTelGSM :=LCust."GSM No.";
                        //FIN GB Le 16-0--12017
                        // FIN FBO le 28-07-2017

                        IF (_LTelFixe = '') AND (_LTelGSM <> '') THEN _LTelFixe := _LTelGSM;

                        //CT - le 20/09/16 ticket 15296
                        //IF LCust."Pas de diffusion" THEN BEGIN
                        //  _LTelFixe := TextTelSeptFONS;
                        //  _LTelGSM := '';
                        //END;
                        //fin - CT - le 20/09/16 ticket 15296

                        //GB Le 16-01-2017 : Ticket 19804
                        IF _LTelFixe = '' THEN _LTelFixe := TextTelSeptFONS; // AD Le 13-06-2016
                                                                             //FIN GB LE 16-01-2017

                        Ligne += FORMAT(NoLigneFichier) + Sep;
                        Ligne += COPYSTR(LSalesInvHeader."No.", 4) + Sep;
                        IF LSalesInvHeader."Nom Personne" <> '' THEN BEGIN
                            Ligne += LSalesInvHeader."Nom Personne" + Sep;
                            Ligne += LSalesInvHeader."Prénom Personne" + Sep;
                        END ELSE BEGIN
                            Ligne += LSalesInvHeader."Ship-to Name" + Sep;
                            Ligne += '' + Sep;
                        END;
                        Ligne += FctEDI.PurgeAddresseABBAYE(LSalesInvHeader."Ship-to Address") + Sep;
                        Ligne += FctEDI.PurgeAddresseABBAYE(LSalesInvHeader."Ship-to Address 2") + Sep;
                        Ligne += FctEDI.PurgeAddresseABBAYE(LSalesInvHeader."Ship-to County") + Sep;
                        Ligne += LSalesInvHeader."Ship-to Post Code" + Sep;
                        Ligne += FctEDI.PurgeAddresseABBAYE(LSalesInvHeader."Ship-to City") + Sep;
                        Ligne += LInvoiceLine."No." + Sep;
                        Ligne += CONVERTSTR(FORMAT(LInvoiceLine.Quantity), ',', '.') + Sep;
                        Ligne2 += CONVERTSTR(FORMAT(ROUND(LPoidsBrut, 0.01)), ',', '.') + Sep;
                        Ligne2 += LSalesInvHeader."Sell-to Customer No." + Sep;
                        Ligne2 += LDeLaPart + Sep;  // Instruction de livraison
                        Ligne2 += LSalesInvHeader."Ship-to E-mail" + Sep;  // Email
                        Ligne2 += _LTelFixe + Sep;
                        Ligne2 += _LTelGSM + Sep;
                        Ligne2 += LSalesInvHeader."Shipping Agent Code" + Sep;
                        Ligne2 += _LCodePresta + Sep; // Code Produit;
                        Ligne2 += LSalesInvHeader."Code point relai" + Sep;  // Point relais
                        Ligne2 += LSalesInvHeader."Ship-to Country/Region Code" + Sep;
                        Ligne2 += CONVERTSTR(FORMAT(ROUND(LPoidsNet, 0.01)), ',', '.') + Sep; // Poids Net
                        IF GestionExpedition.PaysHorsCEE(LSalesInvHeader."Ship-to Country/Region Code") THEN  // EXPORT
                            Ligne2 += '1' + Sep
                        ELSE
                            Ligne2 += '0' + Sep;
                        Ligne2 += '10' + Sep; // VALEUR DECLAREE -> Vu avec Frère Alexis toujours 10 pour le moment
                        Ligne2 += '000000' + Sep;  // N° Tarifaire  -> Vu avec Frère Alexis toujours 000000
                                                   // FBO le 09-06-2017 : FE20170503
                        Ligne2 += LSalesInvHeader."Ref Cde Prestashop" + Sep;
                        // FIN FBO le 09-06-2017

                        // AD Le 11-07-2016
                        Ligne := FctEDI.PurgeAccents(Ligne);
                        Ligne2 := FctEDI.PurgeAccents(Ligne2);
                        // FIN AD Le 11-07-2016

                        FileContent += (Ligne + Ligne2);
                        LLineNo += 1;
                    END ELSE
                        FileContent += (
                             COPYSTR(LSalesInvHeader."No.", STRLEN(LSalesInvHeader."No.") - 5, 6) + Sep +
                             LCClient + Sep +
                             COPYSTR(FctEDI.PurgeAddresse(LSalesInvHeader."Ship-to Name"), 1, 26) + Sep +
                             COPYSTR(FctEDI.PurgeAddresse(LSalesInvHeader."Ship-to County"), 1, 30) + Sep +
                             COPYSTR(FctEDI.PurgeAddresse(LSalesInvHeader."Ship-to Address"), 1, 30) + Sep +
                             COPYSTR(FctEDI.PurgeAddresse(LSalesInvHeader."Ship-to Address 2"), 1, 30) + Sep +
                             LSalesInvHeader."Ship-to Post Code" + Sep +
                             COPYSTR(FctEDI.PurgeAddresse(LSalesInvHeader."Ship-to City"), 1, 24) + Sep +
                             LSalesInvHeader."Ship-to E-mail" + Sep +
                             FctEDI.PurgeAddresse(LDeLaPart) + Sep +
                             LInvoiceLine."No." + Sep +
                             CONVERTSTR(FORMAT(LInvoiceLine.Quantity), ',', '.') + Sep +
                             CONVERTSTR(FORMAT(ROUND(LPoidsBrut, 0.01)), ',', '.') + Sep);
                UNTIL LInvoiceLine.NEXT() = 0;
            end;

            trigger OnPostDataItem()
            var
                LNoLot: Code[40];
                TempBlob: Codeunit "Temp Blob";
                OutStr: OutStream;
                InStr: InStream;
            begin
                // FichierPicking.CLOSE;

                LNoLot := "Sales Invoice Header".GETFILTER("Lot Validation VPC");

                IF NouveauFormat THEN LNoLot := 'NVFORMAT_' + LNoLot;

                // FileMngt.MoveFile(FileMngt.DownloadTempFile(NomFichier), WhseSetup."Dossier Armoire Picking" + '\' + FileMngt.GetFileName(LNoLot) + '.FAC');
                TempBlob.CreateOutStream(OutStr);
                OutStr.WriteText(FileContent);
                TempBlob.CreateInStream(InStr);

                DownloadFromStream(InStr, 'Download', '', 'All Files (*.*)|*.*', NomFichier);

                MESSAGE('Export terminé !');
            end;

            trigger OnPreDataItem()
            begin
                // Export des lignes dans un fichier
                Sep := '|';
                WhseSetup.GET();
                WhseSetup.TESTFIELD("Dossier Armoire Picking");

                FileContent := '';

                // NomFichier := FileMngt.ServerTempFileName('txt');
                NomFichier := "Sales Invoice Header"."No." + '_' + Format(CurrentDateTime) + '.txt';

                // FichierPicking.CREATE(NomFichier);
                // FichierPicking.TEXTMODE(TRUE);
                NoLigneFichier := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Nouveau Format"; NouveauFormat)
                {
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        NouveauFormat := TRUE;
    end;

    trigger OnPreReport()
    begin
        IF "Sales Invoice Header".GETFILTER("Lot Validation VPC") = '' THEN
            ERROR('Un Lot doit être renseigné !');
    end;

    var
        TmpExport: Record "Export Armoire picking" temporary;
        FileMngt: Codeunit "File Management";
        ESK001: Label '';
        ESK002: Label 'De la part de : %1';
        FichierPicking: File;
        Sep: Text[1];
        NomFichier: Text;
        WhseSetup: Record "Warehouse Setup";
        GestionExpedition: Codeunit "Gestion Expeditions";
        FctEDI: Codeunit "Fonction EDI";
        NouveauFormat: Boolean;
        TextTelSeptFONS: Label '04 70 48 14 70';
        NoLigneFichier: Integer;
        AfsMgt: Codeunit AfsMgt;
        FileContent: Text;
}

