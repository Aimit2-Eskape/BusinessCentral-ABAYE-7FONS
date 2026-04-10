pageextension 50072 "Sales Invoice" extends "Sales Invoice" //43
{
    layout
    {
        addafter("No.")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = all;
            }
        }
        modify("Assigned User ID")
        {
            Visible = false;
        }
        modify("Job Queue Status")
        {
            Visible = false;
        }
        modify(Status)
        {
            Visible = false;
        }
        moveafter("Sell-to Address 2"; "Sell-to County")
        addafter("Responsibility Center")
        {
            field("Shipping No."; Rec."Shipping No.")
            {
                ApplicationArea = all;
            }
            field("Posting No."; Rec."Posting No.")
            {
                ApplicationArea = all;
            }
            group(Paiement)
            {
                field("Payment Method Code E"; Rec."Payment Method Code")
                {
                    Caption = 'Payment Method Code';
                    ApplicationArea = all;
                }
                field("Scénario paiement E"; Rec."Scénario paiement")
                {
                    Caption = 'Scénario paiement';
                    ApplicationArea = all;
                }
                field("Montant paiement"; Rec."Montant paiement")
                {
                    ApplicationArea = all;
                }

            }
        }
        addafter("Foreign Trade")
        {
            group("NAViNégoce")
            {
                Caption = 'NAViNégoce';

                field("Scénario paiement"; Rec."Scénario paiement")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        addafter(CancelApprovalRequest)
        {
            action(CopierAdresse)
            {
                Caption = 'Copier Adresse';
                Promoted = true;
                PromotedIsBig = true;
                Image = CopyDepreciationBook;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    rec.CopyAddress; // ESKVN 1,0
                end;
            }
        }
    }
}