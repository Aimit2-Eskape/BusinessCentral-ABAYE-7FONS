pageextension 50014 "Item Journal" extends "Item Journal" //40
{
    layout
    {
        modify("Variant Code")
        {
            Visible = true;
        }
        addafter(Description)
        {
            field("Désignation 2"; Rec.GetDescr2(Rec."Item No."))
            {
                ApplicationArea = All;
                Caption = 'Désignation 2';
                ToolTip = 'Specifies the value of the GetDescr2(Rec.Item No.) field.';
            }
            field(Defectueux; Rec.Defectueux)
            {
                Visible = false;
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Defectueux field.';
            }
        }
    }

    actions
    {
        modify("&Print")
        {
            Visible = false;
        }
        addafter("&Print")
        {
            action("Print")
            {
                ApplicationArea = All;
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';

                trigger OnAction()
                var
                    ItemJnlLine: Record "Item Journal Line";
                begin
                    ItemJnlLine.Copy(Rec);
                    ItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                    ItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    // AD Le 15-01-2015 => SVG
                    // Report.RunModal(Report::"Inventory Movement", true, true, Rec);
                    REPORT.RunModal(Report::"Inventory Movement SVG", true, true, ItemJnlLine);
                    // FIN AD Le 15-01-2015
                end;
            }
        }
    }
}