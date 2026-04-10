pageextension 50084 "Bank Account Statement" extends "Bank Account Statement" //383
{
    DeleteAllowed = false;
    ModifyAllowed = true;
    layout
    {
        modify("Statement Date")
        {
            Editable = true;
        }
    }

}