tableextension 50023 "Production BOM Line Logic" extends "Production BOM Line" //99000772
{

    procedure TestRoutingLinkCode()
    begin
        exit; // AD Le 06-10-2015 => Specifique Savebag pas lieu chez 7FON

        if "Routing Link Code" = '' then
            FieldError("Routing Link Code");
    end;

    procedure GetLibelleSousRub(): Text[50]
    var
        LParam: Record "VN Generals Parameters";
    begin
        if LParam.Get('PROD_SRUB', "Code sous rubrique") then
            exit(LParam."Long Description 1");
    end;
}

