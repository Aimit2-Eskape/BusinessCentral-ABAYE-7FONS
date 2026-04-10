pageextension 50015 "Sales Order" extends "Sales Order"//42
{
    layout
    {
        addafter("No.")
        {
            field("Nature Commande"; Rec."Nature Commande")
            {
                ApplicationArea = All;
            }
        }
        addafter("Due Date")
        {
            field("Invoice Disc. Code"; Rec."Invoice Disc. Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("VAT Bus. Posting Group")
        {
            field("Customer Price Group"; Rec."Customer Price Group")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shipping Advice")
        {
            field("Instruction de livraison 2 "; Rec."Shipping Instructions")
            {
                ApplicationArea = All;
            }
        }
        addafter(Status)
        {
            field("Date départ"; Rec."Date départ")
            {
                ApplicationArea = All;
            }
            field("Instruction de livraison"; Rec."Shipping Instructions")
            {
                ApplicationArea = All;
            }

            field("Commentaire Existant"; CommentaireExistant)

            {
                ApplicationArea = All;
                Editable = FALSE;
                Style = Unfavorable;
                StyleExpr = CommentaireExistantFrm;
                Caption = 'Commentaire Existant';
                trigger OnAssistEdit()

                begin
                    //TODO  CommentManagement.ShowComment(Rec);
                    Rec.MessageCde(FALSE, NvClient, NvClientFrm, ContientFromageFrm);
                end;
            }

        }

    }

    actions
    {
        addafter("Send IC Sales Order")
        {
            action("CopierAdresse")
            {
                ApplicationArea = All;
                Caption = 'Copier Adresse';
                Promoted = true;
                PromotedIsBig = true;
                Image = CopyDepreciationBook;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    Rec.CopyAddress(); // ESKVN 1,0
                end;
            }
        }
        modify("Create &Warehouse Shipment")
        {
            Visible = false;
        }
        addlast(Action3)
        {
            action("Create &Warehouse Shipment abbaye")
            {
                AccessByPermission = TableData "Warehouse Shipment Header" = R;
                ApplicationArea = Warehouse;
                Caption = 'Create &Warehouse Shipment';
                Image = NewShipment;
                ToolTip = 'Create a warehouse shipment to start a pick a ship process according to an advanced warehouse configuration.';
                Promoted = true;
                PromotedIsBig = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
                begin
                    Rec.PerformManualRelease();
                    //TODO    GetSourceDocOutbound.SetPrintBP(TRUE);// AD Le 09-12-2014
                    GetSourceDocOutbound.CreateFromSalesOrder(Rec);

                    if not Rec.Find('=><') then
                        Rec.Init();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Rec.CommentairesALire(CommentaireExistant, CommentaireExistantFrm); // AD Le 23-08-2016
                                                                            // FBO le 07-06-2017 => FE20170503
        IF Rec."No." <> xRec."No." THEN
            Rec.ShowCreditLimit;
    end;

    var
        CommentaireExistant: Text[50];
        CommentaireExistantFrm: Boolean;
        NvClient: Code[20];
        NvClientFrm: Boolean;
        ContientFromageFrm: Boolean;


}