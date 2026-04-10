tableextension 50061 Item extends Item //27
{
    fields
    {
        field(50000; "Type Produit"; Option)
        {
            Description = 'AD Le 19-06-2015 => 7FONS -> Défini le produit pour des traitements spécifiques';
            OptionMembers = Normal,Fromage,Catalogue,Don;
            Caption = 'Type Produit';
        }
        field(50005; "Product Status"; Code[10])
        {
            Caption = 'Statut Produit';
            TableRelation = "VN Generals Parameters".Code where(Type = const('PRODSTAT'));
        }
        field(50006; "Nb Point Cadeau"; Integer)
        {
            Description = 'AD Le 21-09-2015 => 7FONS';
            Caption = 'Nb Point Cadeau';
        }
        field(50010; fourni; Code[20])
        {
            Caption = 'fourni';
        }
        field(50020; "Descriptif 1"; Text[250])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Descriptif 1';
        }
        field(50021; "Descriptif 2"; Text[250])
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Reprise';
            Caption = 'Descriptif 2';
        }
        field(50050; "No Lot Spécifique par défaut"; Code[30])
        {
            Caption = 'N° Lot Spécifique par défaut';
            Description = 'AD Le 12-05-2015 => 7FONS -> Gestion des lots par défaut';
        }
        field(50051; "DLUO par défaut"; Date)
        {
            Description = 'AD Le 12-05-2015 => 7FONS -> Gestion des lots par défaut';
            Caption = 'DLUO par défaut';
        }
        field(50052; "Recipe version"; Text[30])
        {
            Caption = 'Enregistrement';
            Description = 'FBO le 11-09-2017 => FE20170905';
        }
        field(50053; "Box number"; Integer)
        {
            Caption = 'Nombre de boites';
            Description = 'FBO le 11-09-2017 => FE20170905';
        }
        field(50060; "Cout Unitaire Marge Commercial"; Decimal)
        {
            Caption = 'Cout Unitaire MP+ EMB';
            Description = 'AD Le 06-01-2015 => 7FONS';
        }
        field(50070; "Publiable site B2B"; Boolean)
        {
            Caption = 'Publiable sur le site B2B';
            Description = ' GB le 06-01-2016 => Export pour ecommerce';
        }
        field(50110; "Process Blocked"; Option)
        {
            Caption = 'Processus bloqué';
            OptionMembers = " ",Ventes,Achats,"Ventes & Achats";
        }
        field(50170; "Rate Commission"; Decimal)
        {
            Caption = 'Coefficient de commission';
            DecimalPlaces = 2 : 5;
            InitValue = 1;
            MinValue = 0;
        }
        field(60016; "Sales multiple"; Decimal)
        {
            Caption = 'Multiple de vente';
            DecimalPlaces = 0 : 2;
            Description = 'ESKVN1.0';
        }
        field(60017; "Purch. Multiple"; Decimal)
        {
            Caption = 'Multiple d''achat';
            DecimalPlaces = 0 : 2;
            Description = 'ESKVN1.0';
        }
        field(60030; "Last Purch. Date"; Date)
        {
            CalcFormula = Max("Purch. Rcpt. Line"."Posting Date" where("No." = field("No."),
                                                                        Type = const(Item)));
            Caption = 'Last Purch. Date';
            Editable = false;
            FieldClass = FlowField;
        }

        field(98000; "Créé Recup. Données"; Boolean)
        {
            Description = 'AD Le 29-04-2015 => Pour marquer les données récupérées';
            Caption = 'Créé Recup. Données';
        }
        field(98001; "Modif Recup. Données"; Boolean)
        {
            Description = 'AD Le 29-04-2015 => Pour marquer les données récupérées';
            Caption = 'Modif Recup. Données';
        }
    }

    fieldgroups
    {
        addlast(DropDown; GTIN) { }
    }
}

