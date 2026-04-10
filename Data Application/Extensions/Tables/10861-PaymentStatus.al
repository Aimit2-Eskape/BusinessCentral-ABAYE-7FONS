tableextension 50003 "Payment Status" extends "Payment Status" //10861
{
    fields
    {
        field(60000; "Montant en cours"; Decimal)
        {
            CalcFormula = sum("Payment Line".Amount where("Payment Class" = field("Payment Class"),
                                                           "Status No." = field(Line),
                                                           "Copied To No." = filter('')));
            FieldClass = FlowField;
            Caption = 'Montant en cours';
            Editable = false;
        }
        field(60001; "Nb de Ligne en cours"; Integer)
        {
            Caption = 'Nb de Ligne en cours';
        }
    }
}

