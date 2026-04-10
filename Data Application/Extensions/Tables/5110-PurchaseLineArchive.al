tableextension 50119 "Purchase Line Archive" extends "Purchase Line Archive" //5110
{
    fields
    {
        field(50200; "Nom feuille Rétrocession"; Code[10])
        {
            Caption = 'Journal Batch Name';
            Description = 'AD Le 24-10-2013 => RETROCESSION';
            Editable = false;
            TableRelation = "VN Generals Parameters".Code where(Type = const('FEUILLERETROCESSION'));
        }
        field(50201; "N° Ligne Rétrocession"; Integer)
        {
            Caption = 'N° Ligne Rétrocession';
            Description = 'AD Le 24-10-2013 => RETROCESSION';
            Editable = false;
        }
        field(50205; "N° Rétrocession"; Code[20])
        {
            Caption = 'N° Rétrocession';
            Description = 'AD Le 24-10-2013 => RETROCESSION';
            Editable = false;
        }
        field(60025; "Vendor Marked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }
        field(60070; Closed; Boolean)
        {
            Caption = 'Closed';
            Description = 'ESKVN1.0';
            Editable = false;
            Enabled = false;
        }
    }
}

