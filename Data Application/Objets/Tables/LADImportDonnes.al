table 50045 "LAD Import Données"
{
    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Sales Shipment Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Type; Code[10])
        {
            Caption = 'Type';
        }
        field(10; "Données Ligne 1"; Text[250])
        {
        }
        field(11; "Données Ligne 2"; Text[250])
        {
        }
        field(12; "Données Ligne 3"; Text[250])
        {
        }
        field(13; "Données Ligne 4"; Text[250])
        {
        }
        field(14; "Données Ligne 5"; Text[250])
        {
        }
        field(50; "Type Intégration"; Code[50])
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
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", Type)
        {
            Clustered = true;
        }
        key(Key2; Type, "Integration status")
        {
        }
    }
}

