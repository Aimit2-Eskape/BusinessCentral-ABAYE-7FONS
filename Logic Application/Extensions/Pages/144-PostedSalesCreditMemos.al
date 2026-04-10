pageextension 50043 "Posted Sales Credit Memos" extends "Posted Sales Credit Memos" //144
{
    layout
    {

        addafter("Sell-to Customer Name")
        {
            field("External Document No."; Rec."External Document No.")
            {
                ApplicationArea = all;
            }
        }
    }
}

