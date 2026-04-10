pageextension 50020 "Accounting Periods" extends "Accounting Periods" //100
{
    actions
    {
        modify("F&iscally Close Year")
        {
            Promoted = true;
        }
        modify(CloseFiscalPeriod)
        {
            Promoted = true;
        }
        modify(ReopenFiscalPeriod)
        {
            Promoted = true;
        }
    }
}