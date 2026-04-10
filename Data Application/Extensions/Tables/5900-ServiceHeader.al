tableextension 50150 "Service Header" extends "Service Header" //5900
{
    fields
    {
        field(60063; "Company Bank Account No."; Code[20])
        {
            Caption = 'Default Bank Account No.';
            Description = 'ESKVN1.0 => Pour connaitre la banque société (affichage facture)';
            TableRelation = "Bank Account";
        }
    }
}

