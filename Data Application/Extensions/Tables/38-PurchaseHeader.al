tableextension 50101 "Purchase Header" extends "Purchase Header" //38
{
    fields
    {
        field(50000; "Date de dépat est (ETD) tmp"; Date)
        {
            Description = 'a deplacer 60050 a supprimer apres migration';
            Caption = 'Date de dépat est (ETD) tmp';
        }
        field(50001; "Date d'arrivée est (ETA) tmp"; Date)
        {
            Description = 'a deplacer 60051 a supprimer apres migration';
            Caption = 'Date d''arrivée est (ETA) tmp';
        }
        field(60020; "Vendor Marked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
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
            Caption = 'Date d''arrivée estimée (ETA)';
        }
        field(60052; "Date de départ Réelle"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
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
            OptionMembers = " ",Flottant,"A quai";
            Caption = 'Etat Marchandise';
        }
        field(60055; "Heure réception"; Time)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Heure réception';
        }
        field(60060; "Nom du bateau / Camion"; Text[50])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Nom du bateau / Camion';
        }
        field(60061; "Port livraison"; Text[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Port livraison';
        }
        field(60062; "No Container"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'No Container';

        }
        field(60063; "No Plomb"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'No Plomb';

        }
        field(60065; "LC Number"; Code[20])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'LC Number';
        }
        field(60066; "LC Date"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'LC Date';
        }
        field(60067; "LC Banque"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'LC Banque';
        }
        field(60069; "Code Transitaire"; Code[10])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            TableRelation = "VN Generals Parameters".Code where(Type = const('ACH-TRANSITAIRE'));
            Caption = 'Code Transitaire';
        }
        field(60070; Closed; Boolean)
        {
            Caption = 'Closed';
            Description = 'ESKVN1.0';
            Editable = false;
        }
    }
}

