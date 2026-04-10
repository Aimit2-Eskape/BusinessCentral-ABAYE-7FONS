report 50097 "Màj statut client"
{


    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; customer)
        {

            trigger OnAfterGetRecord()
            var
                LrecCustLedgerEntries: Record "Cust. Ledger Entry";
            begin

                //LrecCustLedgerEntries.SETRANGE(LrecCustLedgerEntries."Customer No.", Customer."No.");
                //LrecCustLedgerEntries.SETRANGE(LrecCustLedgerEntries.Open,TRUE);
                //IF LrecCustLedgerEntries.FINDFIRST() THEN BEGIN
                Customer.VALIDATE(Customer.Blocked, Customer.Blocked::Invoice);
                Customer.MODIFY(FALSE);
                //END;
            end;

            trigger OnPreDataItem()
            begin
                Customer.SETFILTER(Customer."Nature Commande", '<>%1', Customer."Nature Commande"::Détaillant);
                Customer.SETRANGE(Customer.Blocked, Customer.Blocked::All);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

