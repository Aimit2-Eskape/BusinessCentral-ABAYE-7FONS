pageextension 50092 "Purchase Credit Memo" extends "Purchase Credit Memo" //52
{
    layout
    {
        moveafter("Document Date"; "Posting Description")
    }
    actions
    {
        modify(PurchaseStatistics)
        {
            PromotedIsBig = true;
            Promoted = true;
        }
    }
}

