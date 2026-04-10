page 50072 WsCustomer
{
    PageType = List;
    SourceTable = Customer;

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
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("GSM No."; Rec."GSM No.")
                {
                    ApplicationArea = all;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = all;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = all;
                }
                field("Primary Contact No."; Rec."Primary Contact No.")
                {
                    ApplicationArea = all;
                }
                field(MontantFranco; MontantFranco)
                {
                    ApplicationArea = all;
                }
                field("Tolerance Echeance Web"; Rec."Tolerance Echeance Web")
                {
                    ApplicationArea = all;
                }
                field("Email Facturation"; Rec."Email Facturation")
                {
                    ApplicationArea = all;
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = all;
                }
                field("Default Ship-to Code"; Rec."Default Ship-to Code")
                {
                    ApplicationArea = all;
                }
                field("Shipping Instructions"; Rec."Shipping Instructions")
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
                field(CodePays; Rec."Country/Region Code")
                {
                    Caption = 'CodePays';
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
        ShipmentMethod: Record "Shipment Method";
    begin
        IF ShipmentMethod.GET(Rec."Shipment Method Code") THEN
            MontantFranco := ShipmentMethod."Transport Free"
        ELSE
            MontantFranco := 0;
    end;

    var
        MontantFranco: Decimal;
}

