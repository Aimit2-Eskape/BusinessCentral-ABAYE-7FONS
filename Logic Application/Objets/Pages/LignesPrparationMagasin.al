page 50616 "Lignes Préparation Magasin Esk"
{
    Editable = true;
    PageType = Worksheet;
    SourceTable = "Sales Line";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            field("Date de préparation"; "Date de préparation")
            {
                Caption = 'Date de préparation';
                ColumnSpan = 1;
                ApplicationArea = all;
            }
            field(Magasin; Magasin)
            {
                Caption = 'Magasin';
                ColumnSpan = 1;
                TableRelation = Location.Code;
                ApplicationArea = all;
            }
            field("Code Transporteur"; "Code Transporteur")
            {
                Caption = 'Code Transporteur';
                ColumnSpan = 1;
                TableRelation = "Shipping Agent".Code;
                ApplicationArea = all;
            }
            field("Code Prestation"; "Code Prestation")
            {
                Caption = 'Code Prestation';
                ColumnSpan = 2;
                TableRelation = "Shipping Agent Services".Code;
                ApplicationArea = all;
            }
            field("Code Secteur"; "Code Secteur")
            {
                Caption = 'Code Secteur';
                ColumnSpan = 2;
                TableRelation = "VN Generals Parameters".Code WHERE(Type = CONST('SECT_GEO'));
                ApplicationArea = All;
            }
            field("Seulement les Reliquats"; "Seulement les Reliquats")
            {
                Caption = 'Seulement les commandes en Reliquats';
                ColumnSpan = 2;
                ApplicationArea = all;
            }
            repeater(Group)
            {
                IndentationColumn = NameIndent;
                IndentationControls = "Document No.";
                ShowAsTree = true;
                field("Document No."; Rec."Document No.")
                {
                    StyleExpr = MyStyleVarDOC;
                    ApplicationArea = All;

                }
                field(Select; Rec.Select)
                {
                    Editable = MyEditableVar;
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        Rec.MARK := Rec.Select;
                        EnteteTemp.GET(Rec."Document Type", Rec."Document No.");
                        EnteteTemp.MARK := Rec.Select;
                    end;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field(Nom; GetName())
                {
                    Editable = false;
                    ApplicationArea = all;
                    Caption = 'Nom';
                }
                field(Type; Rec.Type)
                {
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                }
                field("No."; Rec."No.")
                {
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                }
                field("Location Code"; Rec."Location Code")
                {
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                }
                field("Date le livraison demandé"; GetDateDispo())
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    BlankZero = true;
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    StyleExpr = Emphasize;
                    ApplicationArea = all;
                }
                field("Shipping Possibility"; Rec."Shipping Possibility")
                {
                    StyleExpr = MyStyleVar;
                    ApplicationArea = all;
                }
            }
        }
    }


    trigger OnAfterGetRecord()
    begin
        NameIndent := 0;
        IF IsExpanded(Rec) THEN
            ActualExpansionStatus := 1
        ELSE
            IF HasChildren(Rec) THEN
                ActualExpansionStatus := 0
            ELSE
                ActualExpansionStatus := 2;
        //ActualExpansionStatus := 1;
        FormatLine;

        MyEditableVar := (Rec."Line No." = 0);


        CASE Rec."Shipping Possibility" OF
            Rec."Shipping Possibility"::"Livraison impossible":
                MyStyleVar := 'Unfavorable';
            Rec."Shipping Possibility"::"Livraison Partielle":
                MyStyleVar := 'Ambiguous';
            Rec."Shipping Possibility"::"Livraison en totalité":
                MyStyleVar := 'Favorable';
        END;

        IF Rec."Line No." = 0 THEN BEGIN
            CASE Rec."Shipping Possibility" OF
                Rec."Shipping Possibility"::"Livraison impossible":
                    MyStyleVarDOC := 'Unfavorable';
                Rec."Shipping Possibility"::"Livraison Partielle":
                    MyStyleVarDOC := 'Ambiguous';
                Rec."Shipping Possibility"::"Livraison en totalité":
                    MyStyleVarDOC := 'Favorable';
            END;
        END
        ELSE
            MyStyleVarDOC := 'Standard';
    end;

    var
        ActualExpansionStatus: Integer;

        Emphasize: Boolean;

        NameIndent: Integer;
        "Date de préparation": Date;
        Magasin: Code[10];
        "Code Transporteur": Code[10];
        "Code Prestation": Code[10];
        "Code Secteur": Code[10];
        "Seulement les Reliquats": Boolean;
        EnteteTemp: Record "Sales Header" temporary;

        MyStyleVar: Text[20];

        MyStyleVarDOC: Text[20];

        MyEditableVar: Boolean;

    procedure ChargerTable(var SalesLine: Record "Sales Line")
    begin
        IF SalesLine.FINDSET() then
            REPEAT
                Rec := SalesLine;
                Rec.INSERT;
            UNTIL SalesLine.NEXT() = 0;
    end;

    local procedure IsExpanded(ActualLine: Record "Sales Line"): Boolean
    var
        xLine: Record "Sales Line";
        Found: Boolean;
    begin
        xLine := Rec;
        Rec := ActualLine;
        Found := (Rec.NEXT() <> 0);
        IF Found THEN
            Found := (Rec."Line No." > ActualLine."Line No.");
        Rec := xLine;
        EXIT(Found);
    end;

    local procedure FormatLine()
    begin
        IF Rec."Line No." = 0 THEN
            NameIndent := Rec."Line No."
        ELSE
            NameIndent := 1;
        Emphasize := Rec."Line No." <> 0;
    end;

    local procedure HasChildren(ActualLine: Record "Sales Line"): Boolean
    var
        Line2: Record "Sales Line";
    begin
        Line2 := ActualLine;
        IF Line2.NEXT() = 0 THEN
            EXIT(FALSE);

        EXIT(Line2."Line No." > ActualLine."Line No.");
    end;

    procedure GetName(): Text[50]
    var
        _Cust: Record Customer;
    begin
        IF Rec."Line No." <> 0 THEN
            EXIT('');

        IF _Cust.GET(Rec."Sell-to Customer No.") THEN
            EXIT(_Cust.Name)
        ELSE
            EXIT('');
    end;

    procedure GetDateDispo(): Date
    begin
        IF Rec."Line No." = 0 THEN BEGIN
            IF EnteteTemp.GET(Rec."Document Type", Rec."Document No.") THEN
                EXIT(EnteteTemp."Requested Delivery Date");
        END
        ELSE
            EXIT(Rec."Requested Delivery Date");
    end;
}

