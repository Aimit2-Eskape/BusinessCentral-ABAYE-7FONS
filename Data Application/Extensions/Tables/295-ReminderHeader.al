tableextension 50073 "Reminder Header" extends "Reminder Header" //295
{
    fields
    {
        modify(County)
        {
            Caption = 'County';
            Description = 'AD Le 07-12-2017 => 7FON -> Passé à 35 Pour l''utiliser en adresse 3';
        }
        field(60100; "N° de dernière facture"; Code[20])
        {
            Caption = 'N° de dernière facture';
        }
        field(60101; "date de dernière facture"; Date)
        {
            Caption = 'date de dernière facture';
        }
        field(60102; "Montant de dernière facture"; Decimal)
        {
            Caption = 'Montant de dernière facture';
        }
    }
}

