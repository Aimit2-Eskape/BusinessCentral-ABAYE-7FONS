codeunit 50074 "Recepurer Cde Prestashop"
{

    trigger OnRun()
    var
        CuRest: Codeunit 50073;
        Window: Page "Date Limite";
        LDate: Date;
        LDateTxt: Text[10];
    begin
        if Window.RunModal() = action::OK then
            LDate := Window.GetDate();
        IF LDate = 0D THEN ERROR('Date obligatoire !');

        CuRest.RechercheCommandesAIntegrer(LDate);
    end;
}

