table 50046 "Web Import Données"
{

    fields
    {
        field(1; "Id Commande"; Code[10])
        {
        }
        field(10; "Id Client"; Code[10])
        {
        }
        field(12; "No Client Nav"; Code[10])
        {
            TableRelation = Customer;
        }
        field(15; Particule; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS';
        }
        field(16; "Nom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
        }
        field(17; "Prénom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
        }
        field(20; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(21; "Address 2"; Text[100])
        {
            Caption = 'Address 2';
        }
        field(22; County; Text[100])
        {
            Caption = 'County';
            Description = 'AD Le 06-07-2015 => 7Fon -> Renommé et Passé à 50 Pour l''utiliser en adresse 3';
        }
        field(25; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
        }
        field(26; City; Text[30])
        {
            Caption = 'City';
        }
        field(30; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(31; "GSM No."; Text[30])
        {
            Caption = 'Telex No.';
        }
        field(32; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(35; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
        }
        field(50; "Id Adresse"; Code[10])
        {
        }
        field(51; "Id Cart"; Code[10])
        {
            Description = 'GB Le 12-10-2016 => Gestion transporteur DPD Prestashop';
        }
        field(52; "Code Adresse Nav"; Code[10])
        {
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("No Client Nav"));
        }
        field(53; "Code Transporteur"; Code[10])
        {
            Description = 'GB Le 12-10-2016 => Gestion transporteur DPD Prestashop';
        }
        field(54; "Code Prestation Transp"; Code[10])
        {
            Description = 'GB Le 12-10-2016 => Gestion transporteur DPD Prestashop';
        }
        field(55; "Code Point Relais"; Code[20])
        {
            Description = 'GB Le 12-10-2016 => Gestion transporteur DPD Prestashop';
        }
        field(60; "Date Commande Web"; Date)
        {
        }
        field(70; "Nom Livraison Web"; Text[80])
        {
            Description = 'PRESTASHOP';
            Editable = false;
        }
        field(71; "Adresse Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
        }
        field(72; "Adresse 2 Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
        }
        field(73; "Code Postal Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
        }
        field(74; "Ville Livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
            Editable = false;
        }
        field(75; "Pays Livraison Web"; Text[30])
        {
            Description = 'PRESTASHOP';
        }
        field(76; "GSM dest"; Text[20])
        {
            Description = 'GB Le 12-10-2016 => Gestion transporteur DPD Prestashop';
        }
        field(77; "Adresse 3 livraison Web"; Text[50])
        {
            Description = 'PRESTASHOP';
        }
        field(78; "Nom Personne Livraison Web"; Text[30])
        {
            Description = 'AD Le 10-11-2016';
        }
        field(79; "Prénom Personne Livraison Web"; Text[30])
        {
            Description = 'AD Le 10-11-2016';
        }
        field(100; "Mode de règlement"; Text[100])
        {
        }
        field(1000; "Integration status"; Boolean)
        {
            Caption = 'Statut Intégration';
        }
        field(1001; "Integration Date"; Date)
        {
            Caption = 'Date Intégration';
        }
        field(1002; "Integration Time"; Time)
        {
            Caption = 'Heure Intégration';
        }
        field(1003; "Integration User"; Code[20])
        {
            Caption = 'Utilisateur Intégration';
        }
        field(1008; "Integration Document No."; Code[20])
        {
            Caption = 'N° Document Intégré';
        }
        field(1020; "Edition status"; Boolean)
        {
            Caption = 'Statut Edition';
        }
        field(1021; "Edition Date"; Date)
        {
            Caption = 'Date Edition';
        }
        field(1022; "Edition Time"; Time)
        {
            Caption = 'Heure Edition';
        }
        field(1023; "Edition User"; Code[20])
        {
            Caption = 'Utilisateur Edition';
        }
        field(5050; "Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            TableRelation = Campaign;
        }
        field(5051; "Invoice Exist"; Boolean)
        {
            CalcFormula = Exist("Sales Header" WHERE("Document Type" = CONST("Invoice"),
                                                      "No." = FIELD("Integration Document No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Id Commande")
        {
            Clustered = true;
        }
    }



}

