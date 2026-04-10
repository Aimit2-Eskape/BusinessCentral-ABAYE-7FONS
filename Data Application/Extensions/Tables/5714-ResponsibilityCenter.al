tableextension 50130 "Responsibility Center" extends "Responsibility Center" //5714
{
    fields
    {
        field(50015; "Code Logo Impression"; Code[10])
        {
            Caption = 'Code Logo Impression';
            Description = 'AD Le 29-11-2013 => CAP Alliance -> Choix du logo sur édition';
            // TableRelation = "Warehouse Pre-Receipt Header__"."Location Code" where("No." = const(''));
        }
        field(60063; "Company Bank Account No."; Code[20])
        {
            Caption = 'Default Bank Account No.';
            Description = 'ESKVN1.0 => Pour connaitre la banque par défaut société (affichage facture)';
            TableRelation = "Bank Account";
        }
    }
}

