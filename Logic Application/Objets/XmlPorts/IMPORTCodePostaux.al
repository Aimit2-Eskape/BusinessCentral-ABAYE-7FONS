xmlport 50011 "IMPORT Code Postaux"
{
    Direction = Import;
    FieldSeparator = ';';
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement(Integer; Integer)
            {
                AutoSave = false;
                XmlName = 'integer';
                textattribute(_CodePostal)
                {
                }
                textattribute(_Libelle)
                {
                }
                textattribute(_depart)
                {
                }

                trigger OnBeforeInsertRecord()
                var
                    RecCp2: Record 225;
                begin
                    CLEAR(RecCP);
                    _Libelle := COPYSTR(_Libelle, 1, 30);
                    RecCP.VALIDATE(Code, _CodePostal);
                    RecCP."Search City" := _Libelle;

                    RecCp2.SETCURRENTKEY("Search City");
                    RecCp2.SETRANGE("Search City", RecCP."Search City");
                    RecCp2.SETRANGE(Code, RecCP.Code);
                    IF RecCp2.FINDFIRST() THEN currXMLport.SKIP();


                    RecCP.VALIDATE(City, _Libelle);
                    RecCP.VALIDATE("Country/Region Code", 'FR');
                    //RecCP.VALIDATE(County, _depart);
                    RecCP.Import := TRUE;
                    IF RecCP.INSERT(TRUE) THEN;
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

    trigger OnPreXmlPort()
    begin
        RecCP.SETRANGE(Import, TRUE);
        RecCP.DELETEALL();
    end;

    var
        RecCP: Record 225;
}

