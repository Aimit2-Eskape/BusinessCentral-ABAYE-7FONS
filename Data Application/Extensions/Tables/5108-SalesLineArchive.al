tableextension 50117 "Sales Line Archive" extends "Sales Line Archive" //5108
{
    fields
    {
        field(50000; "Type Produit"; Option)
        {
            Description = 'AD Le 19-06-2015 => 7FONS -> Défini le produit pour des traitements spécifiques';
            OptionMembers = Normal,Fromage,Catalogue,Don;
            Caption = 'Type Produit';
        }
        field(50001; Gencod; Code[13])
        {
            Description = 'ANI Le 07-11-2014 => SAVABAG';
            Editable = false;
            Caption = 'Gencod';
        }
        field(50005; "Nb Unité Conditionnement"; Integer)
        {
            Description = 'AD Le 21-12-2015 => 7FONS -> Pour simplifier la saisie de commande';
            Editable = false;
            Caption = 'Nb Unité Conditionnement';
        }
        field(50010; "Raccourci Article"; Code[10])
        {
            Description = 'AD Le 18-06-2015 => 7FONS';
            Enabled = false;
            TableRelation = "Item Identifier";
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
        field(50014; "Genre Article"; Code[20])
        {
            Description = 'AD Le 06-11-2014 => SAVEBAG';
            Editable = false;
            TableRelation = "VN Generals Parameters".Code where(Type = const('ART_GENRE'));
            Caption = 'Genre Article';
        }
        field(50015; "Produit Catalogue"; Boolean)
        {
            Description = 'AD Le 05-12-2014 => SAVEBAG';
            Editable = false;
            Caption = 'Produit Catalogue';
        }
        field(50017; "Pas d'étiqutte expédition"; Boolean)
        {
            Description = 'AD Le 09-02-2015 => SAVEBAG';
            Enabled = false;
            Caption = 'Pas d''étiqutte expédition';
        }
        field(50025; Defectueux; Boolean)
        {
            Description = 'AD Le 17-12-2014 => SAVEBAG';
            Editable = false;
            Caption = 'Defectueux';
        }
        field(50027; "N° Série Spécial"; Text[50])
        {
            Description = 'AD Le 18-12-2014 => SAVEBAG';
            Editable = false;
            Caption = 'N° Série Spécial';
        }

    }
}

