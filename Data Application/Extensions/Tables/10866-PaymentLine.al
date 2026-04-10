tableextension 50006 "Payment Line" extends "Payment Line" //10866
{
    fields
    {
        field(60000; Description; Text[50])
        {
            Caption = 'Désignation';
        }
        field(60020; "Vendor MArked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }

    }
    keys
    {
        key(FKey1; "Due Date", "Credit Amount")
        {
        }
        key(FKey2; "No.", "Due Date")
        {
        }
    }

}

