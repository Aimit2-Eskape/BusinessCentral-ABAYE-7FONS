tableextension 50482 "Item Journal Line Logic" extends "Item Journal Line" //83
{
    procedure GetDescr2(_pNo: Code[20]): Text[50]
    var
        LItem: Record Item;
        LItemvariant: Record "Item Variant";
    begin
        if "Variant Code" <> '' then begin
            if LItemvariant.Get(_pNo, "Variant Code") then
                exit(LItemvariant."Description 2");
        end
        else
            if LItem.Get(_pNo) then
                exit(LItem."Description 2");
    end;
}