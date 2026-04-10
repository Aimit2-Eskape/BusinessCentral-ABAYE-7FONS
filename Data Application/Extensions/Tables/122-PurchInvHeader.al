tableextension 50017 "Purch. Inv. Header" extends "Purch. Inv. Header" //122
{
    fields
    {
        field(60020; "Vendor MArked"; Boolean)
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
            Enabled = false;
            Caption = 'Date de départ estimée (ETD)';
        }
        field(60051; "Date d'arrivée estimée (ETA)"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'Date d''arrivée estimée (ETA)';
        }
        field(60052; "Date de départ Réelle"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'Date de départ Réelle';
        }
        field(60053; "Date d'arrivée Réelle"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Enabled = false;
            Caption = 'Date d''arrivée Réelle';
        }
        field(60054; "Etat Marchandise"; Option)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            OptionMembers = " ",Flottant,"A quai";
            Caption = 'Etat Marchandise';
        }
        field(60055; "Heure réception"; Time)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'Heure réception';
        }
        field(60060; "Nom du bateau / Camion"; Text[50])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'Nom du bateau / Camion';
        }
        field(60061; "Port livraison"; Text[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'Port livraison';
        }
        field(60062; "No Container"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'No Container';
        }
        field(60063; "No Plomb"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'No Plomb';
        }
        field(60065; "LC Number"; Code[20])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'LC Number';
        }
        field(60066; "LC Date"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'LC Date';
        }
        field(60067; "LC Banque"; Code[30])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            Caption = 'LC Banque';
        }
        field(60069; "Code Transitaire"; Code[10])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            TableRelation = "VN Generals Parameters".Code where(Type = const('ACH-TRANSITAIRE'));
            Caption = 'Code Transitaire';
        }

        field(60070; "Closed 2"; Boolean)
        {
            Caption = 'Closed';
            Description = 'ESKVN1.0';
            Enabled = false;
        }

    }
}

