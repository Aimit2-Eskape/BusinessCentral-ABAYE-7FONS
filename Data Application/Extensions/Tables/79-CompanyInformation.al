tableextension 50178 "Company Information" extends "Company Information" //79
{
    fields
    {
        field(50000; "CNUF Code"; Code[6])
        {
            Caption = 'Code CNUF';
            Description = 'AD Le 17-07-2009 => Code CNUF pour calcul Gencode';
        }
        field(50004; "Default Shipping Time"; DateFormula)
        {
            Caption = 'Délai Expédition Défaut';
            Description = 'AD Le 01-02-2016 => FE20150805';
        }
        field(50297; "Id Boutique Prestashop"; Code[10])
        {
            Description = 'AD Le 16-04-2014 => Prestashop';
            Caption = 'Id Boutique Prestashop';
        }
        field(50298; "Url Boutique Prestashop"; Text[100])
        {
            Description = 'AD Le 16-04-2014 => Prestashop';
            Caption = 'Url Boutique Prestashop';
        }
        field(50299; "Identifiant Http PrestaShop"; Text[50])
        {
            Description = 'AD Le 16-04-2014 => PrestaShop ->';
            Caption = 'Identifiant Http PrestaShop';
        }
        field(50300; PictureNotVPC; BLOB)
        {
            Caption = 'Picture Not VPC';
            Description = 'GR LE 09-09-2015 => 2ème image pour facture non vpc';
            SubType = Bitmap;
        }
        field(60700; "Company EDI Code"; Code[20])
        {
            Caption = 'Code EDI Société';
            Description = '// EDI => Code de la société pour l''EDI';
        }
        field(60710; "Import EDI Folder"; Text[250])
        {
            Caption = 'Répertoire Import EDI';
            Description = '// EDI => Répertoire ou sont stocké les fichier EDI à importer';
        }
        field(60720; "Export EDI Folder"; Text[250])
        {
            Caption = 'Répertoire Export EDI';
            Description = '// EDI => Répertoire ou sont stocké les fichier EDI à exporter';
        }
        field(60721; "Default Cust EDI Code"; Code[20])
        {
            Caption = 'Code client EDI si non trouvé';
            Description = '// EDI => FE20180730';
            TableRelation = Customer;
        }
        field(60722; "Intracom PArtyID"; Code[18])
        {
            Caption = 'Intracom PArtyID';
        }
    }
}