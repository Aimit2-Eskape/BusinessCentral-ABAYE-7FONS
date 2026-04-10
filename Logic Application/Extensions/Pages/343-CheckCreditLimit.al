pageextension 50044 "Check Credit Limit" extends "Check Credit Limit" //343
{
    layout
    {
        addafter(HideMessage)
        {
            field("Payment in progress (LCY)"; Rec."Payment in progress (LCY)")
            {
                ApplicationArea = All;
            }
            field("Net amount (LCY)"; Rec."Balance (LCY)" + Rec."Payment in progress (LCY)")
            {
                Caption = 'Net amount (LCY)';
                Editable = false;
                ApplicationArea = All;
            }
            field("Date première facture échue"; Rec."Date première facture échue")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        Cust3: Record Customer;

    trigger OnAfterGetRecord()
    begin
        // FBO le 07-06-2017 => FE20170503
        Rec.CALCFIELDS("Date première facture échue");
    end;
}

