codeunit 50613 "Banque Société Par Défaut"
{
    procedure GetBank(_pAccBank: Code[10]; _pRespCenterCode: Code[10]): Code[10]
    var
        LUserSetupMngt: Codeunit "User Setup Management";
        LUserRespCenter: Code[10];
        LRespCenter: Record "Responsibility Center";
        LUserBank: Code[10];
        LCompanyInfo: Record "Company Information";
    begin
        // IF NOT Utilitaire.ModuleEskapeActif('BANKSOCDEF') THEN
        //     EXIT;

        LCompanyInfo.GET();
        LUserRespCenter := LCompanyInfo."Responsibility Center";
        LUserBank := LCompanyInfo."Default Bank Account No.";

        //TODO  LUserRespCenter := LUserSetupMngt.GetSalesFilter2(USERID);

        IF LUserRespCenter <> '' THEN
            _pRespCenterCode := LUserRespCenter;
        IF LRespCenter.GET(_pRespCenterCode) THEN
            IF LRespCenter."Company Bank Account No." <> '' THEN
                LUserBank := LRespCenter."Company Bank Account No.";
        IF _pAccBank <> '' THEN
            EXIT(_pAccBank);

        EXIT(LUserBank);
    end;
}

