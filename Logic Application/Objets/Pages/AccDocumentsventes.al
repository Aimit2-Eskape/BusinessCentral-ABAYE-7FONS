page 60094 "Acc Documents ventes"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Finance Cue";

    layout
    {
        area(content)
        {
            cuegroup(Payments)
            {
                Caption = 'Payments';
                field("Overdue Sales Documents"; Rec."Overdue Sales Documents")
                {
                    DrillDownPageID = "Customer Ledger Entries";
                    ApplicationArea = all;
                }
                field("Sales Return Orders - All"; Rec."Sales Return Orders - All")
                {
                    DrillDownPageID = "Sales Order List";
                    ApplicationArea = all;
                }
                field("Customers - Blocked"; Rec."Customers - Blocked")
                {
                    DrillDownPageID = "Customer List";
                    ApplicationArea = all;
                }

                actions
                {
                    action("Edit Cash Receipt Journal")
                    {
                        Caption = 'Edit Cash Receipt Journal';
                        RunObject = Page "Cash Receipt Journal";
                        ApplicationArea = All;
                    }
                    action("New Sales Credit Memo")
                    {
                        Caption = 'New Sales Credit Memo';
                        RunObject = Page 44;
                        RunPageMode = Create;
                        ApplicationArea = All;
                    }
                }
            }
            cuegroup("Document Approvals")
            {
                Caption = 'Document Approvals';
                field("SOs Pending Approval"; Rec."SOs Pending Approval")
                {
                    DrillDownPageID = "Sales Order List";
                    ApplicationArea = all;
                }
                field("Approved Sales Orders"; Rec."Approved Sales Orders")
                {
                    DrillDownPageID = "Sales Order List";
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.RESET();
        IF NOT Rec.GET() THEN BEGIN
            Rec.INIT();
            Rec.INSERT();
        END;

        Rec.SETFILTER("Overdue Date Filter", '<%1', WORKDATE());
    end;
}

