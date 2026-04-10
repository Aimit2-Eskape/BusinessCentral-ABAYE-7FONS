tableextension 50088 "Purchases & Payables Setup" extends "Purchases & Payables Setup" //312
{
    fields
    {
        field(50000; "Default Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            Description = 'AD Le 27-11-2014 => Savebag';
            TableRelation = "Transport Method";
        }
        field(50001; "Off Posted Invoice Nos."; Code[10])
        {
            Caption = 'Posted Invoice Nos.';
            TableRelation = "No. Series";
        }
        field(60050; "Délai ETD -> ETA"; DateFormula)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Délai ETD -> ETA';
        }
        field(60051; "Délai ETA -> Réception"; DateFormula)
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Délai ETA -> Réception';
        }
    }
}

