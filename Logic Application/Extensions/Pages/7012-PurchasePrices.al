pageextension 50128 "Purchase Prices" extends "Purchase Prices ESK" //7012
{
    layout
    {
        addafter("Vendor No.")
        {
            field(GetVendorName; GetVendorName())
            {
                ApplicationArea = All;
                Caption = 'Nom';
            }
        }
    }
    procedure GetVendorName(): Text[30]
    var
        LVendor: Record Vendor;
    begin
        IF LVendor.GET(Rec."Vendor No.") THEN
            EXIT(LVendor.Name);
    end;
}

