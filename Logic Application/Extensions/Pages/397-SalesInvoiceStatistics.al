pageextension 50033 "Sales Invoice Statistics" extends "Sales Invoice Statistics" //397
{
    layout
    {
        addafter(AmountInclVAT)
        {
            field("Montant paiement"; Rec."Montant paiement")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Montant paiement field.';
            }
        }
    }
}

