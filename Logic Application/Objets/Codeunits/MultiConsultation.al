codeunit 60035 "Multi-Consultation"
{

    trigger OnRun()
    begin
    end;

    procedure ChargerMagasinParDefaut(): Code[20]
    var
        LWhseEmployee: Record "Warehouse Employee";
        LCompanyInfo: Record "Company Information";
    begin

        // Recherche le code magasin à utiliser -> Soit celui de du salarié magasin, soit celui de la société.
        CLEAR(LWhseEmployee);
        LWhseEmployee.SETRANGE("User ID", USERID);
        LWhseEmployee.SETRANGE(Default, TRUE);
        IF LWhseEmployee.FINDFIRST() THEN
            EXIT(LWhseEmployee."Location Code")
        ELSE BEGIN
            LCompanyInfo.GET();
            IF LCompanyInfo."Location Code" <> '' THEN
                EXIT(LCompanyInfo."Location Code");
        END;
    end;
}

