tableextension 50140 "Warehouse Request" extends "Warehouse Request" //5765
{
    procedure GetDestinationName(): Text[50]
    var
        LVendor: Record Vendor;
        LCustomer: Record Customer;
        LLocation: Record Location;
    begin
        case "Destination Type" of
            "Destination Type"::Vendor:
                begin
                    LVendor.Get("Destination No.");
                    exit(LVendor.Name);
                end;
            "Destination Type"::Customer:
                begin
                    LCustomer.Get("Destination No.");
                    exit(LCustomer.Name);
                end;
            "Destination Type"::Location:
                begin
                    LLocation.Get("Destination No.");
                    exit(LLocation.Name);
                end;

        end;
    end;
}

