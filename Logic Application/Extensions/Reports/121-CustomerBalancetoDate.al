reportextension 50002 "Customer - Balance to Date" extends "Customer - Balance to Date"//121
{
    RDLCLayout = 'Extensions\Reports\RDLC\Customer - Balance to Date.rdlc';
    dataset
    {
        add(CustLedgEntry3)
        {
            column(DueDate; FORMAT("Due Date"))
            {
            }
        }
        // Add changes to dataitems and columns here
    }

    var
        DateEchéance: Label 'Date d''échéance';

}