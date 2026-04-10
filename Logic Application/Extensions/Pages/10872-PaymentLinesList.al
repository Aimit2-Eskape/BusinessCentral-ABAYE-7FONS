pageextension 50009 "Payment Lines List" extends "Payment Lines List" //10872
{
    layout
    {
        addafter("Document No.")
        {
            field("External Document No."; Rec."External Document No.")
            {
                ApplicationArea = all;
            }
        }
    }

}

