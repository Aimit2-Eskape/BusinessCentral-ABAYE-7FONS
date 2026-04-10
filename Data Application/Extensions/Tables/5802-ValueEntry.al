tableextension 50146 "Value Entry" extends "Value Entry" //5802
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
        field(50042; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 5;
            Description = 'AD Le 12-07-2016';
            Editable = false;
            MinValue = 0;
        }
        field(50060; "Cout Unitaire Marge Commercial"; Decimal)
        {
            Caption = 'Cout Unitaire MP+ EMB';
            Description = 'AD Le 06-01-2015 => 7FONS';
        }
        field(50100; "Historique NAV"; Boolean)
        {
            Description = 'AD Le 27-11-2014 => Historiques';
            Caption = 'Historique NAV';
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

        field(60210; "Centrale Code"; Code[10])
        {
            Caption = 'Code Centrale';
            Description = 'ESKVN1.0';
            TableRelation = "VN Generals Parameters".Code where(Type = const('CLI_CENTRAL'));
        }
        field(60306; "Item Category Code"; Code[10])
        {
            Caption = 'Item Category Code';
            Editable = false;
            TableRelation = "Item Category";
        }
        /*TODO 
        field(60307; "Product Group Code"; Code[10])
        {
            Caption = 'Product Group Code';
            Editable = false;
            TableRelation = "Product Group".Code where("Item Category Code" = FIELD("Item Category Code"));
        }
        */
        field(99000; "Correction 23032015"; Boolean)
        {
            Caption = 'Correction 23032015';
        }
        field(99001; "Correction 24032015"; Boolean)
        {
            Caption = 'Correction 24032015';
        }
        field(99002; "Ancien Source No."; Code[20])
        {
            Description = 'AD Le 17-10-2017 => Ancien Source No (avant reprendre sur source putot que Bll)';
            Caption = 'Ancien Source No.';
        }
    }

}

