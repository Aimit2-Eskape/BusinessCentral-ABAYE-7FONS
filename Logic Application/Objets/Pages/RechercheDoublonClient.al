page 50066 "Recherche Doublon Client"
{
    // CounterTotal := COUNT;
    // Window.OPEN(Text001);
    // Counter := Counter + 1;
    // Window.UPDATE(1,"No.");
    // Window.UPDATE(2,ROUND(Counter / CounterTotal * 10000,1));

    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Customer Duplicate";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = all;
                }
                field("Customer.Search Name"; Customer."Search Name")
                {
                    Caption = 'Clé';
                    ApplicationArea = all;
                }
                field("Customer.Address"; Customer.Address)
                {
                    Caption = 'Adresse';
                    ApplicationArea = all;
                }
                field("Customer.Address 2"; Customer."Address 2")
                {
                    Caption = 'Adresse 2';
                    ApplicationArea = all;
                }
                field("Customer.City"; Customer.City)
                {
                    Caption = 'Ville';
                    ApplicationArea = all;
                }
                field("Customer.Post Code"; Customer."Post Code")
                {
                    Caption = 'Code Postal';
                    ApplicationArea = all;
                }
                field("Duplicate Customer No."; Rec."Duplicate Customer No.")
                {
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
                field("Duplicate Customer Name"; Rec."Duplicate Customer Name")
                {
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
                field("CustomerDupl.Search Name"; CustomerDupl."Search Name")
                {
                    Caption = 'Clé Doublon';
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
                field("CustomerDupl.Address"; CustomerDupl.Address)
                {
                    Caption = 'Adresse Doublon';
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
                field("CustomerDupl.Address 2"; CustomerDupl."Address 2")
                {
                    Caption = 'Adresse2  Doublon';
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
                field("CustomerDupl.City"; CustomerDupl.City)
                {
                    Caption = 'Ville Doublon';
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
                field("CustomerDupl.Post Code"; CustomerDupl."Post Code")
                {
                    Caption = 'Code Postal Doublon';
                    Style = Attention;
                    StyleExpr = TRUE;
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Client)
            {
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    OuvrirClient(Rec."Customer No.");
                end;
            }
            action(Doublon)
            {
                Image = ChangeCustomer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    OuvrirClient(Rec."Duplicate Customer No.");
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Customer.GET(Rec."Customer No.");
        CustomerDupl.GET(Rec."Duplicate Customer No.");
    end;

    trigger OnOpenPage()
    begin
        //MESSAGE('Nb : %1', COUNT);
        IF CONFIRM('Rechercher les doublons ?') THEN
            RechercheDoublon;
    end;

    var
        NoClientRechercher: Code[10];
        CounterTotal: Integer;
        Counter: Integer;
        Window: Dialog;
        Text001: Label 'Progression  #1########## @2@@@@@@@@@@@@@';
        Customer: Record Customer;
        CustomerDupl: Record Customer;

    procedure RechercheDoublon()
    var
        LCustomer: Record Customer;
        LCustomer2: Record Customer;
    begin
        Rec.DELETEALL();

        CLEAR(LCustomer);
        IF NoClientRechercher <> '' THEN
            LCustomer.SETRANGE("No.", NoClientRechercher);

        LCustomer.SETFILTER("Search Name", '<>%1', '');
        LCustomer.SETRANGE("Doublon Vérifié", FALSE);
        LCustomer.FINDFIRST();
        CounterTotal := LCustomer.COUNT;
        Window.OPEN(Text001);
        REPEAT
            Counter := Counter + 1;
            Window.UPDATE(1, LCustomer."No.");
            Window.UPDATE(2, ROUND(Counter / CounterTotal * 10000, 1));

            CLEAR(LCustomer2);
            LCustomer2.SETFILTER("No.", '<>%1', LCustomer."No.");
            LCustomer2.SETRANGE("Search Name", LCustomer."Search Name");
            LCustomer2.SETRANGE("Post Code", LCustomer."Post Code");
            LCustomer2.SETRANGE(City, LCustomer.City); // AD Le 15-03-2016
            IF LCustomer2.FINDFIRST() THEN
                REPEAT
                    Rec.SETRANGE("Duplicate Customer No.", LCustomer."No.");
                    IF NOT Rec.FINDFIRST() THEN BEGIN
                        Rec.VALIDATE("Customer No.", LCustomer."No.");
                        Rec.VALIDATE("Duplicate Customer No.", LCustomer2."No.");
                        Rec.INSERT;
                    END;
                UNTIL LCustomer2.NEXT() = 0;
        UNTIL LCustomer.NEXT() = 0;
        Rec.RESET();
        MESSAGE('Nb : %1', Rec.COUNT);
        Window.CLOSE;
    end;

    procedure OuvrirClient(_pClient: Code[10])
    var
        LCust: Record Customer;
        LPage: Page "Customer Card";
    begin
        LCust.GET(_pClient);
        LCust.SETRECFILTER;
        LPage.SETRECORD(LCust);
        LPage.SETTABLEVIEW(LCust);
        LPage.RUNMODAL;
        LCust.GET(_pClient);
        IF LCust."Doublon Vérifié" THEN BEGIN
            Rec.DELETE;
        END;
    end;
}

