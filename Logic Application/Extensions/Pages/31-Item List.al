pageextension 50011 "Item List" extends "Item List" //31
{
    layout
    {
        addafter
        (Description)
        {
            field("Descriptif 2"; Rec."Descriptif 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Descriptif 2 field.';
            }
            field(Inventory; Rec.Inventory)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the total quantity of the item that is currently in inventory at all locations.';
            }
        }
        moveafter("Descriptif 2"; GTIN)
        modify(GTIN)
        {
            Visible = true;
        }
        addafter("Stockkeeping Unit Exists")
        {
            field("Product Status"; Rec."Product Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Statut Produit field.';
            }
        }
        addlast(Control1)
        {
            field("Gross Weight"; Rec."Gross Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Gross Weight field.';
            }
            field("Net Weight"; Rec."Net Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Net Weight field.';
            }
        }
    }

    actions
    {
        addfirst(Reports)
        {
            action("Etat des stocks MP")
            {
                ApplicationArea = All;
                Caption = 'Etat des stocks MP';
                Promoted = true;
                Image = InventorySetup;
                PromotedCategory = Report;
                ToolTip = 'Executes the Etat des stocks MP action.';
                trigger OnAction()
                begin
                    Clear(etatdesstock);
                    if Confirm('Voulez-vous exporter sous excel les stocks de MatiŠres premiŠres ?') then
                        etatdesstock.ProduitMP();
                end;
            }
            action("Etat des stocks PF")

            {
                ApplicationArea = All;
                Caption = 'Etat des stocks PF';
                Promoted = true;
                Image = InventorySetup;
                PromotedCategory = Report;
                ToolTip = 'Executes the Etat des stocks PF action.';
                trigger OnAction()
                begin
                    Clear(etatdesstock);
                    if Confirm('Voulez-vous exporter sous excel les stocks de produits finis ?') then
                        etatdesstock.Produitfinit();
                end;
            }

        }
    }

    var
        etatdesstock: Codeunit "Export Excel stock";
}