tableextension 50013 "Sales Cr.Memo Header" extends "Sales Cr.Memo Header" //114
{
    fields
    {
        field(50000; "Afficher Texte Centrale"; Boolean)
        {
            Description = 'ANI Le 07-01-2015 => SAVEBAG';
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
        field(50019; "Solde Précédent"; Decimal)
        {
            Description = 'FB LE 01-07-2015 => 7FONS';
            Caption = 'Solde Précédent';
        }
        field(50020; "Montant paiement"; Decimal)
        {
            Description = 'FB LE 01-07-2015 => 7FONS';
            Enabled = false;
            Caption = 'Montant paiement';
        }
        field(50021; "Format Etiquette Expédition"; Code[10])
        {
            Description = 'AD Le 05-01-2014 => SAVEBAG';
            Editable = false;
            Enabled = false;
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
            CalcFormula = exist("Sales Cr.Memo Line" where("Document No." = field("No."),
                                                            Type = const(Item),
                                                            "Type Produit" = const(Fromage)));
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
            Enabled = false;
            Caption = 'Mt Avant Port LAD';
        }
        field(50041; "Mt Port LAD"; Decimal)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Enabled = false;
            Caption = 'Mt Port LAD';
        }
        field(50042; "Mt A Payer LAD"; Decimal)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Enabled = false;
            Caption = 'Mt A Payer LAD';
        }
        field(50045; "Date Numérisation LAD"; Date)
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Enabled = false;
            Caption = 'Date Numérisation LAD';
        }
        field(50046; "Adresse Stockage Fichier LAD"; Text[30])
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Enabled = false;
            Caption = 'Adresse Stockage Fichier LAD';
        }
        field(50047; "Nom Fichier LAD"; Text[70])
        {
            Description = 'AD Le 07-07-2015 => 7FONS';
            Editable = false;
            Enabled = false;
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
            Description = 'AD Le 27-07-2015';
            TableRelation = "Lot VPC"."No Lot" where("Type Lot" = const(Validation));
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
            Enabled = false;
            Caption = 'Date Vérification VPC';
        }
        field(50066; "Heure Vérification VPC"; Time)
        {
            Description = 'AD Le 21-03-2016';
            Editable = false;
            Enabled = false;
            Caption = 'Heure Vérification VPC';
        }
        field(50067; "Utilisateur Vérification VPC"; Code[50])
        {
            Description = 'AD Le 21-03-2016';
            Editable = false;
            Enabled = false;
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
        field(50782; Id_card; Text[30])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Id_card';
        }
        field(50783; "Code point relai"; Code[20])
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Code point relai';
        }
        field(50784; "Id Prestashop"; Integer)
        {
            Description = 'PRESTASHOP';
            Editable = false;
            Caption = 'Id Prestashop';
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
            Editable = false;
            ExtendedDatatype = PhoneNo;
        }
        field(50100; "Scénario paiement"; Code[20])
        {
            TableRelation = "Payment Class";
            Caption = 'Scénario paiement';
        }
        field(60730; "EDI Exportation"; Boolean)
        {
            Caption = 'Exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60731; "EDI Exportation Date"; Date)
        {
            Caption = 'Date d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60732; "EDI Exportation Time"; Time)
        {
            Caption = 'Heure d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60733; "EDI Exportation User"; Code[30])
        {
            Caption = 'Utilisateur d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(60734; "EDI Exportation Code"; Code[20])
        {
            Caption = 'Code d''exportation EDI';
            Description = 'ESKVN1.0 -> EDI';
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
        key(Key1; "Rang Impression")
        {
        }
    }
}

