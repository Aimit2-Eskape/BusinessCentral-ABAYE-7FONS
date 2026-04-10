pageextension 50035 "Payment Methods" extends "Payment Methods" //427
{
    layout
    {
        addafter("Pmt. Export Line Definition")
        {
            field("Scénario règlement (Monosoc)"; Rec."Scénario règlement (Monosoc)")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Scénario règlement (Monosoc) field.';

                trigger OnValidate()
                begin
                    //FBR Le 10-09-2013 =>Gestion des LCR
                end;
            }
            field("LCR NA"; Rec."LCR NA")
            {
                Visible = false;
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the LCR NO field.';
            }
            field("EDI Code"; Rec."EDI Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Code EDI field.';
            }
        }
    }
}

