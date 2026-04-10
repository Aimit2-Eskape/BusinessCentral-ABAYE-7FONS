pageextension 50069 "Payment Slip Subform" extends "Payment Slip Subform" //10869
{
    layout
    {
        addfirst(Control1)
        {
            field("Line No."; Rec."Line No.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Account No.")
        {
            field(Nom; Rec.Description)
            {
                ApplicationArea = All;
            }
        }
        modify("Drawee Reference")
        {
            trigger OnAfterValidate()
            begin
                IF Rec."Line No." <> 0 THEN BEGIN
                    IF Header.GET(Rec."No.") THEN
                        IF NOT
                         (Header."Status No." = 0) AND (Rec."Copied To No." = '') THEN BEGIN
                            _Line.GET(Rec."No.", Rec."Line No.");
                            _Line."Drawee Reference" := Rec."Drawee Reference";
                            _Line.MODIFY();
                            CurrPage.UPDATE(FALSE);
                        END;
                END;

            end;
        }
        modify("Bank Account Code")
        {
            trigger OnAfterValidate()
            begin
                IF Rec."Line No." <> 0 THEN BEGIN
                    IF Header.GET(Rec."No.") THEN
                        IF NOT
                         (Header."Status No." = 0) AND (Rec."Copied To No." = '') THEN BEGIN
                            _Line.GET(Rec."No.", Rec."Line No.");
                            _Line."Bank Account Code" := Rec."Bank Account Code";
                            _Line.MODIFY();
                            CurrPage.UPDATE(FALSE);
                        END;
                END;
            end;
        }
        modify("Acceptation Code")
        {
            trigger OnAfterValidate()
            begin
                IF Rec."Line No." <> 0 THEN BEGIN
                    IF Header.GET(Rec."No.") THEN
                        IF NOT
                         (Header."Status No." = 0) AND (Rec."Copied To No." = '') THEN BEGIN
                            _Line.GET(Rec."No.", Rec."Line No.");
                            _Line."Acceptation Code" := Rec."Acceptation Code";
                            _Line.MODIFY();
                            CurrPage.UPDATE(FALSE);
                        END;
                END;
            end;
        }
    }

    var
        Header: Record "Payment Header";
        _Line: Record "Payment Line";
        NoDocumentModifie: Boolean;
        ChampsAutorise: Boolean;


    trigger OnAfterGetRecord()
    var
    begin
        if Header.Get(Rec."No.") then
            CurrPage.Editable((Header."Status No." = 0) and (Rec."Copied To No." = ''));
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF Header.GET(Rec."No.") THEN
            IF NOT
             (Header."Status No." = 0) AND (Rec."Copied To No." = '') THEN
                ERROR('Insertion interdit');

    end;

    trigger OnModifyRecord(): Boolean
    BEGIN
        IF NoDocumentModifie THEN BEGIN
            NoDocumentModifie := FALSE;
            EXIT;
        END;

        IF NOT ChampsAutorise THEN BEGIN
            IF Header.GET(Rec."No.") THEN
                IF NOT
                 (Header."Status No." = 0) AND (Rec."Copied To No." = '') THEN
                    ERROR('Modification Interdit');
        END;

        ChampsAutorise := FALSE;
    END;

    trigger OnDeleteRecord(): Boolean
    BEGIN
        IF Header.GET(Rec."No.") THEN
            IF NOT
             (Header."Status No." = 0) AND (Rec."Copied To No." = '') THEN
                ERROR('Suppression interdit');
    END;

    procedure GetName(): Text[60]
    var
        _RecVendor: Record Vendor;
        _RecCust: Record Customer;
    begin

        CASE Rec."Account Type" OF
            Rec."Account Type"::Customer:
                BEGIN
                    IF _RecCust.GET(Rec."Account No.") THEN;
                    EXIT(_RecCust.Name);
                END;
            Rec."Account Type"::Vendor:
                BEGIN
                    IF _RecVendor.GET(Rec."Account No.") THEN;
                    EXIT(_RecVendor.Name);
                END;
            ELSE
                EXIT(' ')
        END;
    end;
}

