pageextension 50042 "Sales & Receivables Setup" extends "Sales & Receivables Setup" //459
{
    layout
    {
        addfirst("NAViNégoce")
        {

            field("Mode de règlement LCR / relevé"; Rec."Mode de règlement LCR / relevé")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Mode de règlement LCR / relevé field.';
            }
            field("Scénario LCR sur relevé"; Rec."Scénario LCR sur relevé")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Scénario LCR sur relevé field.';
            }
            field("Ne pas créer de LCR débiteur"; Rec."Ne pas créer de LCR débiteur")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Ne pas créer de LCR débiteur field.';
            }
            field("Facturation Vente Transporteur"; Rec."Facturation Vente Transporteur")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Facturation Vente Transporteur field.';
            }
        }
        addafter("Background Posting")
        {
            group("Abbaye de sept fons")
            {
                group(Fichier)
                {
                    field("Fichier client"; Rec."Fichier client")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Fichier client field.';
                    }
                    field("Fichier Compta"; Rec."Fichier Compta")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Fichier Compta field.';
                    }
                    field("Sales Inv. PDF Folder Path"; Rec."Sales Inv. PDF Folder Path")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Chemin d''accès dossier PDF facture vente field.';
                    }
                }
                group(Racine)
                {
                    field("Racine fichier client"; Rec."Racine fichier client")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Racine fichier client field.';
                    }
                    field("Racine fichier compta"; Rec."Racine fichier compta")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Racine fichier compta field.';
                    }
                }
                group(Feuille)
                {
                    field("Modéle feuille compta"; Rec."Modéle feuille compta")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Modéle feuille compta field.';
                    }
                    field("Feuille compta"; Rec."Feuille compta")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Feuille compta field.';
                    }
                }
                group(LAD)
                {
                    field("Modèle Client Création LAD"; Rec."Modèle Client Création LAD")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Modèle Client Création LAD field.';
                    }
                    field("Code produit catalogue LAD"; Rec."Code produit catalogue LAD")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Code produit catalogue LAD field.';
                    }
                    field("Code Ressource Port LAD"; Rec."Code Ressource Port LAD")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Code Ressource Port LAD field.';
                    }
                    field("Code Ressource Remise LAD"; Rec."Code Ressource Remise LAD")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Code Ressource Remise LAD field.';
                    }

                    field("Lot LAD Nos."; Rec."Lot LAD Nos.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Posted Prepmt. Cr. Memo Nos. field.';
                    }
                    field("Lot Validation VPC Nos."; Rec."Lot Validation VPC Nos.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Posted Prepmt. Cr. Memo Nos. field.';
                    }
                    field("Période Vérif. dernier Doc"; Rec."Période Vérif. dernier Doc")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Période Vérif. dernier Doc field.';
                    }
                }
                field("Texte Pied BL Commerçants"; Rec."Texte Pied BL Commerçants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Texte Pied BL Commerçants field.';
                }
                field("Texte Pied Facture Commerçants"; Rec."Texte Pied Facture Commerçants")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Texte Pied Facture Commerçants field.';
                }
                field("Poids Limite Messagerie"; Rec."Poids Limite Messagerie")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Poids Limite Messagerie field.';
                }
                field("Transporteur Messagerie"; Rec."Transporteur Messagerie")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transporteur Messagerie field.';
                }
                field("Prestation Messagerie"; Rec."Prestation Messagerie")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Prestation Messagerie field.';
                }
                field("Transporteur si mobile"; Rec."Transporteur si mobile")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Transporteur si mobile field.';
                }
                field("Période récupération cde Prest"; Rec."Période récupération cde Prest")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Période récupération cde Prest field.';
                }
            }
        }
    }
}

