pageextension 50008 "Payment Line Modification" extends "Payment Line Modification"//10871 
{
    trigger OnModifyRecord(): Boolean
    begin
        Rec.MODIFY();
        EXIT(FALSE);
    end;
}

