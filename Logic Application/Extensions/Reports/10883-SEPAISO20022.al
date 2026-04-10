reportextension 50021 "SEPA ISO20022" extends "SEPA ISO20022"//10883
{
    dataset
    {
        modify("Payment Header")
        {
            trigger OnBeforeAfterGetRecord()
            begin
                IF "Bank Country/Region Code" = '' THEN "Bank Country/Region Code" := 'FR';
            end;
        }
    }

}