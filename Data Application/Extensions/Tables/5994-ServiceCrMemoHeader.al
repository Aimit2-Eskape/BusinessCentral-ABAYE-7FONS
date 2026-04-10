tableextension 50156 "Service Cr.Memo Header" extends "Service Cr.Memo Header" //5994
{
    fields
    {
        field(60063; "Company Bank Account No."; Code[20])
        {
            Caption = 'Default Bank Account No.';
            Description = 'ESKVN1.0 => Pour connaitre la banque société (affichage facture)';
            Enabled = false;
            TableRelation = "Bank Account";
        }
    }
}

