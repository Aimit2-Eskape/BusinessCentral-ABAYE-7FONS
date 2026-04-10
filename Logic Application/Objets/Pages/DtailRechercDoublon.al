page 50011 "Détail Recherc Doublon"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = Customer;
    SourceTableTemporary = true;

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
                field("Nom Personne"; Rec."Nom Personne")
                {
                    ApplicationArea = all;
                }
                field("Prénom Personne"; Rec."Prénom Personne")
                {
                    ApplicationArea = all;
                }
                field(Name; Rec.Name)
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
                field(County; Rec.County)
                {
                    ApplicationArea = all;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = all;
                }
                field("Identifiant PrestaShop"; Rec."Identifiant PrestaShop")
                {
                    ApplicationArea = all;
                }
                field("GSM No."; Rec."GSM No.")
                {
                    ApplicationArea = all;
                }
            }
        }
        // area(factboxes)
        // {
        //     part("Sales Hist. Sell-to FactBox"; "Sales Hist. Sell-to FactBox")
        //     {
        //         SubPageLink = "No." = FIELD("No.");
        //         Visible = false;
        //         ApplicationArea = all;
        //     }
        // }
    }

    actions
    {
        area(processing)
        {
            action(Client)
            {
                // The Property 'Promoted' can only be used if the property 'PageType' is set with any of the values of: 'Card,Document,List,ListPlus,Worksheet' This warning will become an error in a future release.
                // Promoted = true;
                RunObject = Page "Customer Card";
                RunPageLink = "No." = FIELD("No.");
                RunPageOnRec = true;
                RunPageView = SORTING("No.")
                              ORDER(Ascending);
                ApplicationArea = All;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // AD Le 05-08-2015 => ne surtout pas enlever ce commentaire sinon la sous forme ne fonctionne plus
    end;

    procedure InitCust(_pCust: Record Customer): Code[10]
    var
        LCust2: Record Customer;
    begin
        Rec.DELETEALL();


        IF _pCust."E-Mail" <> '' THEN BEGIN // AD Le 06-06-2017 => Ticket 16376 -> ne faire que si l'email est vide.
            CLEAR(LCust2);
            LCust2.SETRANGE("Nature Commande", LCust2."Nature Commande"::"V.P.C.");
            LCust2.SETRANGE("E-Mail", _pCust."E-Mail");
            IF LCust2.FINDFIRST() THEN
                REPEAT
                    Rec := LCust2;
                    IF NOT Rec.INSERT THEN;
                UNTIL LCust2.NEXT() = 0;
        END;


        CLEAR(LCust2);
        LCust2.SETRANGE("Nature Commande", LCust2."Nature Commande"::"V.P.C.");
        // AD Le 05-02-2016
        //LCust2.SETRANGE("Search Name", _pCust."Search Name");
        LCust2.SETFILTER("Search Name", '%1', COPYSTR(_pCust."Search Name", 1, 14) + '*');
        // FIN AD Le 05-02-2016
        LCust2.SETRANGE("Post Code", _pCust."Post Code");
        IF LCust2.FINDFIRST() THEN
            REPEAT
                Rec := LCust2;
                IF NOT Rec.INSERT THEN;
            UNTIL LCust2.NEXT() = 0;

        CurrPage.UPDATE(FALSE);


        IF Rec.COUNT = 1 THEN EXIT(Rec."No.");
    end;

    procedure RecupCust(): Code[10]
    var
        LCust: Record Customer;
    begin
        CurrPage.SETSELECTIONFILTER(LCust);
        IF LCust.COUNT <> 1 THEN
            ERROR('Récupération impossible !');

        LCust.FINDFIRST();
        EXIT(LCust."No.");
    end;

    procedure NbCust(): Integer
    begin
        EXIT(Rec.COUNT);
    end;
}

