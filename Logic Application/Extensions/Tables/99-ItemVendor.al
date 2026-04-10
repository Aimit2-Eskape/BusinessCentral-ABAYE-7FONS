tableextension 50192 "Item Vendor" extends "Item Vendor" //99
{
    procedure CheckItemCrossRefLicense(): Boolean
    var
        LicensePermission: Record "License Permission";
    begin
        exit;// AD Le 19-12-2014

        LicensePermission.SetRange("Object Type", LicensePermission."Object Type"::Table);
        LicensePermission.SetRange("Object Number", Database::"Item Reference");
        LicensePermission.SetFilter("Insert Permission", '<>%1', LicensePermission."Insert Permission"::" ");
        LicensePermission.SetFilter("Execute Permission", '<>%1', LicensePermission."Execute Permission"::" ");
        if LicensePermission.FindFirst() then
            exit(true);
        exit(false);
    end;

    procedure GetNameFournisseur(): Text[50]
    var
        Lvendor: Record Vendor;
    begin
        if Lvendor.Get("Vendor No.") then
            exit(Lvendor.Name);
    end;
}

