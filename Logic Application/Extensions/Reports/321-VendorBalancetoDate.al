reportextension 50006 "Vendor - Balance to Date" extends "Vendor - Balance to Date" //321
{
    RDLCLayout = 'Extensions\Reports\RDLC\Vendor - Balance to Date.rdlc';

    dataset
    {
        add(Vendor)
        {
            column(DateEch; DateEchLbl)
            {
            }
        }
        add(VendLedgEntry3)
        {
            column(DueDate; FORMAT("Due Date"))
            {
            }
        }
    }

    var
        DateEchLbl: Label 'Date d''échéance';
}