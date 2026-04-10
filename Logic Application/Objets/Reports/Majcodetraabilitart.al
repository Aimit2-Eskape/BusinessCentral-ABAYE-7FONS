report 50030 "Maj code traçabilité art"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {

            trigger OnAfterGetRecord()
            begin

                Item.CALCFIELDS(Inventory, "Qty. on Purch. Order", "Qty. on Sales Order");

                IF (Inventory = 0) AND ("Qty. on Purch. Order" = 0) AND ("Qty. on Sales Order" = 0) THEN BEGIN
                    Item."Item Tracking Code" := LitemTrackingCode;
                    Item.MODIFY();
                END
                ELSE
                    MESSAGE(Text001, Item."No.");
            end;

            trigger OnPreDataItem()
            begin
                Item.SETRANGE("No.", Litem);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(LitemTrackingCode; LitemTrackingCode)
                {
                    Caption = 'Code traçabilité';
                    NotBlank = true;
                    TableRelation = "Item Tracking Code";
                    ApplicationArea = All;
                }
                field(Litem; Litem)
                {
                    Caption = 'Article';
                    NotBlank = true;
                    ApplicationArea = All;
                    TableRelation = Item;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Text001: Label 'Il n''est pas possible de modifier le code traçabilité de l''article %1, il y a un encours.';
        LitemTrackingCode: Code[30];
        Litem: Code[20];
}

