codeunit 50006 "Gestion LAD"
{
    var
        ESK001: Label 'Un nom de fichier doit être spécifié !';

    procedure OuvrirImageLAD(_pFichierLAD: Text[70])
    var
        LSetup: Record "Sales & Receivables Setup";
    begin
        IF _pFichierLAD = '' THEN
            ERROR(ESK001);

        /*
        LSetup.GET();
        LSetup.TESTFIELD("Chemin Image LAD");
        HYPERLINK(LSetup."Chemin Image LAD" + '\' + _pFichierLAD);
        */
        HYPERLINK(_pFichierLAD);

    end;
}

