reportextension 50012 "G/L Detail Trial Balance" extends "G/L Detail Trial Balance" //10804
{
    RDLCLayout = 'Extensions/Reports/RDLC/GL Detail Trial Balance.rdlc';

    dataset
    {
        modify("G/L Account")
        {
            trigger OnBeforePreDataItem()
            begin
                Filter_ := "G/L Account".GetFilters();
            end;
        }
        add("G/L Account")
        {

            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(STRSUBSTNO_Text003_USERID_; STRSUBSTNO(Text003, USERID))
            {
            }
            column(STRSUBSTNO_Text005_CurrReport_PAGENO_; Text005)
            {
            }
            column(G_L_Account__TABLECAPTION__________Filter; "G/L Account".TABLECAPTION + ': ' + Filter_)
            {
            }
            column(G_L_Account__No__; "No.")
            {
            }
            column(G_L_Account_Name; Name)
            {
            }
            column(G_L_Account__G_L_Account___Debit_Amount_; "G/L Account"."Debit Amount")
            {
            }
            column(G_L_Account__G_L_Account___Credit_Amount_; "G/L Account"."Credit Amount")
            {
            }
            column(G_L_Account___Debit_Amount_____G_L_Account___Credit_Amount_; "G/L Account"."Debit Amount" - "G/L Account"."Credit Amount")
            {
            }
            column(GLAccount2__Debit_Amount_; GLAccount2."Debit Amount")
            {
            }
            column(GLAccount2__Credit_Amount_; GLAccount2."Credit Amount")
            {
            }
            column(GLAccount2__Debit_Amount____GLAccount2__Credit_Amount_; GLAccount2."Debit Amount" - GLAccount2."Credit Amount")
            {
            }
            column(G_L_Account__G_L_Account___Debit_Amount__Control1120054; "G/L Account"."Debit Amount")
            {
            }
            column(G_L_Account__G_L_Account___Credit_Amount__Control1120056; "G/L Account"."Credit Amount")
            {
            }
            column(G_L_Account___Debit_Amount_____G_L_Account___Credit_Amount__Control1120058; "G/L Account"."Debit Amount" - "G/L Account"."Credit Amount")
            {
            }
            column(G_L_Account__G_L_Account___Debit_Amount__Control1120062; "G/L Account"."Debit Amount")
            {
            }
            column(G_L_Account__G_L_Account___Credit_Amount__Control1120064; "G/L Account"."Credit Amount")
            {
            }
            column(G_L_Account___Debit_Amount_____G_L_Account___Credit_Amount__Control1120066; "G/L Account"."Debit Amount" - "G/L Account"."Credit Amount")
            {
            }
            column(G_L_Entry___Debit_Amount__Control1120070; "G/L Entry"."Debit Amount")
            {
            }
            column(G_L_Entry___Credit_Amount__Control1120072; "G/L Entry"."Credit Amount")
            {
            }
            column(G_L_Account___Debit_Amount_____G_L_Account___Credit_Amount____GLAccount2__Debit_Amount____GLAccount2__Credit_Amount_; "G/L Account"."Debit Amount" - "G/L Account"."Credit Amount" + GLAccount2."Debit Amount" - GLAccount2."Credit Amount")
            {
            }
            column(ContinuedCaption; ContinuedCaptionLbl)
            {
            }
            column(To_be_continuedCaption; To_be_continuedCaptionLbl)
            {
            }
        }

        add(Date)
        {
            column(G_L_Entry___Debit_Amount__Control1120080; "G/L Entry"."Debit Amount")
            {
            }
            column(G_L_Entry___Debit_Amount____GLAccount2__Debit_Amount_; "G/L Entry"."Debit Amount" + GLAccount2."Debit Amount")
            {
            }
            column(G_L_Entry___Credit_Amount__Control1120084; "G/L Entry"."Credit Amount")
            {
            }
            column(G_L_Entry___Credit_Amount____GLAccount2__Credit_Amount_; "G/L Entry"."Credit Amount" + GLAccount2."Credit Amount")
            {
            }
            column(G_L_Entry___Debit_Amount_____G_L_Entry___Credit_Amount__Control1120088; "G/L Entry"."Debit Amount" - "G/L Entry"."Credit Amount")
            {
            }
            column(G_L_Entry___Debit_Amount____GLAccount2__Debit_Amount_______G_L_Entry___Credit_Amount____GLAccount2__Credit_Amount__; ("G/L Entry"."Debit Amount" + GLAccount2."Debit Amount") - ("G/L Entry"."Credit Amount" + GLAccount2."Credit Amount"))
            {
            }
            column(Date__Period_Name_; Date."Period Name")
            {
            }
            column(Date__Period_No__; Date."Period No.")
            {
            }
            column(Year; DATE2DMY("G/L Entry"."Posting Date", 3))
            {
            }
            column(Date_Period_Start; "Period Start")
            {
            }
        }
        add("G/L Entry")
        {
            column(G_L_Entry__Debit_Amount_; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount_; "Credit Amount")
            {
            }
            column(Debit_Amount_____Credit_Amount_; "Debit Amount" - "Credit Amount")
            {
            }
            column(G_L_Entry__Posting_Date_; FORMAT("Posting Date"))
            {
            }
            column(G_L_Entry__Source_Code_; "Source Code")
            {
            }
            column(G_L_Entry__Document_No__; "Document No.")
            {
            }
            column(G_L_Entry__External_Document_No__; "Source No.")
            {
            }
            column(G_L_Entry_Description; Description)
            {
            }
            column(G_L_Entry__Debit_Amount__Control1120116; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120119; "Credit Amount")
            {
            }
            column(G_L_Entry___Entry_No__; "G/L Entry"."Entry No.")
            {
            }
            column(G_L_Entry__Debit_Amount__Control1120126; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120128; "Credit Amount")
            {
            }
            column(Debit_Amount_____Credit_Amount__Control1120130; "Debit Amount" - "Credit Amount")
            {
            }
            column(Text008_________FORMAT_Date__Period_Type___________Date__Period_Name_; Text008 + ' ' + FORMAT(Date."Period Type") + ' ' + Date."Period Name")
            {
            }
            column(G_L_Entry__Debit_Amount__Control1120136; "Debit Amount")
            {
            }
            column(G_L_Entry__Credit_Amount__Control1120139; "Credit Amount")
            {
            }
            // column(Solde_Control1120142; Solde)
            // {
            // }
            column(G_L_Entry_G_L_Account_No_; "G/L Account No.")
            {
            }
            // column(G_L_Entry_Entry_Type; "Entry Type")
            // {
            // }
            column(G_L_Entry_Global_Dimension_1_Code; "Global Dimension 1 Code")
            {
            }
            column(G_L_Entry_Global_Dimension_2_Code; "Global Dimension 2 Code")
            {
            }
            column(Previous_pageCaption; Previous_pageCaptionLbl)
            {
            }
            column(Current_pageCaption; Current_pageCaptionLbl)
            {
            }
        }
    }



    var
        GLAccount2: Record "G/L Account";
        Filter_: Text;

        External_Document_No_CaptionLbl: Label 'External Document No.;', Comment = 'Client/Fourn.';
        ContinuedCaptionLbl: Label 'Continued', Comment = 'Suite';
        To_be_continuedCaptionLbl: Label 'To be continued', Comment = '· suivre';
        Previous_pageCaptionLbl: Label 'Previous page', Comment = 'Page précédente';
        Current_pageCaptionLbl: Label 'Current page', Comment = 'Page courante';
        //   ManagementCompany : Codeunit 60021;
        Text003: Label 'Printed by %1', Comment = 'Imprimé par %1';
        Text005: Label 'Page %1';
        Text008: Label 'Total';


}