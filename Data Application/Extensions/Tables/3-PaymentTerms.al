tableextension 50077 "Payment Terms" extends "Payment Terms" //3
{
    fields
    {
        field(50000; "Jour transfert"; Integer)
        {
            Caption = 'Jour transfert';
        }
        field(50001; "Calcul date échéance transfert"; Code[20])
        {
            Caption = 'Calcul date échéance transfert';
        }
        field(50002; "Calcul date escompte transfert"; Code[20])
        {
            Caption = 'Calcul date escompte transfert';
        }
        field(50003; "Texte incluse pour acceptation"; Boolean)
        {
            Caption = 'Texte incluse pour acceptation';
        }
    }
}

