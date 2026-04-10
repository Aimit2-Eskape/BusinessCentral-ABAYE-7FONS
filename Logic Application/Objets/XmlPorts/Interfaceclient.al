xmlport 50002 "Interface client"
{
    FieldSeparator = ';';
    Format = VariableText;
    RecordSeparator = '<LF>';
    UseRequestPage = false;

    schema
    {
        textelement(root)
        {
            tableelement(Customer; Customer)
            {
                AutoSave = false;
                XmlName = 'InterfaceClient';
                textelement(tmp)
                {
                }
                fieldelement(No_; Customer."No.")
                {
                }
                textelement(tmp1)
                {
                }
                textelement(tmp2)
                {
                }
                fieldelement(Name; Customer.Name)
                {
                }
                textelement(tmp3)
                {
                }
                fieldelement(Adresse; Customer.Address)
                {
                }
                fieldelement(Adresse2; Customer."Address 2")
                {
                }
                fieldelement(PostCode; Customer."Post Code")
                {
                }
                fieldelement(City; Customer.City)
                {
                }
                textelement(tmp_pays)
                {
                }
                textelement(tmp4b)
                {
                }
                fieldelement("PhoneNo."; Customer."Phone No.")
                {
                }
                fieldelement("TelexNo."; Customer."Telex No.")
                {
                }
                textelement("_Catégorie")
                {
                }
                textelement(tmp4)
                {
                }
                textelement(tmp5)
                {
                }
                textelement(tmp6)
                {
                }
                textelement(tmp7)
                {
                }
                textelement(tmp8)
                {
                }
                textelement(tmp9)
                {
                }
                textelement(tmp10)
                {
                }
                textelement(tmp11)
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    _Catégorie := '';
                end;

                trigger OnAfterModifyRecord()
                begin

                    CLEAR(TemplateMgt);
                    CLEAR(RecRef);
                    IF Customer."No." = '' THEN
                        currXMLport.SKIP();
                    IF Customer.INSERT THEN BEGIN

                        RecRef.GETTABLE(Customer);
                        IF _Catégorie <> '' THEN
                            _Catégorie := 'CLT_' + _Catégorie
                        ELSE
                            _Catégorie := 'CLT_0';

                        TemplateHeader.GET(_Catégorie);
                        TemplateMgt.UpdateRecord(TemplateHeader, RecRef);
                        Customer.GET(No_);


                        Customer.VALIDATE("Country/Region Code", ConvPays(tmp_pays));

                    END;
                    Customer.VALIDATE("Customer Posting Group", 'CLIENT');

                    IF n_compte_banquaire <> '' THEN BEGIN
                        CustomerBank."Customer No." := Customer."No.";
                        CustomerBank.Code := '1';
                        CustomerBank.Name := dom1;
                        CustomerBank."Bank Branch No." := c_guichet;
                        CustomerBank."Bank Account No." := n_compte_banquaire;
                        CustomerBank."Agency Code" := c_bq;
                        CustomerBank.VALIDATE("RIB Key", cle_rib);
                        IF NOT CustomerBank.INSERT THEN CustomerBank.MODIFY();
                        Customer."Preferred Bank Account Code" := '1';

                        Customer.MODIFY();
                    END
                    ELSE BEGIN
                        /*
                            IF _Catégorie<>'' THEN
                            _Catégorie:='CLT_'+_Catégorie
                            ELSE
                            _Catégorie:='CLT_0';

                         RecRef.GETTABLE(Customer);
                         TemplateHeader.GET( _Catégorie);
                         TemplateMgt.UpdateRecord(TemplateHeader,RecRef);
                         */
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

    var
        c_bq: Code[20];
        c_guichet: Code[20];
        n_compte_banquaire: Code[20];
        cle_rib: Integer;
        dom1: Text[30];
        TemplateHeader: Record "Config. Template Header";
        RecRef: RecordRef;
        TemplateMgt: Codeunit 8612;
        CustomerBank: Record 287;
        No_: Code[20];

    procedure ConvPays(CodeAvant: Code[3]): Code[10]
    var
        rec_pays: Record "Country/Region";
    begin

        IF rec_pays.GET(CodeAvant) THEN
            EXIT(CodeAvant);

        CASE CodeAvant OF
            '':
                EXIT('FR');
            '5':
                EXIT('FR');
            '13':
                EXIT('CH');
            '1':
                EXIT('BE');
            '8':
                EXIT('IT');
            '23':
                EXIT('FR'); //GUADELOUPE
            '2':
                EXIT('DE');
            '52':
                EXIT('TN');
            '24':
                EXIT('AD');
            '39':
                EXIT('JP');
            '26':
                EXIT('FR');//Martinique
            '9':
                EXIT('LU');
            '10':
                EXIT('NL');
            '37':
                EXIT('CZ');
            '11':
                EXIT('PT');
            '20':
                EXIT('CA');
            '3':
                EXIT('DK');
            '35':
                EXIT('AT');
            '14':
                EXIT('FR');
            '48':
                EXIT('MT');
            '40':
                EXIT('SE');
            '4':
                EXIT('ES');
            '31':
                EXIT('US');
            '53':
                EXIT('RU');
            '22':
                EXIT('FR');//Polynésie française
            '29':
                EXIT('IL');
            '18':
                EXIT('FR');//elle Calédonie
            '54':
                EXIT('HU');
            '15':
                EXIT('FR');//Guyane
            '6':
                EXIT('EL');
            '12':
                EXIT('GB');
            '41':
                EXIT('LB');
            '42':
                EXIT('PH');
            '59':
                EXIT('SI');
            '36':
                EXIT('FRP'); //saint pierre et miclon
            '17':
                EXIT('TG'); //Togo

            'ALG':
                EXIT('DZ'); //     ALGERIE
            'ALL':
                EXIT('DE'); //     ALLEMAGNE
            'AND':
                EXIT('AND'); //     ANDORRE ---
            'BAH':
                EXIT('BAH'); //     BAHREIN ---
            'BEN':
                EXIT('DZ'); //     BENIN    ---
            'BEX':
                EXIT('BE'); //     BENELUX
            'BRE':
                EXIT('BR'); //     BRESIL
            'BUL':
                EXIT('BG'); //     BULGARIE
            'CAM':
                EXIT('CAM'); //     CAMEROUN ---
            'CHY':
                EXIT('CHY'); //     CHYPRE ---
            'DOM':
                EXIT('FR'); //     DOM
            'EAU':
                EXIT('AE'); //     EMIRAT ARABE UNIS
            'ESP':
                EXIT('ES'); //     ESPAGNE
            'EST':
                EXIT('EE'); //     ESTONIE
            'FIN':
                EXIT('FI'); //     FINLANDE
            'FR':
                EXIT('FR'); //      FRANCE
            'GAB':
                EXIT('GA'); //     GABON
            'GRE':
                EXIT('GR'); //     GRECE
            'IND':
                EXIT('IN'); //     INDE
            'IRL':
                EXIT('IE'); //     IRLANDE
            'ISL':
                EXIT('IS'); //     ISLANDE
            'ISR':
                EXIT('ISR'); //     ISRAEL ---
            'ITA':
                EXIT('IT'); //     ITALIE
            'LUC':
                EXIT('LUC'); //     SAINTE LUCIE ---
            'MAD':
                EXIT('MAD'); //     MADAGASCAR ---
            'MAL':
                EXIT('MT'); //     MALTE ---
            'MAR':
                EXIT('MO'); //     MAROC ---
            'MAU':
                EXIT('MAU'); //     ILE MAURICE ---
            'MLI':
                EXIT('ML'); //     MALI ---
            'POR':
                EXIT('PT'); //     Portugal
            'QAT':
                EXIT('QAT'); //     QATAR ---
            'ROU':
                EXIT('RO'); //     ROUMANIE
            'SEN':
                EXIT('SEN'); //    SENEGAL ---
            'TOG':
                EXIT('TOG'); //     TOGO --
            'TOM':
                EXIT('TOM'); //     TOM
            'TUN':
                EXIT('TN'); //     TUNISIE
            'TUR':
                EXIT('TR'); //     TURQUIE
            'UK':
                EXIT('GB'); //      ROYAUME UNI
            'UKR':
                EXIT('UKR'); //     UKRAINE ---
            'URU':
                EXIT('URU'); //     URUGUAY ---
            'VIE':
                EXIT('VIE'); //     VIETNAM ---
            'CZ':
                EXIT('CZ'); // République tchèque
            'EGY':
                EXIT('EG'); // EGYPT
            'NET':
                EXIT('NL'); // PAYS BAS

            ELSE BEGIN
                rec_pays.SETRANGE("Code pays GesCom", CodeAvant);
                IF NOT rec_pays.FINDFIRST() THEN
                    ERROR('Pays %1 non converti', CodeAvant)
                ELSE
                    EXIT(rec_pays.Code)
            END;
        END;
    end;
}

