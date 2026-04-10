pageextension 50182 "Change Status on Prod. Order" extends "Change Status on Prod. Order" //99000882
{
    layout
    {
        addafter(ReqUpdUnitCost)
        {
            field("<MultipleQty>"; MultipleQty)
            {
                Caption = 'Multiple Quantity (0 for all)';
                MinValue = 0;
                ToolTip = 'Set 0 to turn equivalent quantity';
                ApplicationArea = all;
            }
        }
    }

    var
        MultipleQty: Integer;

    trigger OnOpenPage()
    begin
        // FBO le 30-11-2017
        ReqUpdUnitCost := TRUE;
    end;

}

