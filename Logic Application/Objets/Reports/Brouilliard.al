report 50004 Brouilliard
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Brouilliard.rdlc';

    dataset
    {
        dataitem(Broulliard; Broulliard)
        {
            column(Date_Broulliard; Broulliard.Date)
            {
            }
            column(journal_Broulliard; Broulliard.journal)
            {
            }
            column(Compte_Broulliard; Broulliard.Compte)
            {
            }
            column("montantdébit_Broulliard"; Broulliard."montant débit")
            {
            }
            column("montantcrédit_Broulliard"; Broulliard."montant crédit")
            {
            }
            column(Nombredepiece_Broulliard; Broulliard."Nombre de piece")
            {
            }

            trigger OnPreDataItem()
            var
                "Ligne import": Record "Ligne import";
                "Entete import": Record "Entete import";
            begin
                Broulliard.DELETEALL();
                "Entete import".FINDFIRST();
                REPEAT
                    "Ligne import".SETRANGE(num_ecriture2, "Entete import".num_ecriture);
                    "Ligne import".FINDFIRST();
                    REPEAT
                        IF "Ligne import".type_cpt = 'T' THEN
                            "Ligne import".cpt := '411xxxxxx';

                        IF NOT Broulliard.GET("Entete import".decr, "Entete import".journ, "Ligne import".cpt) THEN BEGIN
                            Broulliard.INIT();
                            Broulliard.Date := "Entete import".decr;
                            Broulliard.journal := "Entete import".journ;
                            Broulliard.Compte := "Ligne import".cpt;
                            Broulliard.INSERT;
                        END;

                        IF "Ligne import".sens = 'D' THEN
                            Broulliard."montant débit" := Broulliard."montant débit" + "Ligne import".mont
                        ELSE
                            Broulliard."montant crédit" := Broulliard."montant crédit" + "Ligne import".mont;

                        Broulliard."Nombre de piece" := Broulliard."Nombre de piece" + 1;
                        Broulliard.MODIFY();
                    UNTIL "Ligne import".NEXT() = 0;
                UNTIL "Entete import".NEXT() = 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

