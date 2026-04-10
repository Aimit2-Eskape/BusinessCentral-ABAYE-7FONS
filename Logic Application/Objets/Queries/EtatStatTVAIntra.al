query 50001 EtatStatTVAIntra
{

    elements
    {
        dataitem("SalesInvoiceLine";"Sales Invoice Line")
        {
            SqlJoinType = LeftOuterJoin;
            DataItemTableFilter = TVAIntra=FILTER(<>0);
            column(Sum_Amount_Including_VAT;"Amount Including VAT")
            {
                Method = Sum;
            }
            column(TVAIntra;TVAIntra)
            {
                ColumnFilter = TVAIntra=FILTER(<>0);
            }
            column(Sum_Unit_Price;"Unit Price")
            {
                ColumnFilter = Sum_Unit_Price=FILTER(<>0);
                Method = Sum;
            }
            column(CodePaysCustomer;CodePaysCustomer)
            {
            }
            column(Gen_Bus_Posting_Group;"Gen. Bus. Posting Group")
            {
            }
            dataitem("CountryRegion";"Country/Region")
            {
                DataItemLink = Code="SalesInvoiceLine".CodePaysCustomer;
                column(Name;Name)
                {
                }
            }
        }
    }
}

