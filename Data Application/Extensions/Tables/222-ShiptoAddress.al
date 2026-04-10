tableextension 50041 "Ship-to Address" extends "Ship-to Address" //222
{
    fields
    {

        modify(County)
        {
            Caption = 'County';
            Description = 'AD Le 06-07-2015 => 7Fon -> Renommé et Passé à 50 Pour l''utiliser en adresse 3';
        }
        field(50000; "Search Name"; Code[50])
        {
            Caption = 'Search Name';
        }
        field(50012; "Lot Intégration LAD"; Code[20])
        {
            Description = 'AD Le 19-06-2015 => 7FONS';
            Caption = 'Lot Intégration LAD';
        }
        field(50020; Particule; Code[10])
        {
            Description = 'AD Le 12-05-2015 => 7FONS';
            TableRelation = "VN Generals Parameters".Code where(Type = const('CLI_PARTICULE'));
            Caption = 'Particule';
        }
        field(50021; "Nom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
            Caption = 'Nom Personne';
        }
        field(50022; "Prénom Personne"; Text[30])
        {
            Description = 'AD Le 06-07-2015 => 7FONS';
            Caption = 'Prénom Personne';
        }
        field(50023; "GSM No."; Text[30])
        {
            Caption = 'Phone No.';
            Description = 'AD Le 11-07-2016 => 7FONS';
            ExtendedDatatype = PhoneNo;
        }
        field(60700; "Customer EDI Code"; Code[20])
        {
            Caption = 'Code EDI Client';
            Description = 'ESKVN1.0 -> EDI';
        }
        field(70000; "Date Création"; Date)
        {
            Description = 'AD Le 08-06-2018';
            Caption = 'Date Création';
        }
        field(70001; "Heure Création"; Time)
        {
            Description = 'AD Le 08-06-2018';
            Caption = 'Heure Création';
        }
        field(70002; "Mode Création"; Text[100])
        {
            Description = 'AD Le 08-06-2018';
            Caption = 'Mode Création';
        }
        field(70010; "Date Modification"; Date)
        {
            Description = 'AD Le 08-06-2018';
            Caption = 'Date Modification';
        }
        field(70011; "Heure Modification"; Time)
        {
            Description = 'AD Le 08-06-2018';
            Caption = 'Heure Modification';
        }
        field(70012; "Mode Modification"; Text[100])
        {
            Description = 'AD Le 08-06-2018';
            Caption = 'Mode Modification';
        }
    }

}

