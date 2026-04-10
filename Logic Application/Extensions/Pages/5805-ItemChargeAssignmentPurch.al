pageextension 50118 "Item Charge Assignment (Purch)" extends "Item Charge Assignment (Purch)"//5805 
{
    actions
    {
        modify(GetReceiptLines)
        {
          visible = false;
        }
        modify(SuggestItemChargeAssignment)
        {
            ShortCutKey = 'F7';
        }
        addfirst("F&unctions")
        {
             action(GetReceiptLinesESK)
                {
                    AccessByPermission = TableData "Purch. Rcpt. Header" = R;
                    ApplicationArea = ItemCharges;
                      ShortCutKey = 'F9';
                    Caption = 'Get &Receipt Lines';
                    Image = Receipt;
                    ToolTip = 'Select a posted purchase receipt for the item that you want to assign the item charge to, for example, if you received an invoice for the item charge after you posted the original purchase receipt.';

                    trigger OnAction()
                    var
                        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
                        PurchReceiptLines: Page "Purch. Receipt Lines";
                    begin
                        PurchLine2.TestField("Qty. to Invoice");

                        ItemChargeAssgntPurch.SetRange("Document Type", Rec."Document Type");
                        ItemChargeAssgntPurch.SetRange("Document No.", Rec."Document No.");
                        ItemChargeAssgntPurch.SetRange("Document Line No.", Rec."Document Line No.");                     
                        // MCO Le 10-12-2014 => ne pas prendre en compte les lignes cl“tur‚es
                                 PurchRcptLine.FILTERGROUP(2);
                                 PurchRcptLine.SETRANGE(Closed, FALSE);
                                 PurchRcptLine.FILTERGROUP(0);
                                 PurchReceiptLines.SetFilterOnTransitaire(TRUE);
                                 // FIN MCO Le 10-12-2014
                        OpenPurchaseReceiptLines(ItemChargeAssgntPurch, PurchReceiptLines);
                    end;
                }
        }      
    }
      local procedure OpenPurchaseReceiptLines(var ItemChargeAssignmentPurch: Record "Item Charge Assignment (Purch)";var PurchReceiptLines: Page "Purch. Receipt Lines")
    var     
        IsHandled: Boolean;
    begin
        IsHandled := false;     
        if IsHandled then
            exit;

        PurchReceiptLines.SetTableView(PurchRcptLine);
        if ItemChargeAssignmentPurch.FindLast() then
            PurchReceiptLines.Initialize(ItemChargeAssignmentPurch, PurchLine2."Unit Cost")
        else
            PurchReceiptLines.Initialize(Rec, PurchLine2."Unit Cost");
        PurchReceiptLines.LookupMode(true);
        PurchReceiptLines.RunModal();
    end;
}

