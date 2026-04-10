tableextension 50410 "Shipement Packaging" extends "Shipement Packaging" //50010
{

    fields
    {
        modify("Packaging Code")
        {
            trigger OnAfterValidate()
            var
                parametre: Record "VN Generals Parameters";
            begin
                parametre.GET('EMBALLAGE', "Packaging Code");
                Weight := parametre."Decimal 1";
            end;
        }
    }
}

