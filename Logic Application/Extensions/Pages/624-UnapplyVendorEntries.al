pageextension 50125 "Unapply Vendor Entries" extends "Unapply Vendor Entries"//624 
{
    actions
    {
        modify("Unapply")
        {
            Visible = false;
        }
        addfirst(processing)
        {
            action(UnapplyAbbaye)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Unapply';
                Image = UnApply;
                ToolTip = 'Unselect one or more ledger entries that you want to unapply this record.';

                trigger OnAction()
                var
                    VendEntryApplyPostedEntries: Codeunit "VendEntry-Apply Posted Entries";
                    ConfirmManagement: Codeunit "Confirm Management";
                    // gestionssoc: Codeunit ManagementCompany;
                begin
                    if Rec.IsEmpty() then
                        Error(Text010);
                    if not ConfirmManagement.GetResponseOrDefault(Text011, true) then
                        exit;
                    // gestionssoc.LibérerFiltre;
                    ApplyUnapplyParameters."Document No." := DocNo;
                    ApplyUnapplyParameters."Posting Date" := PostingDate;
                    VendEntryApplyPostedEntries.PostUnApplyVendor(DtldVendLedgEntry2, ApplyUnapplyParameters);
                    // gestionssoc.RemetreFiltreLibérer;
                    PostingDate := 0D;
                    DocNo := '';
                    Rec.DeleteAll();
                    Message(Text009);

                    CurrPage.Close();
                end;
            }
        }
    }

    var
        Text010: Label 'There is nothing to unapply.';
        Text009: Label 'The entries were successfully unapplied.';

        Text011: Label 'To unapply these entries, correcting entries will be posted.\Do you want to unapply the entries?';

}

