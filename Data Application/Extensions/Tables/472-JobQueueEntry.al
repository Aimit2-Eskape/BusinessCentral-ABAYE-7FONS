tableextension 50111 "Job Queue Entry" extends "Job Queue Entry"//472
{
    fields
    {

        field(50010; "Duration Process Max"; Duration)
        {
            Caption = 'Duration Process Max';

        }
        field(50011; "Send Error Email"; Text[100])
        {
            Caption = 'Email en cas d''erreur';

        }
        field(50012; "Restart Enabled"; Boolean)
        {
            Caption = 'Restart activé';

        }
        field(50013; "Restart Filter"; Text[150])
        {
            Caption = 'Filtre pour restart automatique';
        }
    }
}


