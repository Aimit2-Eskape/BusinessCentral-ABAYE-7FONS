tableextension 50536 "Customer Logic" extends Customer //18
{
    fields
    {
        modify(Name)
        {
            Caption = 'Name';
            trigger OnBeforeValidate()
            begin
                Rec.GestionSearchName();
            end;
        }
        modify(Address)
        {
            Description = 'AD Le 05-01-2016 => De 50 à 35';
            trigger OnAfterValidate()
            begin
                Address := UPPERCASE(Address); // AD Le 15-09-2015 => 7FONS
            end;
        }
        modify("Address 2")
        {
            Description = 'AD Le 05-01-2016 => De 50 à 35';
            trigger OnAfterValidate()
            begin
                "Address 2" := UPPERCASE("Address 2"); // AD Le 15-09-2015 => 7FONS
            end;
        }
        modify("Bill-to Customer No.")
        {
            Caption = 'Bill-to Customer No.';
            Description = 'N° client facturer en standard';
            trigger OnAfterValidate()
            begin
                IF "Invoice Customer No." = '' THEN
                    VALIDATE("Invoice Customer No.", "Bill-to Customer No.");// AD Le 21-12-2015
            end;
        }
        modify(County)
        {
            Caption = 'County';
            Description = 'AD Le 06-07-2015 => 7Fon -> Renommé et Passé à 35 Pour l''utiliser en adresse 3';
            trigger OnAfterValidate()
            begin
                County := UPPERCASE(County); // AD Le 15-09-2015 => 7FONS
            end;
        }
        modify("E-Mail")
        {
            trigger OnAfterValidate()
            begin
                // GR le 08-08-2017
                IF ("Email Facturation" = '') OR ("Email Facturation" = xRec."E-Mail") THEN
                    "Email Facturation" := "E-Mail";
            end;
        }
        modify(Particule)
        {
            trigger OnAfterValidate()
            begin
                GestionNomComplet(); // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON
            end;
        }
        modify("Nom Personne")
        {
            trigger OnAfterValidate()
            begin
                "Nom Personne" := UPPERCASE("Nom Personne"); // AD Le 15-09-2015 => 7FONS
                GestionNomComplet(); // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON
            end;
        }
        modify("Prénom Personne")
        {
            trigger OnAfterValidate()
            begin
                "Prénom Personne" := UPPERCASE("Prénom Personne"); // AD Le 15-09-2015 => 7FONS
                GestionNomComplet(); // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON
            end;
        }

    }


    procedure GestionNomComplet()
    var
        LNom: Text[100];
    begin
        IF Particule <> '' THEN
            LNom := Particule + ' ';

        IF "Prénom Personne" <> '' THEN
            LNom += "Prénom Personne" + ' ';

        IF "Nom Personne" <> '' THEN
            LNom += "Nom Personne" + ' ';

        // MCO Le 10-10-2016 => Ticket 15876
        //VALIDATE(Name, DELCHR(LNom, '>', ' '));
        VALIDATE(Name, COPYSTR(DELCHR(LNom, '>', ' '), 1, MAXSTRLEN(Name)));
        // MCO Le 10-10-2016 => Ticket 15876
    end;

    procedure GestionSearchName()
    var
        LOldSearchName: Text[50];
        LnvSearchName: Text[50];
    begin
        IF ("Nom Personne" <> '') AND ("Nature Commande" = "Nature Commande"::"V.P.C.") THEN BEGIN
            LOldSearchName := COPYSTR(xRec."Post Code", 1, 2) + UPPERCASE(xRec."Nom Personne");
            LnvSearchName := COPYSTR(Rec."Post Code", 1, 2) + DELCHR(UPPERCASE(Rec."Nom Personne"), '=', ' ');
            "Search Name" := LnvSearchName;
        END ELSE
            IF ("Search Name" = UPPERCASE(xRec.Name)) OR ("Search Name" = '') THEN
                "Search Name" := Name;
    end;

    procedure GetSalesLCYAvecDate(_pStartDate: Date; _pEndDate: Date): Decimal
    var
        // CustomerSalesYTD: Record Customer;
        // AccountingPeriod: Record "Accounting Period";
        // StartDate: Date;
        // EndDate: Date;
        LCustEcr: Record "Cust. Ledger Entry";
        Lca: Decimal;
    begin
        /*
        CustomerSalesYTD := Rec;
        CustomerSalesYTD."SECURITYFILTERING"("SECURITYFILTERING");
        CustomerSalesYTD.SETRANGE("Date Filter",_pStartDate,_pEndDate);
        CustomerSalesYTD.CALCFIELDS("Sales (LCY)");
        EXIT(CustomerSalesYTD."Sales (LCY)");
        */
        // Recoder a cause des historiques qui ne sont pas intégrés correctement grrr
        CLEAR(LCustEcr);
        LCustEcr.SETRANGE("Customer No.", "No.");
        LCustEcr.SETRANGE("Posting Date", _pStartDate, _pEndDate);
        LCustEcr.SETFILTER("Document Type", '%1|%2', LCustEcr."Document Type"::Invoice, LCustEcr."Document Type"::"Credit Memo");
        IF LCustEcr.FINDFIRST() THEN
            REPEAT
                LCustEcr.CALCFIELDS("Original Amt. (LCY)");
                Lca += LCustEcr."Original Amt. (LCY)";
            UNTIL LCustEcr.NEXT() = 0;
        EXIT(Lca);

    end;

    procedure PremiereCommande(): Boolean
    var
        LCustEcr: Record "Cust. Ledger Entry";
    begin
        CLEAR(LCustEcr);
        LCustEcr.SETCURRENTKEY("Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code");
        LCustEcr.SETRANGE("Document Type", LCustEcr."Document Type"::Invoice);
        LCustEcr.SETRANGE("Customer No.", "No.");
        EXIT(LCustEcr.ISEMPTY);
    end;

    procedure PremierCommentaire(var pFirstComment: Text)
    var
        lCommentLine: Record "Comment Line";
    begin
        CALCFIELDS("Date commentaire");
        CLEAR(lCommentLine);
        lCommentLine.SETRANGE("Table Name", lCommentLine."Table Name"::Customer);
        lCommentLine.SETRANGE("No.", "No.");
        lCommentLine.SETRANGE(Date, "Date commentaire");
        IF lCommentLine.FINDSET() THEN
            pFirstComment := lCommentLine.Comment;
    end;
}