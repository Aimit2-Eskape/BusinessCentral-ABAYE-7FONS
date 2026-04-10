tableextension 50155 "Service Invoice Header" extends "Service Invoice Header" //5992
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

