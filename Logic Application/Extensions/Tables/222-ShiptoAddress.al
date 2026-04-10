tableextension 50541 "Ship-to Address Logic" extends "Ship-to Address" //222
{
    fields
    {
        modify(Code)
        {
            trigger OnBeforeValidate()
            begin
                if Format(Code).Trim() = '' then
                    Error('Le Code de l''adresse de livraison ne peut pas être vide.');
            end;
        }
        modify(Name)
        {
            trigger OnBeforeValidate()
            begin
                Name := UpperCase(Name); // AD Le 16-09-2015 -> 7FONS
                GestionSearchName(); // AD Le 15-07-2015
            end;
        }
        modify("Name 2")
        {
            trigger OnBeforeValidate()
            begin
                "Name 2" := UpperCase("Name 2"); // AD Le 16-09-2015 -> 7FONS
            end;
        }
        modify(Address)
        {
            trigger OnBeforeValidate()
            begin
                Address := UpperCase(Address); // AD Le 16-09-2015 -> 7FONS
            end;
        }
        modify("Address 2")
        {
            trigger OnBeforeValidate()
            begin
                "Address 2" := UpperCase("Address 2"); // AD Le 16-09-2015 -> 7FONS
            end;
        }
        modify("Post Code")
        {
            trigger OnBeforeValidate()
            begin
                GestionSearchName(); // AD Le 15-07-2015
            end;
        }
        modify(County)
        {
            Caption = 'County';
            Description = 'AD Le 06-07-2015 => 7Fon -> Renommé et Passé à 50 Pour l''utiliser en adresse 3';
            trigger OnBeforeValidate()
            begin
                County := UpperCase(County); // AD Le 16-09-2015 -> 7FONS
            end;
        }

        modify(Particule)
        {
            trigger OnAfterValidate()
            begin
                GestionNomComplet() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON
            end;
        }
        modify("Nom Personne")
        {
            trigger OnAfterValidate()
            begin
                "Nom Personne" := UpperCase("Nom Personne"); // AD Le 16-09-2015 -> 7FONS
                GestionNomComplet() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON
            end;
        }
        modify("Prénom Personne")
        {
            trigger OnAfterValidate()
            begin
                "Prénom Personne" := UpperCase("Prénom Personne"); // AD Le 16-09-2015 -> 7FONS
                GestionNomComplet() // AD Le 06-07-0215 => 7FON() // AD Le 06-07-0215 => 7FON
            end;
        }

    }
    procedure GestionNomComplet()
    var
        LNom: Text[100];
    begin
        if Particule <> '' then
            LNom := Particule + ' ';

        if "Prénom Personne" <> '' then
            LNom += "Prénom Personne" + ' ';


        if "Nom Personne" <> '' then
            LNom += "Nom Personne" + ' ';

        LNom := DelChr(LNom, '>', ' ');
        if LNom <> '' then Validate(Name, DelChr(LNom, '>', ' ')); // AD Le 04-11-2016 => Ajout du if
    end;

    procedure GestionSearchName()
    var
        LOldSearchName: Text[50];
        LnvSearchName: Text[50];
    begin
        if "Nom Personne" <> '' then begin
            LOldSearchName := CopyStr(xRec."Post Code", 1, 2) + UpperCase(xRec."Nom Personne");
            LnvSearchName := CopyStr(Rec."Post Code", 1, 2) + UpperCase(Rec."Nom Personne");
        end else begin
            LOldSearchName := UpperCase(xRec.Name);
            LnvSearchName := UpperCase(Rec.Name);

        end;

        //IF ("Search Name" = LOldSearchName) OR ("Search Name" = '') then
        "Search Name" := LnvSearchName;
    end;
}

