tableextension 50512 "Contact Logic" extends Contact //5050
{
    fields
    {
        modify("Result Code")
        {
            trigger OnAfterValidate()
            begin
                //----------------------------------------------------------------------------------------------------------------------------------
                // Naviway => Pour geoLocalisation
                if "Result Code" = '200' then
                    "Change Coordinate" := false;
                //Fin Naviway
                //----------------------------------------------------------------------------------------------------------------------------------
            end;
        }
    }
}

