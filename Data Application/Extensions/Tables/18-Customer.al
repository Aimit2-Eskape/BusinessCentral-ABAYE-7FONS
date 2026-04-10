tableextension 50036 Customer extends Customer //18
{
    fields
    {
        field(50000; "Centrale regionale"; Code[10])
        {
            Caption = 'Centrale regionale';
        }
        field(50001; "B.L. valorisé"; Boolean)
        {
            Caption = 'B.L. valorisé';
        }
        field(50002; "Canal Création"; Option)
        {
            Description = 'AD Le 17-07-2015 => 7FONS';
            OptionMembers = Manuel,LAD,Web;
            Caption = 'Canal Création';
        }
        field(50003; "Centrale Nationale"; Code[3])
        {
            Caption = 'Centrale Nationale';
        }
        field(50004; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            DecimalPlaces = 2 : 2;
            Description = 'AD Le 15-09-2015 => 7FONS -> Commision au client';
            MaxValue = 100;
            MinValue = 0;
        }
        field(50006; "Sous centrale nationale"; Code[2])
        {
            Caption = 'Sous centrale nationale';
        }
        field(50008; "Code EDI"; Code[15])
        {
            Caption = 'Code EDI';
        }
        field(50009; "Code Fichier DESADV"; Code[13])
        {
            Caption = 'Code Fichier DESADV';
        }
        field(50010; "Code Fichier INVOICE"; Code[13])
        {
            Caption = 'Code Fichier INVOICE';
        }
        field(50011; SIREN; Text[20])
        {
            Caption = 'SIREN';
        }
        field(50012; "Lot Intégration LAD"; Code[20])
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            Caption = 'Lot Intégration LAD';
        }
        field(50015; "Mailing Information"; Boolean)
        {
            Caption = 'Info mailing';
            Description = 'SID';
            InitValue = true;
        }
        field(50017; "Divers Informix"; Text[250])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Editable = false;
            Caption = 'Divers Informix';
        }
        field(50018; "Message Informix"; Text[50])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Editable = false;
            Caption = 'Message Informix';
        }
        field(50019; "Doublon Vérifié"; Boolean)
        {
            Description = 'AD Le 28-12-2015 => 7FONS';
            Caption = 'Doublon Vérifié';
        }
        field(50020; Particule; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLI_PARTICULE'));
            Caption = 'Particule';
        }
        field(50021; "Nom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
            Caption = 'Nom Personne';
        }
        field(50022; "Prénom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
            Caption = 'Prénom Personne';
        }
        field(50023; "GSM No."; Text[30])
        {
            Caption = 'Phone No.';
            Description = 'AD Le 06-07-2015 => 7FONS';
            ExtendedDatatype = PhoneNo;
        }
        field(50025; "Nature Commande"; Option)
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            OptionMembers = "V.P.C.","Détaillant",Export;
            Caption = 'Nature Commande';
        }
        field(50030; "No. of Reminders"; Integer)
        {
            CalcFormula = Count("Issued Reminder Header" WHERE("Customer No." = FIELD("No.")));
            Caption = 'Nb of reminders';
            Description = 'GB Le 10-08-2017 => Ticket 25372';
            FieldClass = FlowField;
            Editable = false;
        }
        field(50040; "No Client Web"; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS';
            Caption = 'No Client Web';
        }
        field(50045; "Source Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            Description = 'AD Le 16-09-2015 => 7FONS -> Campagne d''origine de la création du client';
            TableRelation = Campaign;
        }
        field(50050; "Date Première Facture"; Date)
        {
            CalcFormula = Min("Cust. Ledger Entry"."Posting Date" WHERE("Customer No." = FIELD("No."),
                                                                         "Document Type" = CONST(Invoice)));
            Description = 'AD Le 22-10-2015 => 7FONS -> Flowfield';
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Date Première Facture';
        }
        field(50051; "Date Dernière Facture"; Date)
        {
            CalcFormula = Max("Cust. Ledger Entry"."Posting Date" WHERE("Customer No." = FIELD("No."),
                                                                         "Document Type" = CONST(Invoice)));
            Description = 'AD Le 22-12-2015 => 7FONS -> Flowfield';
            FieldClass = FlowField;
            Caption = 'Date Dernière Facture';
        }
        field(50052; "Nbre Facture Comptabilisée"; Integer)
        {
            CalcFormula = Count("Cust. Ledger Entry" WHERE("Customer No." = FIELD("No."),
                                                            "Document Type" = CONST(Invoice)));
            Description = 'AD Le 22-12-2015 => 7FONS -> Flowfield sur la compta car avant NAV, on a que la compta';
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Nbre Facture Comptabilisée';
        }
        field(50054; "Date commentaire"; Date)
        {
            CalcFormula = Max("Comment Line".Date WHERE("Table Name" = CONST(Customer),
                                                         "No." = FIELD("No.")));
            Description = 'FBO le 07-06-2017 => FE20170503';
            FieldClass = FlowField;
            Caption = 'Date commentaire';
        }
        field(50055; "Ligne 1 Commentaire"; Text[80])
        {
            CalcFormula = Lookup("Comment Line".Comment WHERE("Table Name" = CONST(Customer),
                                                               "No." = FIELD("No."),
                                                               Date = FIELD("Date commentaire")));
            Description = 'AD Le 27-01-2016 => 7FONS -> Première ligne commentaire Client';
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Ligne 1 Commentaire';
        }
        field(50060; "A Supprimer"; Boolean)
        {
            Description = 'AD Le 21-12-2015 => 7FONS';
            Caption = 'A Supprimer';
        }
        field(50061; "Pas de circulaire"; Boolean)
        {
            Description = 'AD Le 21-12-2015 => 7FONS';
            Caption = 'Pas de circulaire';
        }
        field(50062; "Pas de diffusion"; Boolean)
        {
            Description = 'AD Le 21-12-2015 => 7FONS';
            Caption = 'Pas de diffusion';
        }
        field(50063; "Retour 1"; Boolean)
        {
            Description = 'AD Le 21-12-2015 => 7FONS';
            Caption = 'Retour 1';
        }
        field(50064; "Retour 2"; Boolean)
        {
            Description = 'AD Le 21-12-2015 => 7FONS';
            Caption = 'Retour 2';
        }
        field(50065; "Nb Circulaire par An"; Integer)
        {
            Description = 'AD Le 21-12-2015 => 7FONS';
            InitValue = 5;
            MinValue = 0;
            Caption = 'Nb Circulaire par An';
        }
        field(50070; "Default Ship-to Code"; Code[10])
        {
            Caption = 'Ship-to Code';
            Description = 'ANI Le 16-09-2016 => FE20160906';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("No."));
        }
        field(50071; "Alerte Solde échu"; Option)
        {
            Description = 'FBO le 07-06-2017 => FE20170503';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Oui,Non;
            Caption = 'Alerte Solde échu';
        }
        field(50072; "Date première facture échue"; Date)
        {
            CalcFormula = Min("Cust. Ledger Entry"."Posting Date" WHERE("Customer No." = FIELD("No."),
                                                                         "Document Type" = CONST(Invoice),
                                                                         "Remaining Amt. (LCY)" = FILTER(> 0)));
            Description = 'FBO le 07-06-2017 => FE20170503';
            FieldClass = FlowField;
            Caption = 'Date première facture échue';
        }
        field(50073; "Tolerance Echeance Web"; Integer)
        {
            Description = 'GR Le 24-07-2017 => FE20170512';
            Caption = 'Tolerance Echeance Web';
        }
        field(50100; "No. Der. Cde. ADV Ifx"; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'No. Der. Cde. ADV Ifx';
        }
        field(50101; "Date Der. Cde. ADV Ifx"; Date)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Date Der. Cde. ADV Ifx';
        }
        field(50102; "Nb. Point Cadeau ADV Ifx"; Integer)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Nb. Point Cadeau ADV Ifx';
        }
        field(50103; "Origine 1ere Cde. ADV Ifx"; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Origine 1ere Cde. ADV Ifx';
        }
        field(50104; "Origine Cde ADV Ifx"; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Origine Cde ADV Ifx';
        }
        field(50105; "Date Der. Tarif Adv"; Date)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Date Der. Tarif Adv';
        }
        field(50106; "Nb Cde ADV Ifx"; Integer)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Nb Cde ADV Ifx';
        }
        field(50107; "Ca An ADV Ifx"; Decimal)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Ca An ADV Ifx';
        }
        field(50108; "Code Nature Cde"; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Code Nature Cde';
        }
        field(50109; "Année Première Facture ADV Ifx"; Integer)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Année Première Facture ADV Ifx';
        }
        field(50110; "Port Obligatoire"; Boolean)
        {
            Description = 'GB Le 27-10-2016 => FE20161003';
            Caption = 'Port Obligatoire';
        }
        field(50111; "Email Facturation"; Text[250])
        {
            Description = 'GR le 08-11-2016';
            Caption = 'Email Facturation';
        }
        field(50112; "Date Dernière Facture DO"; Date)
        {
           FieldClass = FlowField;
            CalcFormula=Max("Cust. Ledger Entry"."Posting Date" WHERE ("Sell-to Customer No."=FIELD("No."),
                                                                                                             "Document Type"=CONST(Invoice)));
            Caption = 'Date Dernière Facture DO';
        }
        field(50200; "Solde SADV"; Decimal)
        {
            Caption = 'Solde SADV';
        }
        field(50299; "Identifiant PrestaShop"; Code[10])
        {
            Description = 'AD Le 16-04-2014 => PrestaShop ->';
            Caption = 'Identifiant PrestaShop';
        }

        field(50620; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'ESKVN1.0,Adresse de facturation';
            TableRelation = Customer;
        }
        field(60037; "Coef Sales Commission"; Decimal)
        {
            Caption = 'Sales Commission';
            Description = 'AD Le 21-12-2015';
            InitValue = 1;
            MinValue = 0;
        }
        field(60049; "Prise rdv transport"; Boolean)
        {
            Description = 'ESKVN1.0 => Gestion du transport';
            Caption = 'Prise rdv transport';
        }
        field(60208; "Code APE"; Code[10])
        {
            Caption = 'Code APE';
            Description = 'ESKVN1.0';
        }
        field(60210; "Centrale Code"; Code[10])
        {
            Caption = 'Code Centrale';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLI_CENTRAL'));
        }
        field(60700; "Customer EDI Code"; Code[20])
        {
            Caption = 'Code EDI Client';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60701; "Customer EDI Code 2"; Code[20])
        {
            Caption = 'Code EDI Client 2';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60705; "Code AR EDI"; Code[10])
        {
            Description = 'ESKVN1.0 -> EDI';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FIC_EDI'));
            Caption = 'Code AR EDI';
        }
        field(60706; "Date Début Export AR EDI"; Date)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'Date Début Export AR EDI';
        }
        field(60710; "Code Livraison EDI"; Code[10])
        {
            Description = 'ESKVN1.0 -> EDI';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FIC_EDI'));
            Caption = 'Code Livraison EDI';
        }
        field(60711; "Date Début Export Livr. EDI"; Date)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'Date Début Export Livr. EDI';
        }
        field(60713; "No. Récépissé obligatoire"; Boolean)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'No. Récépissé obligatoire';
        }
        field(60714; "Export Format Liste Colisage"; Boolean)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'Export Format Liste Colisage';
        }
        field(60720; "Code Facturation EDI"; Code[10])
        {
            Description = 'ESKVN1.0 -> EDI';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('FIC_EDI'));
            Caption = 'Code Facturation EDI';
        }
        field(60721; "Date Début Export Facture EDI"; Date)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'Date Début Export Facture EDI';
        }
        field(60725; "Adresse Edi Spécifique"; Boolean)
        {
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
            Caption = 'Adresse Edi Spécifique';
        }
        field(60726; "EDI Name"; Text[50])
        {
            Caption = 'Name';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60727; "EDI Name 2"; Text[50])
        {
            Caption = 'Name 2';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60728; "EDI Address"; Text[50])
        {
            Caption = 'Address';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60729; "EDI Address 2"; Text[50])
        {
            Caption = 'Address 2';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60730; "EDI City"; Text[30])
        {
            Caption = 'City';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60731; "EDI Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
            TableRelation = "Country/Region";
        }
        field(60732; "EDI Post Code"; Code[20])
        {
            Caption = 'Post Code';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(60735; "Stopper Impression Facture"; Boolean)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'Stopper Impression Facture';
        }
        field(60736; "Envoyer Les Avoirs par EDI"; Boolean)
        {
            Description = 'ESKVN1.0 -> EDI';
            Caption = 'Envoyer Les Avoirs par EDI';
        }
        field(60800; "Creation User Code"; Code[20])
        {
            Caption = 'Creation User Code';
            Description = 'TRACABILITE ENREGISTREMENT';
            Editable = false;
            Enabled = false;
        }
        field(60801; "Creation  Date"; Date)
        {
            Caption = 'Creation  Date';
            Description = 'TRACABILITE ENREGISTREMENT';
            Editable = false;
        }
        field(60802; "Create Time"; Time)
        {
            Caption = 'Create Time';
            Description = 'TRACABILITE ENREGISTREMENT';
            Editable = false;
            Enabled = false;
        }
        field(60805; "Modifation User Code"; Code[20])
        {
            Caption = 'Modifation User Code';
            Description = 'TRACABILITE ENREGISTREMENT';
            Editable = false;
            Enabled = false;
        }
        field(60810; "Import Dataport"; Boolean)
        {
            Description = 'MC Le 16-01-2014 => GDI -> Import des nouveaux clients';
            Enabled = false;
            Caption = 'Import Dataport';
        }
        field(68006; "Modify Date"; Date)
        {
            Caption = 'Modify Date';
            Description = 'TRACABILITE ENREGISTREMENT';
            Editable = false;
            Enabled = false;
        }
        field(68007; "Modify Time"; Time)
        {
            Caption = 'Modify Time';
            Description = 'TRACABILITE ENREGISTREMENT';
            Editable = false;
            Enabled = false;
        }
        field(90000; "OLD Blocked"; Option)
        {
            Caption = 'Blocked';
            Description = 'Eskape pour reprise';
            OptionCaption = ' ,Ship,Invoice,All';
            OptionMembers = " ",Ship,Invoice,All;
        }
        field(98000; "Recup. Données"; Boolean)
        {
            Description = 'AD Le 29-04-2015 => Pour marquer les données récupérées';
            Caption = 'Recup. Données';
        }
        field(98001; "Pb Données"; Text[100])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Pb Données';
        }
        field(98002; "Import du 03032016"; Boolean)
        {
            Caption = 'Import du 03032016';
        }
        field(98003; "Upd Source Campaign No."; Boolean)
        {
            Description = 'ANI Le 19-04-2016 => ticket 9911';
            Caption = 'Upd Source Campaign No.';
        }
        field(98004; "OLD Stat Cust 1"; Code[10])
        {
            CaptionClass = '9,1,1';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('CLSTAT1'));
            Caption = 'OLD Stat Cust 1';
        }
    }
    keys
    {
        /*TODO
        key(Key1; "Nom Personne", "Prénom Personne", "Post Code")
        {
        }
        */
    }
    fieldgroups
    {
        addlast(DropDown; "Search Name", "Nom Personne", "Prénom Personne") { }
    }

}