codeunit 50612 "Calcul Gencode"
{

    var
        ESK001: Label 'Le Gencode ne peut être calcul car la base dépasse 12 caractères.';
        i: Integer;
    // "NAViNégoceManagement": Codeunit "NAViNegoce Management";

    procedure CalculerGencode(_pItemNo: Code[20]): Code[13]
    var
        LInventorySetup: Record "Inventory Setup";
        LGencode: Code[20];
        LNoSerieMngt: Codeunit "No. Series";
    begin
        // IF NOT NAViNégoceManagement.ModuleEskapeActif('GENCODE') THEN
        //     EXIT('');


        // Test des paramètres
        LInventorySetup.GET();
        CASE LInventorySetup."Type Calcul Gencode" OF
            LInventorySetup."Type Calcul Gencode"::Souche:
                BEGIN
                    LInventorySetup.TESTFIELD("Gencode Nos.");
                END;
            LInventorySetup."Type Calcul Gencode"::"Radical + Souche":
                BEGIN
                    LInventorySetup.TESTFIELD("Gencode Nos.");
                    LInventorySetup.TESTFIELD(Radical);
                END;
            LInventorySetup."Type Calcul Gencode"::"N° Article":
                BEGIN
                    LInventorySetup.TESTFIELD(Radical);
                END;

        END;

        // Calcul du No suivant en fonction de la souche
        IF LInventorySetup."Type Calcul Gencode" IN [LInventorySetup."Type Calcul Gencode"::"Radical + Souche",
            LInventorySetup."Type Calcul Gencode"::Souche] THEN
            LGencode := LNoSerieMngt.GetNextNo(LInventorySetup."Gencode Nos.", WORKDATE, TRUE);

        // On cale la souche à 12 positions
        CASE LInventorySetup."Type Calcul Gencode" OF
            LInventorySetup."Type Calcul Gencode"::Souche:
                BEGIN
                    IF STRLEN(LGencode) > 12 THEN
                        ERROR(ESK001)
                    ELSE
                        FOR i := 12 DOWNTO STRLEN(LGencode) DO
                            LGencode += '0';
                END;
            LInventorySetup."Type Calcul Gencode"::"Radical + Souche":
                BEGIN
                    IF (STRLEN(LInventorySetup.Radical) + STRLEN(LGencode)) > 12 THEN
                        ERROR(ESK001)
                    ELSE BEGIN
                        FOR i := 12 DOWNTO (STRLEN(LInventorySetup.Radical) + STRLEN(LGencode)) DO
                            LGencode := '0' + LGencode;
                        LGencode := LInventorySetup.Radical + LGencode;
                    END;
                END;
            LInventorySetup."Type Calcul Gencode"::"N° Article":
                BEGIN
                    IF STRLEN(_pItemNo) > 12 THEN
                        ERROR(ESK001)
                    ELSE BEGIN
                        FOR i := 12 DOWNTO STRLEN(_pItemNo) DO
                            LGencode := '0' + _pItemNo;
                        LGencode := LInventorySetup.Radical + LGencode;
                    END;
                END;
        END;


        // Calcul de la clé
        LGencode := LGencode + FORMAT(STRCHECKSUM(LGencode, '131313131313', 10));

        // Retour
        EXIT(LGencode);
    end;
}

