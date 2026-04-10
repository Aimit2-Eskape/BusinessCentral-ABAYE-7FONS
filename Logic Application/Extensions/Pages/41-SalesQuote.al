pageextension 50062 "Sales Quote" extends "Sales Quote" //41
{
    layout
    {

        moveafter(Status; "Quote Type")
        modify("Quote Type")
        {
            Visible = true;
        }
        moveafter("VAT Bus. Posting Group"; "External Document No.")


    }

}

