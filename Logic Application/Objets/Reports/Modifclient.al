report 50098 "Modif client"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; customer)
        {

            trigger OnAfterGetRecord()
            var
                LParam: Record "VN Generals Parameters";
            begin
                Customer.GestionNomComplet;

                CASE Customer."Code Nature Cde" OF
                    '1':
                        Customer.VALIDATE("Nature Commande", Customer."Nature Commande"::"V.P.C.");
                    '2':
                        Customer.VALIDATE("Nature Commande", Customer."Nature Commande"::Détaillant);
                    '6':
                        Customer.VALIDATE("Nature Commande", Customer."Nature Commande"::Export);
                END;


                Customer.MODIFY(FALSE);

                IF Customer.Particule <> '' THEN
                    IF NOT LParam.GET('CLI_PARTICULE', Customer.Particule) THEN BEGIN
                        LParam.Type := 'CLI_PARTICULE';
                        LParam.Code := Customer.Particule;
                        LParam."Short Description" := LParam.Code;
                        LParam."Long Description 1" := LParam.Code;
                        LParam.INSERT;

                    END;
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

