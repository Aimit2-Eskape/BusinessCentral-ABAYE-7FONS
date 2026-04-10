pageextension 50037 "Standard Customer Sales Codes" extends "Standard Customer Sales Codes" //173
{
    layout
    {
        modify(Code)
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                StdSalesCode: Record "Standard Sales Code";
            begin
                if Rec.Code <> '' then
                    StdSalesCode.Get(Rec.Code);

                if Page.RunModal(0, StdSalesCode) = Action::LookupOK then
                    Rec.Validate(Code, StdSalesCode.Code);
            end;
        }
    }
}

