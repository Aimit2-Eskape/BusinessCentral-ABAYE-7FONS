tableextension 50095 "Sales Header" extends "Sales Header" //36
{
    fields
    {
        Modify("Sell-to Customer No.")
        {
            TableRelation = Customer."No." where("Nature Commande" = field("Nature Commande"),
                                                Blocked = const(" "),
                                                "A Supprimer" = const(false));
            Description = 'AD Le 15-09-2015 => 7FONS -> FAlexi -> Lié au type de document';
        }
        Modify("Sell-to County")
        {
            Caption = 'Sell-to County';
        }
        Modify("Ship-to County")
        {
            Caption = 'Ship-to County';
        }
        field(50000; "Afficher Texte Centrale"; Boolean)
        {
            Description = 'AD Le 06-11-201 => SAVEBAG';
            Caption = 'Afficher Texte Centrale';
        }
        field(50001; "Date départ"; Date)
        {
            Description = 'ANI Le 28-11-2014 => SAVEBAG';
            Caption = 'Date départ';
        }
        field(50009; "Canal Création VPC"; Option)
        {
            Description = 'AD Le 17-07-2015 => 7FONS';
            OptionMembers = Manuel,LAD,Web;
            Caption = 'Canal Création VPC';
        }
        field(50010; "Nature Commande"; Option)
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            OptionMembers = "V.P.C.","Détaillant",Export;
            Caption = 'Nature Commande';
        }
        field(50012; "Facture Dans le Colis"; Boolean)
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            Caption = 'Facture Dans le Colis';
        }
        field(50014; Particule; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS';
            Editable = false;
            TableRelation = "VN Generals Parameters".Code where(Type = const('CLI_PARTICULE'));
            Caption = 'Particule';
        }
        field(50015; "Nom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Nom Personne';
        }
        field(50016; "Prénom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Prénom Personne';
        }
        field(50017; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            Description = 'ANI Le 30-03-2016 : FE20160316';
            ExtendedDatatype = PhoneNo;
        }
        field(50018; "GSM No."; Text[30])
        {
            Caption = 'Mobile Phone No.';
            Description = 'ANI Le 30-03-2016 : FE20160316';
            ExtendedDatatype = PhoneNo;
        }
        field(50019; "Solde Précédent"; Decimal)
        {
            Description = 'FB LE 01-07-2015 => 7FONS';
            Caption = 'Solde Précédent';
        }
        field(50020; "Montant paiement"; Decimal)
        {
            Description = 'FB LE 01-07-2015 => 7FONS';
            Caption = 'Montant paiement';
        }
        field(50021; "Format Etiquette Expédition"; Code[10])
        {
            Description = 'AD Le 05-01-2014 => SAVEBAG';
            TableRelation = "VN Generals Parameters".Code where(Type = const('ETQ_EXP'));
            Caption = 'Format Etiquette Expédition';
        }
        field(50022; "E-Mail"; Text[100])
        {
            Description = 'ANI Le 07-04-2016 : FE20160316';
            Caption = 'E-Mail';
        }
        field(50030; "Contient Article fromage"; Boolean)
        {
            CalcFormula = exist("Sales Line" where("Document Type" = field("Document Type"),
                                                    "Document No." = field("No."),
                                                    Type = const(Item),
                                                    "Type Produit" = CONST(Fromage)
                                                    ));
            Description = 'AD Le 19-06-2015 => 7FONS';
            FieldClass = FlowField;
            Caption = 'Contient Article fromage';
        }
        field(50035; "--- LAD ---"; Integer)
        {
            Description = 'AD Le 28-07-2015 => 7FON -> DONNEES LAD';
            Enabled = false;
            Caption = '--- LAD ---';
        }
        field(50036; "Lot Intégration LAD"; Code[20])
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            TableRelation = "Lot VPC";
            Caption = 'Lot Intégration LAD';
        }
        field(50040; "Mt Avant Port LAD"; Decimal)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Mt Avant Port LAD';
        }
        field(50041; "Mt Port LAD"; Decimal)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Mt Port LAD';
        }
        field(50042; "Mt A Payer LAD"; Decimal)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Mt A Payer LAD';
        }
        field(50043; "Mt Remise LAD"; Decimal)
        {
            Description = 'AD Le 05-01-2016 => 7FONS';
            Caption = 'Mt Remise LAD';
        }
        field(50045; "Date Numérisation LAD"; Date)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Date Numérisation LAD';
        }
        field(50046; "Adresse Stockage Fichier LAD"; Text[30])
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Adresse Stockage Fichier LAD';
        }
        field(50047; "Nom Fichier LAD"; Text[70])
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Caption = 'Nom Fichier LAD';
        }
        field(50059; "--- FIN LAD ---"; Integer)
        {
            Description = 'AD Le 28-07-2015 => 7FON -> DONNEES LAD';
            Enabled = false;
            Caption = '--- FIN LAD ---';
        }
        field(50060; "Lot Validation VPC"; Code[20])
        {
            Description = 'AD Le 27-07-2015, ANI Le 23-03-2016';
            TableRelation = "Lot VPC"."No Lot" where("Type Lot" = const(Validation),
                                                      Archived = const(false));
            Caption = 'Lot Validation VPC';
        }
        field(50062; "Vérification VPC OK"; Boolean)
        {
            Description = 'AD Le 21-10-2015';
            Caption = 'Vérification VPC OK';

        }
        field(50063; "Rang Impression"; Integer)
        {
            Description = 'AD Le 21-10-2015 => 7FONS';
            Caption = 'Rang Impression';
        }
        field(50064; "Groupe 1 Impression Facture"; Boolean)
        {
            Description = 'AD Le 21-10-2015 => 7FONS';
            Caption = 'Groupe 1 Impression Facture';
        }
        field(50065; "Date Vérification VPC"; Date)
        {
            Description = 'AD Le 21-03-2016';
            Editable = false;
            Caption = 'Date Vérification VPC';
        }
        field(50066; "Heure Vérification VPC"; Time)
        {
            Description = 'AD Le 21-03-2016';
            Editable = false;
            Caption = 'Heure Vérification VPC';
        }
        field(50067; "Utilisateur Vérification VPC"; Code[50])
        {
            Description = 'AD Le 21-03-2016';
            Editable = false;
            Caption = 'Utilisateur Vérification VPC';
        }
        field(50068; "Date PDF Print"; Date)
        {
            Caption = 'Date Impression PDF';
            Description = 'ANI Le 24-03-2016 : FE20160316';
            Enabled = false;
        }
        field(50069; "Ref Cde Prestashop"; Text[30])
        {
            Description = 'FBO le 09-06-2017 : FE20170503';
            Caption = 'Ref Cde Prestashop';
        }
        field(50780; "--- WEB ---"; Integer)
        {
            Description = 'AD Le 28-07-2015 => 7FON -> DONNEES WEB';
            Enabled = false;
            Caption = '--- WEB ---';
        }
        field(50782; Id_card; Text[20])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Id_card';
        }
        field(50783; "Code point relai"; Code[20])
        {
            Caption = 'Code point Relais';
            Description = 'PRESTASHOP';
        }
        field(50784; "Id Prestashop"; Integer)
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Id Prestashop';
        }
        field(50785; "Nom Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Nom Livraison Web';
        }
        field(50786; "Adresse Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Adresse Livraison Web';
        }
        field(50787; "Adresse 2 Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Adresse 2 Livraison Web';
        }
        field(50788; "Code Postal Livraison Web"; Text[10])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Code Postal Livraison Web';
        }
        field(50789; "Ville Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Ville Livraison Web';
        }
        field(50790; "Pays Livraison Web"; Text[10])
        {
            Description = 'PRESTASHOP';
            Caption = 'Pays Livraison Web';
        }
        field(50791; "Adresse 3 Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Caption = 'Adresse 3 Livraison Web';
        }
        field(50799; "--- FIN WEB ---"; Integer)
        {
            Description = 'AD Le 28-07-2015 => 7FON -> DONNEES WEB';
            Enabled = false;
            Caption = '--- FIN WEB ---';
        }

        field(50620; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'Adresse de facturation';
            TableRelation = Customer;
        }

        field(50657; "Ship-to GSM No."; Text[30])
        {
            Caption = 'Mobile Phone No.';
            Description = 'AD Le 11-07-2016 => 7FONS';
            ExtendedDatatype = PhoneNo;
        }
        field(50100; "Scénario paiement"; Code[20])
        {
            Description = 'ESKVN1.0 Gestion des LCR';
            TableRelation = "Payment Class";
            Caption = 'Scénario paiement';
        }
        field(60700; "EDI Document"; Boolean)
        {
            Caption = 'Document EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60701; "EDI Document No."; Code[20])
        {
            Caption = 'N° Document EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60710; "EDI Integration Date"; Date)
        {
            Caption = 'Date d''intégration EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60711; "EDI Integration Time"; Time)
        {
            Caption = 'Heure d''intégration EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60712; "EDI Integration User"; Code[30])
        {
            Caption = 'Utilisateur d''intégration EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60720; "EDI AR Generate"; Boolean)
        {
            Caption = 'AR EDI Généré';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60721; "EDI AR Date"; Date)
        {
            Caption = 'Date AR EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60722; "EDI AR Time"; Time)
        {
            Caption = 'Heure AR EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60723; "EDI AR User"; Code[20])
        {
            Caption = 'Utilisateur AR EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60730; "EDI Exportation"; Boolean)
        {
            Caption = 'Exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60731; "EDI Exportation Date"; Date)
        {
            Caption = 'Date d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60732; "EDI Exportation Time"; Time)
        {
            Caption = 'Heure d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60733; "EDI Exportation User"; Code[30])
        {
            Caption = 'Utilisateur d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60734; "EDI Exportation Code"; Code[20])
        {
            Caption = 'Code d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
            Enabled = false;
        }
        field(60735; "EDi Source Invoice No."; Code[20])
        {
            Caption = 'N° Facture Edi d''origine';
            Description = 'ESKVN1.0 -> EDI -> Pour définir la facture d''origine dans les avoirs';
            TableRelation = "Sales Invoice Header"."No." where("Sell-to Customer No." = field("Sell-to Customer No."));
            ValidateTableRelation = false;
        }
    }
    keys
    {
        key(Key1; "Date Vérification VPC")
        {
        }
        key(Key2; "Heure Vérification VPC")
        {
        }
    }
}
