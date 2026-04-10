tableextension 50103 "Purchase Line" extends "Purchase Line" //39
{
    fields
    {
        field(50000; Taille; Code[20])
        {
            CalcFormula = lookup(Item.fourni where("No." = field("No.")));
            Editable = false;
            FieldClass = FlowField;
            Caption = 'Taille';
        }
        /*
        field(50203; "Remontée LV"; Boolean)
        {
            CalcFormula = lookup(Item.Field50203 WHERE("No." = FIELD("No.")));
            Description = 'NSC1.11 => Recup 2,60';
            FieldClass = FlowField;
        }
        */
        // field(50204; "Sous traitant"; Boolean)
        // {
        //     CalcFormula = lookup(Vendor."Sous traitant" where("No." = field("Buy-from Vendor No.")));
        //     Description = 'NSC1.11 => Recup 2,60';
        //     FieldClass = FlowField;
        //     Caption = 'Sous traitant';
        //     Editable = false;
        // }
        /*
        field(50205; "Correspondance MP-LV"; Code[20])
        {
            CalcFormula = lookup(Item.Field50205 WHERE("No." = FIELD("No.")));
            Description = 'NSC1.11 => Recup 2,60';
            FieldClass = FlowField;
            TableRelation = Item."No.";
        }
        field(50206; "Géré en Base Unité"; Boolean)
        {
            CalcFormula = lookup(Item.Field50206 WHERE("No." = FIELD("No.")));
            Description = 'NSC1.11 => Recup 2,60';
            FieldClass = FlowField;
        }
        */

        field(60001; "Initial Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'ESKVN1.0, Editable=No';


        }

        field(60021; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'ESKVN1.0 => Pour extraction des lignes d''achat';
            Editable = false;
            Enabled = false;
        }
        field(60022; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'ESKVN1.0 => Pour extraction des lignes d''achat';
            Editable = false;
            Enabled = false;
        }
        field(60025; "Vendor MArked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }
        field(60050; "Date de dépat estimée (ETD)"; Date)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Date de dépat estimée (ETD)';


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
