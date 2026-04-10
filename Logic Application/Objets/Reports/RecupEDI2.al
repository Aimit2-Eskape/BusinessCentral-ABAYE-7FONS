report 50099 "Recup EDI 2"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("EDI Ordes Header__"; "EDI Ordes Header__")
        {

            trigger OnAfterGetRecord()
            var
                TmpEDI: Record "Lot VPC";
                LigneEDI: Record "EDI Orders Line___";
            begin



                IF TmpEDI.GET("EDI Ordes Header__"."EDI Document No") THEN BEGIN
                    "EDI Ordes Header__"."Edition status" := FALSE;
                    "EDI Ordes Header__".MODIFY();
                    CurrReport.SKIP();
                END;


                LigneEDI.SETRANGE("EDI Document Type", "EDI Ordes Header__"."EDI Document Type");
                LigneEDI.SETRANGE("EDI Document No", "EDI Ordes Header__"."EDI Document No");
                LigneEDI.DELETEALL();


                "EDI Ordes Header__".DELETE;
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

