pageextension 50036 "Shipping Agents" extends "Shipping Agents" //428
{
    layout
    {
        addafter("Internet Address")
        {
            field("Taxe Gasoil"; Rec."Taxe Gasoil")
            {
                Visible = false;
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Taxe Gasoil field.';
            }
        }
        addafter("Account No.")
        {
            field("Export Armoire Picking"; Rec."Export Armoire Picking")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Export Armoire Picking field.';
            }
            field("Tri Armoire Picking"; Rec."Tri Armoire Picking")
            {
                Visible = false;
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Tri Armoire Picking field.';
            }
            field("Primary Email"; Rec."Primary Email")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Email principal field.';
            }
            field("Secondary Email"; Rec."Secondary Email")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Email secondaire field.';
            }
            field("Prestation Par Defaut"; Rec."Prestation Par Defaut")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Prestation Par Defaut field.';
            }
        }
    }
}

