tableextension 50025 "G/L Account" extends "G/L Account" //15
{
    fields
    {
        field(60000; "Centralisation Trial Balance"; Boolean)
        {
            Caption = 'Centralisation sur grand livre';
            Description = 'ESKVN1.0';
        }
    }
}

