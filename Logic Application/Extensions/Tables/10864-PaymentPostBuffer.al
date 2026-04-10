tableextension 50027 "Payment Post. Buffer" extends "Payment Post. Buffer" //10864
{
    procedure GetLine(Number: Integer)
    begin
        if Number = 1 then
            Find('-')
        else
            Next();
    end;
}

