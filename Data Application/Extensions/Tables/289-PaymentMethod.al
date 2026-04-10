tableextension 50071 "Payment Method" extends "Payment Method" //289
{
    fields
    {
        field(50000; "LCR NA"; Boolean)
        {
            Caption = 'LCR NO';
            Description = 'AD Le 08-10-2015';
        }
        field(60000; "Scénario règlement (Monosoc)"; Code[20])
        {
            Caption = 'Scénario règlement (Monosoc)';
            TableRelation = "Payment Class".Code;
        }
        field(60001; "Scénario règlement (Multisoc)"; Boolean)
        {
            Caption = 'Scénario règlement (Multisoc)';
        }
        field(60700; "EDI Code"; Code[5])
        {
            Caption = 'Code EDI';
            Description = 'ESKVN1.0 -> EDI';
        }
    }
}

