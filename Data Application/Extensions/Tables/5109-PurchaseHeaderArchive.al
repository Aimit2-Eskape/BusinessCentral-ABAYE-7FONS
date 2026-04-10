tableextension 50118 "Purchase Header Archive" extends "Purchase Header Archive" //5109
{
    fields
    {
        field(50017; "Opérateur Saisie Commande"; Code[20])
        {
            Caption = 'Opérateur Saisie Commande';
            Description = 'AD Le 01-01-2014 => CAP Alliance';
            Editable = false;
        }
        field(60020; "Vendor MArked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }
        field(60021; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'ESKVN1.0 => Pour extraction des lignes d''achat';
            Editable = false;
        }
        field(60022; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'ESKVN1.0 => Pour extraction des lignes d''achat';
            Editable = false;
        }
        field(60030; "Agreed Place"; Text[30])
        {
            Caption = 'Agreed Place';
            Description = 'ESKVN1.0';
        }
        field(60050; "Date de départ estimée (ETD)"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Date de départ estimée (ETD)';

        }
        field(60051; "Date d'arrivée estimée (ETA)"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'Date d''arrivée estimée (ETA)';

        }
        field(60052; "Date de départ Réelle"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'Date de départ Réelle';
        }
        field(60053; "Date d'arrivée Réelle"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Date d''arrivée Réelle';
        }
        field(60054; "Etat Marchandise"; Option)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            OptionMembers = " ",Flottant,"A quai";
            Caption = 'Etat Marchandise';
        }
        field(60055; "Heure réception"; Time)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'Heure réception';
        }
        field(60060; "Nom du bateau / Camion"; Text[50])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'Nom du bateau / Camion';
        }
        field(60061; "Port livraison"; Text[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'Port livraison';
        }
        field(60062; "No Container"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'No Container';
        }
        field(60063; "No Plomb"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'No Plomb';
        }
        field(60065; "LC Number"; Code[20])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'LC Number';
        }
        field(60066; "LC Date"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'LC Date';
        }
        field(60067; "LC Banque"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Caption = 'LC Banque';
        }
        field(60069; "Code Transitaire"; Code[10])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            TableRelation = "VN Generals Parameters".Code where(Type = const('ACH-TRANSITAIRE'));
            Caption = 'Code Transitaire';
        }
        field(60070; Closed; Boolean)
        {
            Caption = 'Closed';
            Description = 'ESKVN1.0';
            Editable = false;
            Enabled = false;
        }
    }
}

