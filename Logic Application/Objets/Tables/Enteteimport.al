tableextension 50440 "Entete import" extends "Entete import" //50040
{
    DrillDownPageID = 50030;
    LookupPageID = 50030;

    trigger OnDelete()
    var
        ligne: Record "Ligne import";
    begin
        ligne.SETRANGE(num_ecriture2, num_ecriture);
        IF ligne.FINDFIRST() THEN
            ligne.DELETEALL();
    end;
}

