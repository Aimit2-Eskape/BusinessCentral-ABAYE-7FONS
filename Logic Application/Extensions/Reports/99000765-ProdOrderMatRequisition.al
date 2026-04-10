reportextension 50019 "Prod. Order - Mat. Requisition" extends "Prod. Order - Mat. Requisition" //99000765
{
    RDLCLayout = 'Extensions\Reports\RDLC\Prod_ Order - Mat_ Requisition.rdlc';

    dataset
    {
        add("Production Order")
        {
            column(DelaiProd; "Production Order"."Délai de production (SSAA)")
            {
            }
        }

        modify("Prod. Order Component")
        {
            trigger OnAfterPreDataItem()
            var
                myInt: Integer;
            begin
                // AD Le 08-01-2015
                IF RoutingLinkCodeFilter <> '' THEN
                    "Prod. Order Component".SETFILTER("Routing Link Code", RoutingLinkCodeFilter);
            end;
        }

        add("Prod. Order Component")
        {
            column(Desc2_ProdOrderComp; "Description 2")
            {
                IncludeCaption = true;
            }
            column(RoutingLinkCode_ProdOrderComp; "Routing Link Code")
            {
            }
        }
    }

    requestpage
    {

        layout
        {
            addlast(Content)
            {
                group(Filter)
                {
                    Caption = 'Filter';
                    field("Filtre Code Lien"; RoutingLinkCodeFilter)
                    {
                        Caption = 'Filtre Code Lien';
                        TableRelation = "Routing Link";
                    }
                }

            }
        }
    }

    var
        RoutingLinkCodeFilter: Code[10];

}