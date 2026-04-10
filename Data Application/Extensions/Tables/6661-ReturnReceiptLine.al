tableextension 50159 "Return Receipt Line" extends "Return Receipt Line" //6661
{
    fields
    {
        field(50011; TVAIntra; Decimal)
        {
            Caption = 'Montant TVA Intra';
            Description = 'FA20210531';
        }
        field(50012; CodePaysCustomer; Code[20])
        {
            Caption = 'Code Pays';
            Description = 'FA20210531';
        }
    }
}

