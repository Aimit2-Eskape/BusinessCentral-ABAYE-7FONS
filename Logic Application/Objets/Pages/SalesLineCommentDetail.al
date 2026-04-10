page 50608 "Sales Line Comment Detail"
{
    Caption = 'Sales Comment Line Detail';
    PageType = Card;
    SourceTable = "Sales Line";

    layout
    {
        area(content)
        {
            group("Général")
            {
                field(bln_ToutCocher; bln_ToutCocher)
                {
                    Caption = 'Tick All';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin

                        IF bln_ToutCocher = FALSE THEN BEGIN
                            Rec."Print Quote" := FALSE;
                            Rec."Print Order" := FALSE;
                            Rec."Print Wharehouse Shipment" := FALSE;
                            Rec."Print Shipment" := FALSE;
                            Rec."Print Invoice" := FALSE;
                            Rec."Display Order" := FALSE;
                        END ELSE BEGIN
                            Rec."Print Quote" := TRUE;
                            Rec."Print Order" := TRUE;
                            Rec."Print Wharehouse Shipment" := TRUE;
                            Rec."Print Shipment" := TRUE;
                            Rec."Print Invoice" := TRUE;
                            Rec."Display Order" := TRUE;
                        END;
                        Rec.MODIFY();
                    end;
                }
                field("Print Quote"; Rec."Print Quote")
                {
                    ApplicationArea = All;
                }
                field("Print Order"; Rec."Print Order")
                {
                    ApplicationArea = All;
                }
                field("Print Wharehouse Shipment"; Rec."Print Wharehouse Shipment")
                {
                    ApplicationArea = All;
                }
                field("Print Shipment"; Rec."Print Shipment")
                {
                    ApplicationArea = All;
                }
                field("Print Invoice"; Rec."Print Invoice")
                {
                    ApplicationArea = All;
                }
                field("Attached to Line No."; Rec."Attached to Line No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        bln_ToutCocher := FALSE;
    end;

    var
        bln_ToutCocher: Boolean;
}

