tableextension 50087 "Sales & Receivables Setup" extends "Sales & Receivables Setup" //311
{
    // // ANI Le 24-03-2016 : FE20160316 => Chemin d'accès dossier PDF facture vente
    fields
    {
        field(50000; "Seuil pour etq. colis"; Integer)
        {
            Description = 'AD Le 18-12-2014 => SAVEBAG';
            Caption = 'Seuil pour etq. colis';
        }
        field(50001; "Modèle Client Création LAD"; Code[20])
        {
            Description = 'AD Le 06-07-2015 => 7FON -> Import Données LAD';
            TableRelation = "Config. Template Header".Code where("Table ID" = const(18));
            Caption = 'Modèle Client Création LAD';
        }
        field(50002; "Code produit catalogue LAD"; Code[20])
        {
            Description = 'AD Le 06-07-2015 => 7FON -> Import Données LAD';
            TableRelation = Item;
            Caption = 'Code produit catalogue LAD';
        }
        field(50003; "Code Ressource Port LAD"; Code[20])
        {
            Description = 'AD Le 06-07-2015 => 7FON -> Import Données LAD';
            TableRelation = Resource;
            Caption = 'Code Ressource Port LAD';
        }
        field(50004; "Code Ressource Remise LAD"; Code[20])
        {
            Description = 'AD Le 05-01-2015 => 7FON -> Import Données LAD';
            TableRelation = Resource;
            Caption = 'Code Ressource Remise LAD';
        }
        field(50005; "Default Web Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            Description = 'AD Le 04-01-2015 => 7FON -> Ne de campagne pour les commandes Web sans campagne';
            TableRelation = Campaign;
        }
        field(50006; "Code produit bon cde LAD"; Code[20])
        {
            Description = 'AD Le 31-01-2016 => 7FON -> Import Données LAD';
            TableRelation = Item;
            Caption = 'Code produit bon cde LAD';
        }
        field(50007; "Default Cust Web Campaign No."; Code[20])
        {
            Caption = 'N° campagne Defaut client Web';
            Description = 'AD Le 08-03-2016 => 7FON -> Code Campagne pour les nouveaux client venant du Web';
            TableRelation = Campaign;
        }
        field(50010; "Lot LAD Nos."; Code[10])
        {
            Caption = 'Posted Prepmt. Cr. Memo Nos.';
            Description = 'AD Le 06-07-2015 => 7FON -> Import Données LAD';
            TableRelation = "No. Series";
        }
        field(50020; "Lot Validation VPC Nos."; Code[10])
        {
            Caption = 'Posted Prepmt. Cr. Memo Nos.';
            Description = 'AD Le 06-07-2015 => 7FON -> Validation Factures VPC';
            TableRelation = "No. Series";
        }
        field(50024; "Chemin Fichier LAD"; Text[200])
        {
            Description = 'AD Le 06-07-2015 => 7FON -> Dossier ou sont stockés les fichiers de la LAD à intégrer';
            Caption = 'Chemin Fichier LAD';
        }
        field(50025; "Chemin Image LAD"; Text[200])
        {
            Description = 'AD Le 28-12-2015 => 7FON -> Dossier ou sont stockés les fichiers de la LAD';
            Caption = 'Chemin Image LAD';
        }
        field(50030; "Période Vérif. dernier Doc"; DateFormula)
        {
            Description = 'AD Le 22-10-2015 => 7FON -> Pour vérifier si déja un document dans la période';
            Caption = 'Période Vérif. dernier Doc';
        }
        field(50031; "Période récupération cde Prest"; DateFormula)
        {
            Description = 'FBO le 28-07-2017 => Limiter la recherche pour l''intégration des cde Prestashop';
            Caption = 'Période récupération cde Prest';
        }
        field(50050; "Texte Pied BL Commerçants"; Text[250])
        {
            Description = 'AD Le 26-04-2016 => 7FON ->';
            Caption = 'Texte Pied BL Commerçants';
        }
        field(50051; "Texte Pied Facture Commerçants"; Text[250])
        {
            Description = 'AD Le 26-04-2016 => 7FON ->';
            Caption = 'Texte Pied Facture Commerçants';
        }
        field(50060; "Poids Limite Messagerie"; Decimal)
        {
            Description = 'AD Le 11-07-2016 => 7FON -> Pour limite pour utiliser le transporteur Normal';
            Caption = 'Poids Limite Messagerie';
        }
        field(50061; "Transporteur Messagerie"; Code[10])
        {
            Description = 'AD Le 11-07-2016 => 7FON -> transporteur Normal';
            TableRelation = "Shipping Agent";
            Caption = 'Transporteur Messagerie';
        }
        field(50062; "Prestation Messagerie"; Code[10])
        {
            Description = 'AD Le 11-07-2016 => 7FON -> transporteur Normal';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Transporteur Messagerie"));
            Caption = 'Prestation Messagerie';
        }
        field(50070; "Transporteur si mobile"; Code[10])
        {
            Description = 'ANI Le 18-10-2016 FE20161003 : Gestion téléphone DPD (Ticket 15470)';
            TableRelation = "Shipping Agent";
            Caption = 'Transporteur si mobile';
        }
        field(50100; "Fichier client"; Text[250])
        {
            Caption = 'Fichier client';
        }
        field(50101; "Fichier Compta"; Text[250])
        {
            Caption = 'Fichier Compta';
        }
        field(50102; "Fichier reglement"; Text[250])
        {
            Caption = 'Fichier reglement';
        }
        field(50103; "Modéle feuille compta"; Code[10])
        {
            TableRelation = "Gen. Journal Template";
            Caption = 'Modéle feuille compta';
        }
        field(50104; "Feuille compta"; Code[10])
        {
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Modéle feuille compta"));
            Caption = 'Feuille compta';
        }
        field(50110; "Sales Inv. PDF Folder Path"; Text[250])
        {
            Caption = 'Chemin d''accès dossier PDF facture vente';
            Description = 'ANI Le 24-03-2016 : FE20160316';
        }
        field(50502; "Racine fichier client"; Text[30])
        {
            Caption = 'Racine fichier client';
        }
        field(50503; "Racine fichier compta"; Text[30])
        {
            Caption = 'Racine fichier compta';
        }
        field(60010; "Mode de règlement LCR / relevé"; Code[10])
        {
            Caption = 'Mode de règlement LCR / relevé';
            Description = 'ESKVN1.0';
            TableRelation = "Payment Method";
        }
        field(60011; "Scénario LCR sur relevé"; Code[20])
        {
            Caption = 'Scénario LCR sur relevé';
            Description = 'ESKVN1.0';
            TableRelation = "Payment Class" where(Suggestions = const(Customer));
        }
        field(60012; "Ne pas créer de LCR débiteur"; Boolean)
        {
            Caption = 'Ne pas créer de LCR débiteur';
            Description = 'ESKVN1.0';
        }
        field(60020; "Facturation Vente Transporteur"; Option)
        {
            Description = 'ESKVN1.0';
            OptionCaption = 'Une commande -> un port facturé,Un BL -> un port facturé';
            OptionMembers = "Une commande -> un port facturé","Un BL -> un port facturé ";
            Caption = 'Facturation Vente Transporteur';
        }
    
    }
}

