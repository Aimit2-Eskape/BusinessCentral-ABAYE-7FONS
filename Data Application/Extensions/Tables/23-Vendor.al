tableextension 50043 Vendor extends Vendor //23
{
    fields
    {
        field(50001; "Exclure Processus Approb."; Boolean)
        {
            Description = 'AD Le 11-12-2013 => Spécifique CAP -> Pour exclure un fournisseur du processus d''approbation';
            Caption = 'Exclure Processus Approb.';
        }
        field(50003; "Code Accès Site"; Code[20])
        {
            Description = 'AD Le 13-11-2013 => Spécifique CAP -> Code accès sur le site du fournisseur';
            Caption = 'Code Accès Site';
        }
        field(50005; "Répertoire Fichiers Liés"; Text[250])
        {
            Description = 'AD Le 13-02-2014 => Lien vers le répertoire se fait sur ce champ';
            Caption = 'Répertoire Fichiers Liés';

            // trigger OnLookup()
            // var
            //     LUtilitaire: Codeunit Utilitaires;
            // begin
            //     VALIDATE("Répertoire Fichiers Liés", LUtilitaire.SelectionnerUnRepertoire());
            // end;
        }
        field(50200; "Sous traitant"; Boolean)
        {
            Description = 'Très spécifique SAVEBAG';
            Caption = 'Sous traitant';
        }
        field(60010; "Expense Quantity by"; Decimal)
        {
            Caption = 'Frais Quantité par';
            Description = 'ESKVN1.0';
        }
        field(60020; "Vendor Marked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';

        }
        field(60030; "Agreed Place"; Text[30])
        {
            Caption = 'Agreed Place';
            Description = 'ESKVN1.0';
        }
        field(60150; "Délai ETD -> ETA"; DateFormula)
        {
            Description = 'ESKVN1.0 => Gestion des dates pour les achats ASIE';
            Caption = 'Délai ETD -> ETA';
        }

    }
}

