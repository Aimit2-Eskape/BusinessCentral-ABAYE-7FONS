page 50067 "Upgrad BC"
{
    ApplicationArea = All;
    Caption = 'Migration BC';
    PageType = Card;
    SourceTable = Integer;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Informations';

                field(Description; DescriptionTxt)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                    MultiLine = true;
                    ToolTip = 'Cette page permet de migrer les données de tarification.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MigratePricing)
            {
                ApplicationArea = All;
                Caption = 'Migrer les tarifs';
                Image = MoveUp;
                ToolTip = 'Lance la migration des prix de vente, prix d\''achat et remises vers les nouvelles tables ESK.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    UpgradeData: Codeunit "Upgrade Data";
                begin
                    UpgradeData.MAJTarif();
                end;
            }
        }
    }

    var
        DescriptionTxt: Label 'Cette page permet de lancer la migration des données de tarification depuis les tables standard vers les tables ESK personnalisées.\\Tables migrées :\- Prix de vente\- Prix d\''achat\- Remises ligne de vente\- Remises ligne d\''achat';
}
