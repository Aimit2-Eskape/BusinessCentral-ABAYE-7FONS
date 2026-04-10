tableextension 50182 "Item Journal Line" extends "Item Journal Line" //83
{
    fields
    {
        field(50010; "Nature Commande"; Option)
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            OptionMembers = "V.P.C.","Détaillant",Export;
            Caption = 'Nature Commande';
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
        field(50620; "Invoice Customer No."; Code[20])
        {
            Caption = 'Invoice Customer No.';
            Description = 'ESKVN1.0';
            TableRelation = Customer;
        }
        field(60037; "Sales Commission"; Decimal)
        {
            Caption = 'Sales Commission';
            Description = 'ESKVN1.0';
        }
        field(60100; "Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            Description = 'ESKVN1.0';
            Editable = false;
            TableRelation = Campaign;
        }
    }

}