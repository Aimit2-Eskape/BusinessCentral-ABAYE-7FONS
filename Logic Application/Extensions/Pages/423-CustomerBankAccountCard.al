pageextension 50034 "Customer Bank Account Card" extends "Customer Bank Account Card" //423
{
    layout
    {
        addafter("RIB Checked")
        {
            field("LCR NA"; Rec."LCR NA")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the LCR NO field.';
            }
        }
    }
}

