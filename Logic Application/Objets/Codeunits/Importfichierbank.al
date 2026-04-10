codeunit 60022 "Import fichier bank"
{
    TableNo = "Bank Acc. Reconciliation";

    trigger OnRun()
    var
        position: Integer;
        Ilecture: Integer;
        NoLigne: Integer;
        ModuloMontant: Text[10];
        tmp_dec: Decimal;
        longueur: Integer;
        Instream: InStream;
        NomFichier: Text[1024];
    begin
        Rec.TESTFIELD("Bank Account No.");
        Rec.TESTFIELD("Statement No.");

        // Fichier.TEXTMODE := TRUE;
        // Fichier.CREATETEMPFILE();
        // Fichier.CREATEINSTREAM(Instream);
        UPLOADINTOSTREAM('Import Rapprochements bancaires', '', ' All Files (*.*)|*.*', NomFichier, Instream);

        BankLine.SETRANGE("Bank Account No.", Rec."Bank Account No.");
        BankLine.SETRANGE("Statement No.", Rec."Statement No.");
        IF BankLine.FINDLAST() then
            NoLigne := BankLine."Statement Line No.";
        //decoupage du fichier avec des lignes de 120 caractaires


        WHILE NOT Instream.EOS DO BEGIN
            i := i + 1;
            longueur := Instream.READTEXT(TabLigne[i]);
        END;


        //création des lignes
        FOR Ilecture := 1 TO i DO BEGIN
            type_ligne := COPYSTR(TabLigne[Ilecture], 1, 2);
            IF EVALUATE(date_operaton, COPYSTR(TabLigne[Ilecture], 35, 6)) THEN;
            libéllé := COPYSTR(TabLigne[Ilecture], 49, 33);
            montant := COPYSTR(TabLigne[Ilecture], 91, 13);
            ModuloMontant := COPYSTR(TabLigne[Ilecture], 104, 1);
            ref := COPYSTR(TabLigne[Ilecture], 105, 15);
            interbanque := COPYSTR(TabLigne[Ilecture], 33, 2);

            IF type_ligne = '04' THEN BEGIN
                NoLigne := NoLigne + 10000;
                BankLine.INIT();
                BankLine."Bank Account No." := Rec."Bank Account No.";
                BankLine."Statement No." := Rec."Statement No.";
                BankLine."Statement Line No." := NoLigne;
                BankLine."Transaction Date" := date_operaton;
                BankLine.Description := libéllé;

                CASE ModuloMontant OF
                    '{':
                        montant := montant + '0';
                    '}':
                        montant := montant + '0';
                    'A':
                        montant := montant + '1';
                    'B':
                        montant := montant + '2';
                    'C':
                        montant := montant + '3';
                    'D':
                        montant := montant + '4';
                    'E':
                        montant := montant + '5';
                    'F':
                        montant := montant + '6';
                    'G':
                        montant := montant + '7';
                    'H':
                        montant := montant + '8';
                    'I':
                        montant := montant + '9';
                    'J':
                        montant := montant + '1';
                    'K':
                        montant := montant + '2';
                    'L':
                        montant := montant + '3';
                    'M':
                        montant := montant + '4';
                    'N':
                        montant := montant + '5';
                    'O':
                        montant := montant + '6';
                    'P':
                        montant := montant + '7';
                    'Q':
                        montant := montant + '8';
                    'R':
                        montant := montant + '9';
                END;

                EVALUATE(tmp_dec, montant);
                BankLine.VALIDATE("Statement Amount", tmp_dec / 100);
                IF "code interbanquaire" = 'D' THEN
                    BankLine.VALIDATE("Statement Amount", BankLine."Statement Amount" * -1);


                BankLine."Additional Transaction Info" := ref;
                BankLine.INSERT(TRUE);

            END;
        END;
    end;

    var
        TabLigne: array[1024] of Text[120];
        i: Integer;
        BankLine: Record "Bank Acc. Reconciliation Line";
        ModeleLine: Record "Bank Acc. Reconciliation Line";
        type_ligne: Text[30];
        Etablissement: Text[30];
        tmp: Text[30];
        guichet: Text[30];
        devise: Text[30];
        compte_banquaire: Text[30];
        interbanque: Text[30];
        date_operaton: Date;
        "libéllé": Text[50];
        "N° de remise": Text[30];
        "code exoneration": Text[30];
        montant: Text[30];
        ref: Text[30];
        NoLigne: Integer;
        Texte_: BigText;

    procedure Iitialisation("code banque": Code[10]; "Numero relevé": Code[10])
    begin
        ModeleLine.SETRANGE("Bank Account No.", "code banque");
        ModeleLine.SETRANGE("Statement No.", "Numero relevé");
        IF ModeleLine.FINDLAST() then;

        NoLigne := ModeleLine."Statement Line No.";
    end;

    procedure "code interbanquaire"(): Text[30]
    var
        int_tmp: Integer;
        parametre: Record "VN Generals Parameters";
    begin
        //ATTENTION LE sens des ecritures retourné et vue de la banque donc pour collé avec la compta il faut inversé le sens

        parametre.GET('OPE_BANQUE', interbanque);
        EXIT(parametre."Short Code");
    end;

    procedure "designation  interbanquaire"(): Text[30]
    var
        int_tmp: Integer;
        parametre: Record "VN Generals Parameters";
    begin
        //ATTENTION LE sens des ecritures retourné et vue de la banque donc pour collé avec la compta il faut inversé le sens

        parametre.GET('OPE_BANQUE', interbanque);
        //EXIT(parametre.LongDescription);

        EXIT(COPYSTR(parametre."Long Description 1", 1, 30));
    end;
}

