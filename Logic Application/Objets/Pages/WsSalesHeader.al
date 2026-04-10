page 50071 WsSalesHeader
{
    PageType = List;
    SourceTable = "Sales Header";
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type_Doc; Rec."Document Type")
                {
                    ApplicationArea = all;
                }
                field(Numero; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field(No_Client; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = all;
                }
                field(No_Contact; Rec."Sell-to Contact No.")
                {
                    ApplicationArea = all;
                }
                field(NomAcheteur; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = all;
                }
                field(ContactAcheteur; Rec."Sell-to Contact")
                {
                    ApplicationArea = all;
                }
                field(NomDestinataire; Rec."Ship-to Name")
                {
                    ApplicationArea = all;
                }
                field(ContactDestinataire; Rec."Ship-to Contact")
                {
                    ApplicationArea = all;
                }
                field(TelDestinataire; Rec."Ship-To Phone No. VN")
                {
                    ApplicationArea = all;
                }
                field(AdresseDestinataire; Rec."Ship-to Address")
                {
                    ApplicationArea = all;
                }
                field(Addresse2Destinataire; Rec."Ship-to Address 2")
                {
                    ApplicationArea = all;
                }
                field(VilleDestinataire; Rec."Ship-to City")
                {
                    ApplicationArea = all;
                }
                field(CodePostalDestinataire; Rec."Ship-to Post Code")
                {
                    ApplicationArea = all;
                }
                field(NomFacturation; Rec."Bill-to Name")
                {
                    ApplicationArea = all;
                }
                field(ContactFacturation; Rec."Bill-to Contact")
                {
                    ApplicationArea = all;
                }
                field(NoDocExterne; Rec."External Document No.")
                {
                    ApplicationArea = all;
                }
                field(CodeTransporteur; Rec."Shipping Agent Code")
                {
                    ApplicationArea = all;
                }
                field(CodePrestation; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = all;
                }
                field(NoCampagne; Rec."Campaign No.")
                {
                    ApplicationArea = all;
                }
                field(OptionExpedition; Rec."Shipping Advice")
                {
                    ApplicationArea = all;
                }
                field(CodeConditionLivraison; Rec."Shipment Method Code")
                {
                    ApplicationArea = all;
                }
                field(ModePaiement; Rec."Payment Method Code")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Test := Rec."Sell-to Customer No.";
    end;

    trigger OnModifyRecord(): Boolean
    begin
        Rec.SetHideValidationDialog(TRUE);
    end;

    var
        Test: Code[20];
}

