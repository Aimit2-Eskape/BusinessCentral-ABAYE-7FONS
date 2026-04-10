tableextension 50502 "Web Import Données" extends "Web Import Données" //50046
{

    fields
    {
        modify("Nom Personne")
        {
            trigger OnAfterValidate()
            begin
                "Nom Personne" := FctEDI.PurgeAddresse("Nom Personne");
            end;
        }
        modify("Prénom Personne")
        {
            trigger OnAfterValidate()
            begin
                "Prénom Personne" := FctEDI.PurgeAddresse("Prénom Personne");
            end;
        }
        modify(Address)
        {
            Caption = 'Address';
            trigger OnAfterValidate()
            begin
                Address := FctEDI.PurgeAddresse(Address);

                // AD Le 04-05-2016
                IF xRec.Address = "Adresse Livraison Web" THEN
                    "Adresse Livraison Web" := Address;
            end;
        }
        modify("Address 2")
        {
            trigger OnAfterValidate()
            begin
                "Address 2" := FctEDI.PurgeAddresse("Address 2");

                // AD Le 04-05-2016
                IF xRec."Address 2" = "Adresse 2 Livraison Web" THEN
                    "Adresse 2 Livraison Web" := "Address 2";
            end;
        }
        modify(County)
        {
            trigger OnAfterValidate()
            begin
                County := FctEDI.PurgeAddresse(County);
            end;
        }

        modify(City)
        {
            trigger OnAfterValidate()
            begin
                City := FctEDI.PurgeAddresse(City);
            end;
        }
        modify("Nom Livraison Web")
        {
            trigger OnAfterValidate()
            begin
                "Nom Livraison Web" := UPPERCASE(FctEDI.PurgeAddresse("Nom Livraison Web"));
            end;
        }
        modify("Adresse Livraison Web")
        {
            trigger OnAfterValidate()
            begin
                "Adresse Livraison Web" := UPPERCASE(FctEDI.PurgeAddresse("Adresse Livraison Web"));
            end;
        }
        modify("Adresse 2 Livraison Web")
        {
            trigger OnAfterValidate()
            begin
                "Adresse 2 Livraison Web" := UPPERCASE(FctEDI.PurgeAddresse("Adresse 2 Livraison Web"));
            end;
        }

        modify("Ville Livraison Web")
        {
            trigger OnAfterValidate()
            begin
                "Ville Livraison Web" := UPPERCASE(FctEDI.PurgeAddresse("Ville Livraison Web"));
            end;
        }
        modify("Nom Personne Livraison Web")
        {
            trigger OnAfterValidate()
            begin
                "Nom Personne" := FctEDI.PurgeAddresse("Nom Personne");
            end;
        }
        modify("Prénom Personne Livraison Web")
        {
            trigger OnAfterValidate()
            begin
                "Prénom Personne" := FctEDI.PurgeAddresse("Prénom Personne");
            end;
        }
    }
    var
        FctEDI: Codeunit "Fonction EDI";

    procedure CreerClient(): Code[10]
    var
        LCust: Record Customer;
        LRecRef: RecordRef;
        LTemplateHeader: Record "Config. Template Header";
        LTemplateMgt: Codeunit 8612;
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        CLEAR(LCust);
        SalesSetup.GET();
        SalesSetup.TESTFIELD("Default Cust Web Campaign No.");

        // Création du client
        LCust."No." := '';
        LCust.INSERT(TRUE);
        LCust.VALIDATE(Particule, RécupérerGenre(Particule));
        LCust.VALIDATE("Nom Personne", "Nom Personne");
        LCust.VALIDATE("Prénom Personne", "Prénom Personne");
        LCust.VALIDATE("E-Mail", "E-Mail");
        //LCust.VALIDATE("Lot Intégration LAD" , NoLotPRESTASHOP);
        LCust.VALIDATE("Identifiant PrestaShop", "Id Client");

        LCust.VALIDATE(Address, FctEDI.PurgeAddresse(Address));
        LCust.VALIDATE("Address 2", FctEDI.PurgeAddresse("Address 2"));
        LCust.VALIDATE(County, County);
        LCust."Post Code" := "Post Code";
        LCust.City := City;
        LCust.VALIDATE("Phone No.", "Phone No.");
        LCust.VALIDATE("GSM No.", "GSM No.");
        LCust.GestionNomComplet;
        LCust.GestionSearchName;
        LCust.VALIDATE("Canal Création", LCust."Canal Création"::Web);
        IF "Campaign No." <> '' THEN
            LCust.VALIDATE("Source Campaign No.", "Campaign No.")
        ELSE
            LCust.VALIDATE("Source Campaign No.", SalesSetup."Default Cust Web Campaign No."); // AD Le 08-03-2016 =>
        LCust.MODIFY(TRUE);


        // On applique le modèle concerné par la LAD
        IF ("Country/Region Code" = '') OR ("Country/Region Code" = 'FR') THEN BEGIN
            SalesSetup.TESTFIELD("Modèle Client Création LAD");
            LRecRef.GETTABLE(LCust);
            LTemplateHeader.GET(SalesSetup."Modèle Client Création LAD");
            LTemplateMgt.UpdateRecord(LTemplateHeader, LRecRef);
        END ELSE BEGIN
            COMMIT(); // Car runmodal dans la suite
            LRecRef.GETTABLE(LCust);
            LTemplateMgt.UpdateFromTemplateSelection(LRecRef);
        END;

        EXIT(LCust."No.");
    end;

    procedure "RécupérerGenre"(_pGenre: Code[10]): Code[10]
    var
    // LXmlOutGenre: Automation;
    //LXMLNodeList: Automation;
    // LXMLNode: Automation; 
    begin
        CASE _pGenre OF
            '1':
                EXIT('M');
            '2':
                EXIT('MME');
            '3':
                EXIT('MLLE');
        END;
    end;
}

