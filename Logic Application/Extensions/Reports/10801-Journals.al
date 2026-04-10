reportextension 50011 Journals extends Journals //10801
{
    RDLCLayout = 'Extensions/Reports/RDLC/Journals.rdlc';

    dataset
    {
        add(Date)
        {
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(STRSUBSTNO_Text006_USERID_; STRSUBSTNO(Text006, USERID))
            {
            }
            column(Text007_PAGENO_; Text007)
            {
            }

            // column(IncludeSimulation; IncludeEntries)
            // {
            // }

            column(Date_Period_Type; "Period Type")
            {
            }

            column(Date_Period_Start; "Period Start")
            {
            }

        }

        modify(SourceCode)
        {
            trigger OnAfterAfterGetRecord()
            begin
                SourceCode2_ := SourceCode;
            end;
        }

        modify("G/L Entry")
        {
            trigger OnAfterAfterGetRecord()
            begin
                GetNomTiers("G/L Entry");// AD Le 12-07-2016
            end;
        }
        add("G/L Entry")
        {

            column(G_L_Entry__Debit_Amount__Control1120069; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120072; "Credit Amount")
            {
            }
            column(SourceCode2_Code_Control1120074; SourceCode2_.Code)
            {
            }
            column(SourceCode2_Description_Control1120076; SourceCode2_.Description)
            {
            }
            column(G_L_Entry__Debit_Amount__Control1120078; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120080; "Credit Amount")
            {
            }
            column(G_L_Entry__Debit_Amount__Control1120084; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120086; "Credit Amount")
            {
            }
            column(SourceCode2_Code_Control1120088; SourceCode2_.Code)
            {
            }
            column(SourceCode2_Description_Control1120090; SourceCode2_.Description)
            {
            }
            column(G_L_Entry__Debit_Amount__Control1120092; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120094; "Credit Amount")
            {
            }
            column(G_L_Entry_Entry_No_; "Entry No.")
            {
            }
            column(G_L_Entry_NomTiers; NomTiers)
            {
            }
            column(G_L_Entry_Source_Code; "Source Code")
            {
            }
        }

        add("G/L Account")
        {
            column(G_L_Account_No_; "No.")
            {
            }
        }

        add(GLEntry2)
        {
            column(GLEntry2__Debit_Amount__Control1120111; "Debit Amount")
            {
            }
            column(GLEntry2__Credit_Amount__Control1120114; "Credit Amount")
            {
            }
            column(GLEntry2_Entry_No_; "Entry No.")
            {
            }
        }
    }

    var
        SourceCode2_: Record "Source Code";
        NomTiers: Text[50];
        Text006: Label 'Printed by %1';
        Text007: Label 'Page %1';

    PROCEDURE "--- FctESKAPE ---"();
    BEGIN
    END;

    PROCEDURE GetNomTiers(_GLEntry: Record "G/L Entry");
    VAR
        LVendor: Record Vendor;
        LCust: Record Customer;
    BEGIN
        // AD Le 12-07-2016
        NomTiers := '';
        CASE _GLEntry."Source Type" OF
            _GLEntry."Source Type"::Vendor:
                IF LVendor.GET(_GLEntry."Source No.") THEN
                    NomTiers := LVendor.Name;
            _GLEntry."Source Type"::Customer:
                IF LCust.GET(_GLEntry."Source No.") THEN
                    NomTiers := LCust.Name;
        END;
    END;
}