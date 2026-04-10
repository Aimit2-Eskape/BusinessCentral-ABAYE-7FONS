tableextension 50021 "Purch. Cr. Memo Line" extends "Purch. Cr. Memo Line" //125
{
    fields
    {
        field(60021; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'ESKVN1.0 => Pour extraction des lignes d''achat';
            Editable = false;
        }
        field(60022; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'ESKVN1.0 => Pour extraction des lignes d''achat';
            Editable = false;
        }
        field(60025; "Vendor MArked"; Boolean)
        {
            Caption = 'Fournisseur sensible';
            Description = 'ESKVN1.0';
        }
        field(60069; "Code Transitaire"; Code[10])
        {
            Description = 'ESKVN 1.0 => Gestion des dates pour les achats ASIE';
            Editable = false;
            Enabled = false;
            TableRelation = "VN Generals Parameters".Code where(Type = const('ACH-TRANSITAIRE'));
            Caption = 'Code Transitaire';
        }
        field(60070; Closed; Boolean)
        {
            Caption = 'Closed';
            Description = 'ESKVN1.0';
            Enabled = false;
        }
    }
}

