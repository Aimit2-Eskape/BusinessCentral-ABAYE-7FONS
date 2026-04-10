query 50000 "Tatal PAys"
{

    elements
    {
        dataitem("SalesInvoiceLine";"Sales Invoice Line")
        {
            DataItemTableFilter = Type=CONST("G/L Account");
            column(Gen_Bus_Posting_Group;"Gen. Bus. Posting Group")
            {
            }
            column(Exit_Point;"Exit Point")
            {
            }
            column(Sum_Amount;Amount)
            {
                Method = Sum;
            }
        }
    }
}

