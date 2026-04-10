pageextension 50019 "User Setup" extends "User Setup" //119
{
    layout
    {
        addafter("Time Sheet Admin.")
        {
            field("Delete Archive document"; Rec."Delete Archive document")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Autorisation de suppression les documents validés field.';
            }
            field("Show Vendor MArked"; Rec."Show Vendor MArked")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Visualisation fournisseur sensible field.';
            }
        }
    }
}

