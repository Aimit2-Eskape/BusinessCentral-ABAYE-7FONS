pageextension 50147 "Customer Statistics FactBox" extends "Customer Statistics FactBox" //9082
{
    Caption = 'Customer Statistics - Bill-to Customer';
    layout
    {
        modify(Service)
        {
            Visible = false;
        }
        modify("Sales (LCY)")
        {
            Visible = false;
        }
        addafter("Balance (LCY)")
        {
            field("Date Première Facture"; Rec."Date Première Facture")
            {
                ApplicationArea = All;
            }
            field("Date Dernière Facture"; Rec."Date Dernière Facture")
            {
                ApplicationArea = All;
            }
            field("Nbre Facture Comptabilisée"; Rec."Nbre Facture Comptabilisée")
            {
                ApplicationArea = All;
            }
        }
        addafter("Sales (LCY)")
        {
            field(CAClient; CAClient)
            {
                Caption = 'Total Sales (LCY)';
                Visible = true;
                ApplicationArea = All;
                trigger OnDrillDown()
                VAR
                    CustLedgEntry: Record "Cust. Ledger Entry";
                    AccountingPeriod: Record 50;
                BEGIN
                    CustLedgEntry.RESET();
                    CustLedgEntry.SETRANGE("Customer No.", Rec."No.");
                    CustLedgEntry.SETRANGE(
                      "Posting Date", CALCDATE('<-1Y>', WORKDATE()), WORKDATE());
                    PAGE.RUNMODAL(PAGE::"Customer Ledger Entries", CustLedgEntry);

                end;
            }
        }
    }

    var
        CAClient: Decimal;

    Trigger OnAfterGetRecord()
    BEGIN
        CAClient := Rec.GetSalesLCYAvecDate(CALCDATE('<-1Y>', WORKDATE()), WORKDATE());
    END;

}

