tableextension 50528 "G/L Entry Logic" extends "G/L Entry" //17
{

    procedure GetName() _Name: Text
    var
        _Cust: Record Customer;
        _vend: Record Vendor;
    begin
        IF "Source Type" = "Source Type"::Customer THEN BEGIN
            IF _Cust.GET("Source No.") THEN
                _Name := _Cust.Name;
        END
        ELSE
            IF "Source Type" = "Source Type"::Vendor THEN
                IF _vend.GET("Source No.") THEN
                    _Name := _vend.Name;
    end;
}

