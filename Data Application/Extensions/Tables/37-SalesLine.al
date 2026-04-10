tableextension 50098 "Sales Line" extends "Sales Line" //37
{
    fields
    {
        modify("Variant Code")
        {
            TableRelation = if (Type = const(Item)) "Item Variant".Code where("Item No." = field("No."), Obsolète = const(false));
        }
        field(50000; "Type Produit"; Option)
        {
            Description = 'AD Le 19-06-2015 => 7FONS -> Défini le produit pour des traitements spécifiques';
            OptionMembers = Normal,Fromage,Catalogue,Don;
            Caption = 'Type Produit';
        }
        field(50001; Gencod; Code[13])
        {
            Description = 'ANI Le 07-11-2014 => SAVABAG';
            Caption = 'Gencod';
        }
        field(50005; "Nb Unité Conditionnement"; Integer)
        {
            Description = 'AD Le 21-12-2015 => 7FONS -> Pour simplifier la saisie de commande';
            Caption = 'Nb Unité Conditionnement';
        }
        field(50010; "Raccourci Article"; Code[10])
        {
            Description = 'AD Le 18-06-2015 => 7FONS';
            TableRelation = if (Type = const(" ")) "Standard Text"
            else if (Type = const("G/L Account"),
                                     "System-Created Entry" = const(false)) "G/L Account" where("Direct Posting" = const(true),
                                                                                          "Account Type" = const(Posting),
                                                                                          Blocked = const(false))
            else if (Type = const("G/L Account"),
                                                                                                   "System-Created Entry" = const(true)) "G/L Account"
            else if (Type = const(Resource)) Resource
            else if (Type = const("Fixed Asset")) "Fixed Asset"
            else if (Type = const("Charge (Item)")) "Item Charge";
            //This property is currently not supported
            //TestTableRelation = true;
            ValidateTableRelation = false;
            Caption = 'Raccourci Article';
        }
        field(50011; TVAIntra; Decimal)
        {
            Caption = 'Montant TVA Intra';
            Description = 'FA20210531';
        }
        field(50012; CodePaysCustomer; Code[20])
        {
            Caption = 'Code Pays';
            Description = 'FA20210531';
        }

        field(50620; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'ESKVN1.0';
            TableRelation = Customer;
        }

        field(50636; "Net Unit Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Prix unitaire net';
            DecimalPlaces = 2 : 5;
            Description = 'ESKVN1.0 => Gestion des prix/Remise ESKAPE';
            Editable = false;
        }
        field(50637; "Sales Commission"; Decimal)
        {
            Caption = 'Sales Commission';
            Description = 'ESKVN1.0';
        }
        field(60110; "Print Wharehouse Shipment"; Boolean)
        {
            Caption = 'Impression exp. magasin';
            Description = 'ESKVN1.0 -> ESK GESTION IMPRESSION COMMENTAIRES';
            InitValue = true;
        }
        field(60111; "Print Shipment"; Boolean)
        {
            Caption = 'Impression expédition';
            Description = 'ESKVN1.0 -> ESK GESTION IMPRESSION COMMENTAIRES';
            InitValue = true;
        }
        field(60112; "Print Invoice"; Boolean)
        {
            Caption = 'Impression facture';
            Description = 'ESKVN1.0 -> ESK GESTION IMPRESSION COMMENTAIRES';
            InitValue = true;
        }
        field(60113; "Display Order"; Boolean)
        {
            Caption = 'Affichage commande';
            Description = 'ESKVN1.0 -> ESK GESTION IMPRESSION COMMENTAIRES';
            InitValue = true;
        }
        field(60114; "Print Order"; Boolean)
        {
            Caption = 'Impression commande';
            Description = 'ESKVN1.0 -> ESK GESTION IMPRESSION COMMENTAIRES';
            InitValue = true;
        }
        field(60115; "Print Quote"; Boolean)
        {
            Caption = 'Impression devis';
            Description = 'ESKVN1.0 -> ESK GESTION IMPRESSION COMMENTAIRES';
            InitValue = true;
        }
        field(60700; "EDI Document Line"; Boolean)
        {
            Caption = 'Ligne de commande EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60701; "EDI Line No."; Integer)
        {
            Caption = 'N° de ligne EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60702; "EDI Document No."; Code[20])
        {
            Caption = 'N° Document EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60710; "EDI Quantity"; Decimal)
        {
            Caption = 'Quantité EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
        field(60711; "EDI Net Price"; Decimal)
        {
            Caption = 'Prix Net EDI';
            Description = 'ESKVN1.0 -> EDI';
            Editable = false;
        }
    }
}
