xmlport 50004 "Import control solde client"
{
    FieldSeparator = '|';
    Format = VariableText;
    RecordSeparator = '<LF>';

    schema
    {
        textelement(root)
        {
            tableelement(Integer; Integer)
            {
                AutoSave = false;
                XmlName = 'Integer';
                UseTemporary = true;
                textelement(c_client)
                {
                }
                textelement(n_client)
                {
                }
                textelement(solde)
                {
                }

                trigger OnAfterInsertRecord()
                var
                    entete: Record "Entete import";
                    ligne: Record "Ligne import";
                begin
                    window.UPDATE(1, c_client);

                    IF client.GET(c_client) THEN BEGIN
                        // solde := Utilitaire.FormatDec(solde);
                        // EVALUATE(client."Solde SADV", solde);
                        // client.MODIFY();
                        client.CALCFIELDS(Balance);
                        IF client.Balance <> client."Solde SADV" THEN
                            client.MARK := TRUE;
                    END;
                end;
            }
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

    trigger OnInitXmlPort()
    begin
        window.OPEN('Import client #1#######');
    end;

    trigger OnPostXmlPort()
    begin
        window.CLOSE;

        client.MARKEDONLY := TRUE;
        IF NOT client.FINDFIRST() THEN
            MESSAGE('Aucun écart trouvé')
        ELSE BEGIN
            MESSAGE('Des écarts ont été trouvés');
            PAGE.RUN(Page::"Customer List", client);
        END;
    end;

    var
        client: Record Customer;
        // Utilitaire: Codeunit "NAViNegoce Management";
        window: Dialog;
}

