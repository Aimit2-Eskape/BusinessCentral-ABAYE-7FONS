pageextension 50006 "Payment Slip" extends "Payment Slip" //10868
{
    actions
    {
        addafter(SuggestCustomerPayments)
        {
            action("Proposer Solde client débiteur")
            {
                Caption = 'Suggest &Customer Payments';
                Image = SuggestCustomerPayments;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                var
                    Customer: Record Customer;
                    PaymentClass: Record "Payment Class";
                    CreateCustomerPmtSuggestion: Report "Suggest Customer Solde debiteu";
                BEGIN
                    IF Rec."Status No." <> 0 THEN
                        MESSAGE(Text003)
                    ELSE
                        IF PaymentClass.GET(Rec."Payment Class") THEN
                            IF PaymentClass.Suggestions = PaymentClass.Suggestions::Customer THEN BEGIN
                                CreateCustomerPmtSuggestion.SetGenPayLine(Rec);
                                Customer.SETRANGE("Partner Type", Rec."Partner Type");
                                CreateCustomerPmtSuggestion.SETTABLEVIEW(Customer);
                                CreateCustomerPmtSuggestion.RUNMODAL();
                                CLEAR(CreateCustomerPmtSuggestion);
                            END ELSE
                                MESSAGE(Text002);
                end;
            }
            action("Proposer Solde client crediteur")
            {
                Caption = 'Suggest &Customer Payments';
                Image = SuggestCustomerPayments;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                trigger OnAction()
                VAR
                    Customer: Record Customer;
                    PaymentClass: Record "Payment Class";
                    CreateCustomerPmtSuggestion: Report "Suggest Customer Solde credit";
                BEGIN
                    IF Rec."Status No." <> 0 THEN
                        MESSAGE(Text003)
                    ELSE
                        IF PaymentClass.GET(Rec."Payment Class") THEN
                            IF PaymentClass.Suggestions = PaymentClass.Suggestions::Customer THEN BEGIN
                                CreateCustomerPmtSuggestion.SetGenPayLine(Rec);
                                Customer.SETRANGE("Partner Type", Rec."Partner Type");
                                CreateCustomerPmtSuggestion.SETTABLEVIEW(Customer);
                                CreateCustomerPmtSuggestion.RUNMODAL();
                                CLEAR(CreateCustomerPmtSuggestion);
                            END ELSE
                                MESSAGE(Text002);
                end;
            }
        }
    }
    var
        Text002: Label 'This payment class does not authorize customer suggestions.';
        Text003: Label 'You cannot suggest payments on a posted header.';

}

