report 50067 "Filtre article"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "Gen. Prod. Posting Group";

            trigger OnPreDataItem()
            begin
                CurrReport.BREAK();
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

    procedure Recup_filtre(var _Item: Record Item)
    begin
        _Item.COPY(Item);
    end;
}

