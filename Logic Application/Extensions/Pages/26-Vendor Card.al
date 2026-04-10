pageextension 50007 "Vendor Card" extends "Vendor Card" //26
{
    layout
    {
        addafter("Home Page")
        {
            field("Code Accès Site"; Rec."Code Accès Site")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Code Accès Site field.';
            }
        }
        addafter("Shipment Method Code")
        {
            field("Agreed Place"; Rec."Agreed Place")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Agreed Place field.';
            }
        }
        
            addfirst("NAViNégoce : Statistics")
            {
              
                field("Vendor Marked"; Rec."Vendor Marked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Fournisseur sensible field.';
                }
               
                field("Délai ETD -> ETA"; Rec."Délai ETD -> ETA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Délai ETD -> ETA field.';
                }
            }       
       
    }

    actions
    {
        addafter(History)
        {
            group("Cap Alliance")
            {
                Caption = 'Cap Alliance';
                action("Liste fichiers")
                {
                    Caption = 'Liste fichiers';
                    ApplicationArea = All;
                    Image = List;
                    ToolTip = 'Executes the Liste fichiers action.';
                    trigger OnAction()
                    begin
                        Rec.OpenFolder();
                    end;
                }
                action("Ca Direct Client")
                {
                    Caption = 'Ca Direct Client';
                    RunObject = page "Mini Sales Invoice 2 Subform";
                    RunPageView = sorting("Document Type", "Sell-to Customer No.", "Document No.", "Line No.") order(ascending);
                    RunPageLink = "Document No." = field("No.");
                    Promoted = true;
                    Image = Sales;
                    PromotedCategory = Process;
                    ApplicationArea = All;
                    ToolTip = 'Executes the Ca Direct Client action.';
                }
            }
        }
    }
}