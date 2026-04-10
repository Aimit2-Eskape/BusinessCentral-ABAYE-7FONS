pageextension 50103 "Whse. Receipt Subform" extends "Whse. Receipt Subform" //5769
{
    layout
    {
        modify("Description 2")
        {
            Visible = true;
        }
        addafter("Qty. per Unit of Measure")
        {
            field("Close Line"; Rec."Close Line")
            {
                ApplicationArea = All;
            }
        }
    }
}

