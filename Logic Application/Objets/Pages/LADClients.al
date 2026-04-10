page 50050 "LAD Clients"
{
    // // FBO le 07-06-17 => FE20170503 : Concaténer les commentaires

    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Customer;
    SourceTableView = WHERE("A Supprimer" = CONST(False),
                            Blocked = CONST(" "));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field(Particule; Rec.Particule)
                {
                    ApplicationArea = all;
                }
                field(Nom_Personne; Rec."Nom Personne")
                {
                    ApplicationArea = all;
                }
                field(Prenom_Personne; Rec."Prénom Personne")
                {
                    ApplicationArea = all;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
                field("Name 2"; Rec."Name 2")
                {
                    ApplicationArea = all;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = all;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = all;
                }
                field(Address_3; Rec.County)
                {
                    ApplicationArea = all;
                }
                field(PostCode; Rec."Post Code")
                {
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = all;
                }
                field("Phone_No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("GSM No."; Rec."GSM No.")
                {
                    ApplicationArea = all;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = all;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = all;
                }
                field(Cli_Comm; TextComment)
                {
                    Caption = 'Cli_Comm';
                    ApplicationArea = all;
                }
                field("Divers Informix"; Rec."Divers Informix")
                {
                    ApplicationArea = all;
                }
                field(CAAnnuel; CAAnnuel)
                {
                    ApplicationArea = all;
                }
                field("Creation  Date"; Rec."Creation  Date")
                {
                    ApplicationArea = all;
                }
                field(DateDerCde; Rec."Date Dernière Facture")
                {
                    ApplicationArea = all;
                }
                field(test; test)
                {
                    Caption = 'test';
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        LCommentaire: Record "Comment Line";
        LDate: Date;
    begin
        Rec.CALCFIELDS("Balance (LCY)");
        CAAnnuel := Rec.GetSalesLCYAvecDate(CALCDATE('<-1Y>', WORKDATE()), WORKDATE());
        //CAAnnuel := GetSalesLCY();
        //DateDerCde := WORKDATE();
        test := FORMAT(CALCDATE('<-1Y>', WORKDATE())) + '..' + FORMAT(WORKDATE());

        // AD Le 25-11-2016
        // FBO le 07-06-2017  => FE20170503
        CLEAR(TextComment);
        CLEAR(LDate);
        // FIN FBO le 07-06-2017
        CLEAR(Commentaire);
        Commentaire.SETRANGE("Table Name", LCommentaire."Table Name"::Customer);
        Commentaire.SETRANGE("No.", Rec."No.");
        // FBO le 07-06-2017  => FE20170503
        // IF Commentaire.FINDLAST() then;
        Commentaire.SETCURRENTKEY("Table Name", "No.", Date);
        Commentaire.ASCENDING(FALSE);
        IF Commentaire.FINDSET() THEN
            REPEAT
                IF Commentaire.Date <> LDate THEN BEGIN
                    LDate := Commentaire.Date;
                    CLEAR(LCommentaire);
                    LCommentaire.SETRANGE("Table Name", Commentaire."Table Name");
                    LCommentaire.SETRANGE("No.", Commentaire."No.");
                    LCommentaire.SETRANGE(Date, Commentaire.Date);
                    IF LCommentaire.FINDSET() THEN
                        REPEAT
                            IF STRLEN(TextComment) + STRLEN(LCommentaire.Comment) + 1 <= 1024 THEN
                                TextComment += LCommentaire.Comment + ';';
                        UNTIL LCommentaire.NEXT() = 0;
                END;
            UNTIL Commentaire.NEXT() = 0;
        // FIN FBO le 07-06-2017
    end;

    var
        CAAnnuel: Decimal;
        DateDerCde: Date;
        test: Text;
        Commentaire: Record "Comment Line";
        TextComment: Text[1024];
}

