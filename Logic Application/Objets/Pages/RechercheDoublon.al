page 50010 "Recherche Doublon"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'Actions';
    SourceTable = Integer;
    SourceTableView = SORTING(Number)
                      ORDER(Ascending)
                      WHERE(Number = CONST(1));

    layout
    {
        area(content)
        {
            field(Nom; Cust."Nom Personne")
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("Prénom"; Cust."Prénom Personne")
            {
                Editable = false;
                ApplicationArea = all;
            }
            field(Adresse; Cust.Address)
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("Adresse 2"; Cust."Address 2")
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("Adresse 3"; Cust.County)
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("Code Postal"; Cust."Post Code")
            {
                Editable = false;
                ApplicationArea = all;
            }
            field(Ville; Cust.City)
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("E-Mail"; Cust."E-Mail")
            {
                Editable = false;
                ApplicationArea = all;
            }
            field("Cust Search Name"; Cust."Search Name")
            {
                ApplicationArea = all;
            }
            part(DetailRchDoublon; "Détail Recherc Doublon")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Nouveau Client")
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    CodeClient := '-XX-';
                    CurrPage.CLOSE;
                end;
            }
            action("Sélectionner Client")
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                var
                    LCust: Record Customer;
                begin
                    CurrPage.DetailRchDoublon.PAGE.GETRECORD(LCust);
                    CodeClient := LCust."No.";
                    CurrPage.CLOSE;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        LCust: Record Customer;
    begin

        LCust.VALIDATE("Nom Personne", 'LETELLIER');
        LCust.VALIDATE("Prénom Personne", 'Anthony');
        LCust."E-Mail" := 'adagois@eskape.fr';
        LCust."Post Code" := '85100';
        LCust.GestionSearchName;
        InitCust(LCust);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF CodeClient = '' THEN ERROR('Sélectionner une action !');
    end;

    var
        Cust: Record Customer;
        CodeClient: Code[20];

    procedure InitCust(LCust: Record Customer): Code[10]
    var
        CodeClient: Code[10];
    begin
        Cust := LCust;

        CodeClient := CurrPage.DetailRchDoublon.PAGE.InitCust(LCust);
        EXIT(CodeClient);
    end;

    procedure RecupValeur(): Code[20]
    begin
        EXIT(CodeClient);
    end;
}

