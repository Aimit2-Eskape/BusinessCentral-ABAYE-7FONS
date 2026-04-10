tableextension 50189 "User Setup" extends "User Setup" //91
{
    fields
    {
        field(60000; "Delete Archive document"; Boolean)
        {
            Caption = 'Autorisation de suppression les documents validés';
            Description = 'ESKVN1.0';

        }
        field(60020; "Show Vendor MArked"; Boolean)
        {
            Caption = 'Visualisation fournisseur sensible';
            Description = 'ESKVN1.0';
        }
    }
}

