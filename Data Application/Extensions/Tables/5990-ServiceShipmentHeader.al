tableextension 50154 "Service Shipment Header" extends "Service Shipment Header" //5990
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

