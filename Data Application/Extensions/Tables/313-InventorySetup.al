tableextension 50089 "Inventory Setup" extends "Inventory Setup" //313
{
    fields
    {
        field(50000; "Chemin Envoi MES"; Text[250])
        {
            Description = 'NSC1.08 => Recup 2,60';
            Caption = 'Chemin Envoi MES';
        }
        field(50001; "Chemin Recup MES"; Text[250])
        {
            Description = 'NSC1.08 => Recup 2,60';
            Caption = 'Chemin Recup MES';
        }
        field(50002; "Chemin Sauve Recup MES"; Text[250])
        {
            Description = 'NSC1.08 => Recup 2,60';
            Caption = 'Chemin Sauve Recup MES';
        }
        field(50100; "Logo Etq Exp"; Blob)
        {
            Description = 'AD Le 22-11-2014';
            Caption = 'Logo Etq Exp';
        }
        field(50200; "Référence Site"; Text[80])
        {
            Description = 'NSC1.11 => Recup 2,60';
            Caption = 'Référence Site';
        }
        field(50201; "Chemin fichier WIP"; Text[250])
        {
            Description = 'NSC1.11 => Recup 2,60';
            Caption = 'Chemin fichier WIP';
        }
        field(50202; "Chemin fichier KPI_ORDER_DATA"; Text[250])
        {
            Description = 'NSC1.11 => Recup 2,60';
            Caption = 'Chemin fichier KPI_ORDER_DATA';
        }
        field(50203; "Chemin fichier ALMA BR3"; Text[250])
        {
            Description = 'NSC1.11 => Recup 2,60';
            Caption = 'Chemin fichier ALMA BR3';
        }
        field(50211; "Code Adr Livr ALMA"; Code[25])
        {
            Description = 'NSC1.11 => Recup 2,60';
            Caption = 'Code Adr Livr ALMA';
        }
        field(50212; "Code Adr Fact ALMA"; Code[25])
        {
            Description = 'NSC1.11 => Recup 2,60';
            Caption = 'Code Adr Fact ALMA';
        }
        field(60000; "Type Calcul Gencode"; Option)
        {
            Caption = 'Type Calcul Gencode';
            Description = 'ESKVN1.0';
            OptionMembers = Souche,"Radical + Souche","N° Article";
        }
        field(60001; Radical; Text[7])
        {
            Caption = 'Radical';
            Description = 'ESKVN1.0';
        }
        field(60003; "Gencode Nos."; Code[10])
        {
            Caption = 'Inventory Put-away Nos.';
            Description = 'ESKVN1.0';
            TableRelation = "No. Series";
        }
    }
}

