codeunit 50024 "Fonction EDI"
{


    procedure PurgeAccents(chaine: Text[1024]): Text[1024]
    var
        NewChaine: Text[1024];
        c: Char;
    begin
        NewChaine := CONVERTSTR(chaine, 'ÀÁÂÃÄÅÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖÙÚÛÜÝàáâãäåçèéêëìíîïðñòóôõöùúûüýÿ', 'AAAAAACEEEEIIIIDNOOOOOUUUUYaaaaaaceeeeiiiidnooooouuuuyy');
        // AD Le 05-03-2013
        c := 13;
        NewChaine := DELCHR(NewChaine, '=', FORMAT(c));
        // MC Le 29-05-2013 => Suppression du "LF"
        c := 10;
        NewChaine := DELCHR(NewChaine, '=', FORMAT(c));
        // FIN MC Le 29-05-2013

        // FIN AD Le 05-03-2013
        EXIT(NewChaine);
    end;

    procedure FormatBoolean(Value: Boolean): Text[1]
    begin
        EXIT(FORMAT(Value, 0, 2));
    end;

    procedure FormatInteger(Value: Integer): Text[30]
    begin
        EXIT(FORMAT(Value));
    end;

    procedure FormatDecimal(Value: Decimal): Text[50]
    begin
        EXIT(FORMAT(Value, 0, '<Precision,2:><Sign><Integer><Decimals><Comma,,>'));
    end;

    procedure FormatDate(Value: Date): Text[10]
    begin
        EXIT(FORMAT(Value, 0, '<Day,2>/<Month,2>/<Year>'));
    end;

    procedure PurgeAddresse(chaine: Text[1024]): Text[1024]
    var
        NewChaine: Text[1024];
        c: Char;
        char: Text;
    begin
        NewChaine := PurgeAccents(chaine);

        NewChaine := CONVERTSTR(NewChaine, ',*°-', '    ');

        char := '''';
        NewChaine := CONVERTSTR(NewChaine, char, ' ');

        IF NewChaine = ' ' THEN NewChaine := '';

        // FIN AD Le 05-03-2013
        EXIT(NewChaine);
    end;

    procedure PurgeAddresseABBAYE(chaine: Text[1024]): Text[1024]
    var
        NewChaine: Text[1024];
        c: Char;
        char: Text;
    begin
        NewChaine := PurgeAddresse(chaine);
        IF NewChaine = ' ' THEN NewChaine := '';
        IF NewChaine = '' THEN NewChaine := '.';

        // FIN AD Le 05-03-2013
        EXIT(NewChaine);
    end;
}

