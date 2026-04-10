pageextension 50070 "Sales Credit Memo" extends "Sales Credit Memo" //44
{
    layout
    {
        addafter("No.")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = All;
            }
        }
        addafter(Status)
        {
            field("Posting No."; Rec."Posting No.")
            {
                ApplicationArea = All;
            }
            field("Ship-to Code"; Rec."Ship-to Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("Applies-to ID")
        {
            field("EDi Source Invoice No."; Rec."EDi Source Invoice No.")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("Move Negative Lines")
        {
            action(CopierAdresse)
            {
                Caption = 'Copier Adresse';
                Image = CopyDepreciationBook;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
            }
            separator(" ")
            {
            }
        }
    }
}

