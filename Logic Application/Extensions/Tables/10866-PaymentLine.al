tableextension 50500 "Payment Line Logic" extends "Payment Line" //10866
{
    fields
    {
        modify("Account No.")
        {
            trigger OnAfterValidate()
            begin
                //ESK
                Rec.GetNameDesc();
                //Esk
            end;
        }

    }

    procedure GetNameDesc(): Text[60]
    var
        _RecVendor: Record Vendor;
        _RecCust: Record Customer;
        _GlAccount: Record "G/L Account";
    begin
        Description := '';
        case "Account Type" of
            "Account Type"::Customer:
                begin
                    if _RecCust.Get("Account No.") then;
                    Description := _RecCust.Name;
                end;
            "Account Type"::Vendor:
                begin
                    if _RecVendor.Get("Account No.") then;
                    Description := _RecVendor.Name;
                end;
            "Account Type"::"G/L Account":
                begin
                    if _GlAccount.Get("Account No.") then;
                    Description := _GlAccount.Name;
                end;

        end;
    end;
}

