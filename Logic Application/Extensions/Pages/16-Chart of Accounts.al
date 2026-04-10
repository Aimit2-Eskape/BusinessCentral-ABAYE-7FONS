pageextension 50003 "Chart of Accounts" extends "Chart of Accounts" //16
{
    actions
    {
        modify("Detail Trial Balance")
        {
            Visible = false;
        }
        addafter("Detail Trial Balance")
        {
            action("Detail Trial Balance 2")
            {
                ApplicationArea = All;
                Caption = 'Detail Trial Balance';
                Image = "Report";
                RunObject = report "G/L Detail Trial Balance";
                ToolTip = 'View a detail trial balance for the general ledger accounts that you specify.';
            }
        }
        modify("Trial Balance")
        {
            Visible = false;
        }
        addafter("Trial Balance")
        {
            action("Trial Balance 2")
            {
                ApplicationArea = All;
                Caption = 'Trial Balance';
                Image = "Report";
                RunObject = report "G/L Trial Balance";
                ToolTip = 'View the chart of accounts that have balances and net changes.';
                AboutTitle = 'Get the financial overview';
                AboutText = 'With the **Trial Balance** reports you get the balance sheet, income statement, or the full trial balance.';
            }
        }
        addafter("G/L Register")
        {
            action(Journal)
            {
                ApplicationArea = All;
                Caption = 'Journal';
                RunObject = report Journals;
                Promoted = true;
                Image = Journal;
                PromotedCategory = Report;
                ToolTip = 'Executes the Journal action.';
            }
        }
    }
}