codeunit 50075 "Intégrer Cde Prestashop"
{

    trigger OnRun()
    var
        CuRest: Codeunit 50073;
        Window: Page "Date Limite";
        LDate: Date;
    begin
        IF Window.RunModal() = action::OK then
            LDate := Window.GetDate();
        CuRest.IntégrerCommandesNav(LDate);
    end;
}

