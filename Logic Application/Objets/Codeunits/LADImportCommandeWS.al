codeunit 50042 "LAD Import Commande WS"
{

    trigger OnRun()
    begin
    end;

    procedure InsertLineData(RecLADData: Record "LAD Import Données"; Data: Text[1024])
    begin
        RecLADData."Données Ligne 1" := COPYSTR(Data, 1, 250);
        RecLADData."Données Ligne 2" := COPYSTR(Data, 251, 250);
        RecLADData."Données Ligne 3" := COPYSTR(Data, 501, 250);
        RecLADData."Données Ligne 4" := COPYSTR(Data, 751, 250);
        RecLADData."Données Ligne 5" := COPYSTR(Data, 1001, 250);
        RecLADData.MODIFY();
    end;
}

