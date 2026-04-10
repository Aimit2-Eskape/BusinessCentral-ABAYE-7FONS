pageextension 50045 "Purchases & Payables Setup" extends "Purchases & Payables Setup" //460
{
    layout
    {
        addafter("Posted Invoice Nos.")
        {
            field("Off Posted Invoice Nos."; Rec."Off Posted Invoice Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Posted Invoice Nos. field.';
            }
        }
        addafter("Notify On Success")
        {
            group("NaviNégoce")
            {
                Caption = 'NaviNégoce';
                field("Délai ETD -> ETA"; Rec."Délai ETD -> ETA")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Délai ETD -> ETA field.';
                }
                field("Délai ETA -> Réception"; Rec."Délai ETA -> Réception")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Délai ETA -> Réception field.';
                }
            }
        }
    }
}

