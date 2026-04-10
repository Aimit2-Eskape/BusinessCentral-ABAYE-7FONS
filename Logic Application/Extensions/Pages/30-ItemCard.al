pageextension 50053 "Item Card" extends "Item Card"//30
{
    layout
    {
        addafter("Created From Nonstock Item")
        {
            field("Units per Parcel"; Rec."Units per Parcel")
            {
                ApplicationArea = All;
            }
            field("Picture"; Rec.Picture)
            {
                ApplicationArea = All;
            }
        }
        addafter(PreventNegInventoryDefaultNo)
        {
            field("Publiable site B2B"; Rec."Publiable site B2B")
            {
                ApplicationArea = All;
            }
        }
        addafter("Unit Cost")
        {
            field("Cout Unitaire Marge Commercial"; Rec."Cout Unitaire Marge Commercial")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Direct Cost")
        {
            field("Dernier Co–t ALL IN"; Rec.GetDernierCoutAvecFrais('', 0D))
            {
                ApplicationArea = All;
                DecimalPlaces = 2 : 5;
                Visible = false;
            }
        }
        addafter("Vendor No.")
        {
            field("Nom fournisseur"; Rec.GetNameFournisseur(Rec."Vendor No."))
            {
                ApplicationArea = All;
                Caption = 'Nom fournisseur';
            }
            field("Last Purch. Date"; Rec."Last Purch. Date")
            {
                ApplicationArea = All;
                Caption = 'Date dernière achat';
            }

            field("Product Status"; Rec."Product Status")
            {
                ApplicationArea = All;
            }
        }
        addafter("Expiration Calculation")
        {
            field("No Lot Specifique par defaut"; Rec."No Lot Spécifique par défaut")
            {
                ApplicationArea = All;
            }

            field("DLUO par defaut"; Rec."DLUO par défaut")
            {
                ApplicationArea = All;
            }

            field("Recipe version"; Rec."Recipe version")
            {
                ApplicationArea = All;
            }

            field("Box number"; Rec."Box number")
            {
                ApplicationArea = All;
            }

        }
        addlast(NAViNegoce)
        {

            field("Sales multiple"; Rec."Sales multiple")
            {
                ApplicationArea = All;
            }

            field("Purch. Multiple"; Rec."Purch. Multiple")
            {
                ApplicationArea = All;
            }



        }
        addafter(NAViNegoce)
        {
            group("ABBAYE")
            {
                Caption = 'ABBAYE';

                field("Type Produit"; Rec."Type Produit")
                {
                    ApplicationArea = All;
                }

                field("Nb Point Cadeau"; Rec."Nb Point Cadeau")
                {
                    ApplicationArea = All;
                }
            }

        }
        moveafter("Type Produit"; GTIN)

    }

    actions
    {
        addafter("Return Orders")
        {

            action("Statut catalogue")
            {
                ApplicationArea = All;
                Caption = 'Statut catalogue';
                RunObject = Page "Art_Var Statut";
                RunPageView = SORTING(CodePays, TauxTVA, CompteComptable) ORDER(Ascending);
                RunPageLink = CodePays = FIELD("No.");
            }


        }
        modify("Production BOM")
        {
            visible = false;
        }

        addlast(BillOfMaterials)
        {
            action("Production BOM Abbaye")

            {
                ApplicationArea = All;
                Caption = 'Production BOM';
                Image = BOM;

                trigger OnAction()
                var
                    ProductionHeader: Record "Production BOM Header";
                begin
                    // AD Le 10-12-2014
                    Clear(ProductionHeader);

                    if not ProductionHeader.Get(Rec."Production BOM No.") then
                        if Confirm(ESK001, false, Rec."No.") then begin
                            ProductionHeader.INIT();
                            ProductionHeader.Validate("No.", Rec."No.");
                            ProductionHeader.Validate(Description, Rec.Description);
                            ProductionHeader.Validate("Description 2", Rec."Description 2");
                            ProductionHeader.Validate(
                                "Unit of Measure Code",
                                Rec."Base Unit of Measure"
                            );
                            ProductionHeader.Insert;

                            Rec.Validate("Production BOM No.", ProductionHeader."No.");
                            Commit();
                        end;

                    ProductionHeader.SetRecFilter();
                    Page.RunModal(Page::"Production BOM", ProductionHeader);
                end;
            }

        }
    }
    var
        ESK001: Label 'Voulez vous créer la nomenclature ?';
}