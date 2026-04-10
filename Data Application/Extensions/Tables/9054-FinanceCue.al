tableextension 50188 "Finance Cue" extends "Finance Cue" //9054
{
    fields
    {
        field(60000; "Paiement client en cours"; Integer)
        {
            CalcFormula = count("Payment Line" where("Payment in Progress" = const(true),
                                                      "Copied To No." = filter(''),
                                                      "Account Type" = const(Customer)));
            FieldClass = FlowField;
            Caption = 'Paiement client en cours';
            Editable = false;
        }
        field(60001; "Paiement Fournisseur en cours"; Integer)
        {
            CalcFormula = count("Payment Line" where("Payment in Progress" = const(true),
                                                      "Copied To No." = filter(''),
                                                      "Account Type" = const(Vendor)));
            FieldClass = FlowField;
            Caption = 'Paiement Fournisseur en cours';
            Editable = false;
        }
        field(60002; "Paiement client échues"; Integer)
        {
            CalcFormula = count("Payment Line" where("Payment in Progress" = const(true),
                                                      "Copied To No." = filter(''),
                                                      "Account Type" = const(Customer),
                                                      "Due Date" = field("Due Date Filter")));
            FieldClass = FlowField;
            Caption = 'Paiement client échues';
            Editable = false;
        }
        field(60003; "paiement Fournisseur échues"; Integer)
        {
            CalcFormula = count("Payment Line" where("Payment in Progress" = const(true),
                                                      "Copied To No." = filter(''),
                                                      "Account Type" = const(Vendor),
                                                      "Due Date" = field("Due Date Filter")));
            FieldClass = FlowField;
            Caption = 'paiement Fournisseur échues';
            Editable = false;
        }
    }
}

