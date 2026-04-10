pageextension 50056 "Payment Slip Subform Archive" extends "Payment Slip Subform Archive" //10878
{
    layout
    {
        addafter("Account No.")
        {
            field(Nom; GetName())
            {
                ApplicationArea = All;
                Caption = 'Nom';
            }
        }
    }

    procedure GetName(): Text[60]
    var
        _RecVendor: Record Vendor;
        _RecCust: Record Customer;
    begin

        CASE Rec."Account Type" OF
            Rec."Account Type"::Customer:
                BEGIN
                    IF _RecCust.GET(Rec."Account No.") THEN;
                    EXIT(_RecCust.Name);
                END;
            Rec."Account Type"::Vendor:
                BEGIN
                    IF _RecVendor.GET(Rec."Account No.") THEN;
                    EXIT(_RecVendor.Name);
                END;
            ELSE
                EXIT(' ')
        END;
    end;
}

