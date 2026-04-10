pageextension 50026 "Posted Purchase Receipts" extends "Posted Purchase Receipts" //145
{
    layout
    {
        addafter("Shipment Method Code")
        {
            field(Closed; Rec.Closed)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Closed field.';
            }
        }
    }
}

