tableextension 50187 "Sales Cue" extends "Sales Cue" //9053
{
    fields
    {
        field(50000; "Commande LAD A intégrer"; Integer)
        {
            CalcFormula = count("LAD Import Données" where(Type = const('01'),
                                                            "Integration status" = const(false)));
            Description = 'AD Le 28-07-2015 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Commande LAD A intégrer';
        }
        field(50001; "Facture V.P.C. A Vérifier"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const(Invoice),
                                                      "Nature Commande" = const("V.P.C."),
                                                      "Vérification VPC OK" = const(false)));
            Description = 'AD Le 28-07-2015 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Facture V.P.C. A Vérifier';
        }
        field(50002; "Facture V.P.C. En attente"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const(Invoice),
                                                      "Nature Commande" = const("V.P.C."),
                                                      "On Hold" = filter(<> '')));
            Description = 'AD Le 28-07-2015 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Facture V.P.C. En attente';
        }
        field(50003; "Commande Web A Rapprocher"; Integer)
        {
            CalcFormula = count("Web Import Données" where("No Client Nav" = filter(= '')));
            Description = 'AD Le 28-07-2015 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Commande Web A Rapprocher';
        }
        field(50004; "Commande Web A Intégrer"; Integer)
        {
            CalcFormula = count("Web Import Données" where("Integration status" = const(false),
                                                            "No Client Nav" = filter(<> '')));
            Description = 'AD Le 28-07-2015 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Commande Web A Intégrer';
        }
        field(50005; "Facture V.P.C. A Valider"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const(Invoice),
                                                      "Nature Commande" = const("V.P.C."),
                                                      "Vérification VPC OK" = const(true),
                                                      "On Hold" = filter('')));
            Description = 'AD Le 28-07-2015 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Facture V.P.C. A Valider';
        }
        field(50020; "Expédition En cours"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header");
            Description = 'AD Le 02-05-2016 => 7FONS';
            FieldClass = FlowField;
            Editable = false;
            Caption = 'Expédition En cours';
        }
    }
}

