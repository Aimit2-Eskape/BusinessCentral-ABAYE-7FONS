tableextension 50461 "Sales Line Discount Logic" extends "Sales Line Discount ESK"//7004 
{
    fields
    {
        modify("Code")
        {
            trigger OnAfterValidate()

            begin
                // ESKVN1.0 => Gestion du type 'TousLesArticles'
                IF Code <> '' THEN
                    CASE Type OF
                        Type::"All Items":
                            ERROR(Text003, FIELDCAPTION(Code));
                    END;
                // ESKVN1.0 => Gestion du type 'TousLesArticles'


            end;




            //   Description = 'ESKVN1.0 => NotBlank à faux.';  
        }

    }
    var
        Text003: Label '%1 must be blank.';



    procedure UpdateTotalDiscount() DiscTotal: Decimal
    var
        Disc1: Decimal;
        Disc2: Decimal;
        Disc3: Decimal;
    begin
        Disc1 := 1 - ("Line Discount 1 % ESK" / 100);
        Disc2 := 1 - ("Line Discount 2 % ESK" / 100);
        Disc3 := 1 - ("Line Discount 3 % ESK" / 100);
        DiscTotal := 100 - (Disc1 * Disc2 * Disc3 * 100);
    end;
}

