pageextension 50016 "Item Vendor Catalog" extends "Item Vendor Catalog" //114
{
    layout
    {
        addafter("Vendor No.")
        {
            field("Vendor Name"; Rec.GetNameFournisseur())
            {
                Caption = 'Nom fournisseur';
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Nom fournisseur field.';
            }
        }
    }
}

