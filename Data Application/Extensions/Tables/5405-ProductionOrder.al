tableextension 50123 "Production Order" extends "Production Order" //5405
{
    fields
    {
        field(50000; "OF Client"; Code[35])
        {
            Caption = 'OF Client';
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
        }
        field(50001; "Commande Client"; Code[35])
        {
            Caption = 'Commande Client';
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
        }
        field(50002; "Type OF"; Code[35])
        {
            Caption = 'Type OF';
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('OF_TYPE'));
        }
        field(50005; "Délai de production (SSAA)"; Code[4])
        {
            Caption = 'Délai de production (SSAA)';
            Description = 'AD Le 17-11-2014 => SAVEBAG -> OF';
        }
        field(50010; "Envoyé MES"; Boolean)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = true;
            Caption = 'Envoyé MES';
        }
        field(50011; "Date Envoi MES"; Date)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = false;
            Caption = 'Date Envoi MES';
        }
        field(50012; "Heure Envoi MES"; Time)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = false;
            Caption = 'Heure Envoi MES';
        }
        field(50013; "Utilisateur Envoi MES"; Code[20])
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Editable = false;
            Caption = 'Utilisateur Envoi MES';
        }
        field(50020; "Annulée"; Boolean)
        {
            Description = 'AD Le 08-11-2014 => SAVEBAG -> OF';
            Caption = 'Annulée';
        }
        field(50025; "Produit fini LV"; Boolean)
        {
            //TODO CalcFormula = Lookup(Item.Field50204 WHERE("No." = FIELD("Source No.")));
            Description = 'AD Le 17-11-2014 => SAVEBAG -> OF';
            FieldClass = FlowField;
            Caption = 'Produit fini LV';
        }
        field(50026; "Remontée LV"; Boolean)
        {
            //TODO CalcFormula = Lookup(Item.Field50203 WHERE("No." = FIELD("Source No.")));
            Description = 'AD Le 17-11-2014 => SAVEBAG -> OF';
            FieldClass = FlowField;
            Caption = 'Remontée LV';
        }
        field(50027; Bloquant; Code[10])
        {
            Caption = 'Bloquant';
            Description = 'ANI Le 03-12-2014 => SAVEBAG';
            TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('OF_BLOQ'));
        }
        field(50028; Programme; Integer)
        {
            Caption = 'Programme';
            Description = 'ANI Le 03-12-2014 => SAVEBAG';
        }
        field(50029; "Date Livraison"; Date)
        {
            Caption = 'Date Livraison';
            Description = 'ANI Le 03-12-2014 => SAVEBAG';
        }
        /*
        field(50040; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Description = 'AD Le 18-02-2015 => SAVEBAG -> OF - Utilisé pour imprimer un coloris en entête du bon d''atelier';
            TableRelation = IF ("Source Type" = CONST(Item)) "Item Variant".Code WHERE("Item No." = FIELD("Source No."));
        }
        */
        field(50052; "Recipe version"; Text[30])
        {
            Caption = 'Enregistrement';
            Description = 'FBO le 11-09-2017 => FE20170905';
        }
        field(50110; "Quantité Coupe"; Decimal)
        {
            CalcFormula = Sum("Capacity Ledger Entry"."Output Quantity" WHERE("Order Type" = CONST(Production),
                                                                               "Order No." = FIELD("No."),
                                                                               "Item No." = FIELD("Source No."),
                                                                               "No." = CONST('1 - COUPE')));
            Caption = 'Quantité Coupe';
            Description = 'AD Le 30-12-2014 => SAVEBAG -> OF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50111; "Quantité Piqure"; Decimal)
        {
            CalcFormula = Sum("Capacity Ledger Entry"."Output Quantity" WHERE("Order Type" = CONST(Production),
                                                                               "Order No." = FIELD("No."),
                                                                               "Item No." = FIELD("Source No."),
                                                                               "No." = CONST('2 - PIQURE')));
            Caption = 'Quantité Piqure';
            Description = 'AD Le 30-12-2014 => SAVEBAG -> OF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50112; "Quantité Finition"; Decimal)
        {
            CalcFormula = Sum("Capacity Ledger Entry"."Output Quantity" WHERE("Order Type" = CONST(Production),
                                                                               "Order No." = FIELD("No."),
                                                                               "Item No." = FIELD("Source No."),
                                                                               "No." = CONST('3 - FINITION')));
            Caption = 'Quantité Finition';
            Description = 'AD Le 30-12-2014 => SAVEBAG -> OF';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50113; "Quantité produite"; Decimal)
        {
            CalcFormula = Sum("Item Ledger Entry".Quantity WHERE("Entry Type" = CONST(Output),
                                                                  "Item No." = FIELD("Source No."),
                                                                  "Order No." = FIELD("No.")));
            Caption = 'Quantité produite';
            Description = 'AD Le 30-12-2014 => SAVEBAG -> OF';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

