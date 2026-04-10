report 50019 EtatStatReportTVAIntra
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\EtatStatReportTVAIntra.rdlc';
    Caption = 'Etat statistique par typologie de client et taux de TVA';

    dataset
    {
        dataitem(Integer; Integer)
        {
            column(LibellePays; query_TVAIntra.Name)
            {
            }
            column(GroupeComptaMarche; query_TVAIntra.Gen_Bus_Posting_Group)
            {
            }
            column(MontantTTC; query_TVAIntra.Sum_Amount_Including_VAT)
            {
            }
            column(TauxTVA; query_TVAIntra.TVAIntra)
            {
            }
            column(MontantTVAIntra; query_TVAIntra.Sum_Unit_Price)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF NOT query_TVAIntra.READ THEN
                    CurrReport.BREAK();
            end;

            trigger OnPreDataItem()
            begin
                query_TVAIntra.OPEN();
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

    var
        query_TVAIntra: Query EtatStatTVAIntra;
}

