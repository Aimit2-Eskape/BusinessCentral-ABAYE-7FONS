report 50001 "Production Order - List"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.\Objets\Reports\RDLC\Production Order - List.rdlc';
    Caption = 'Prod. Order - List';

    dataset
    {
        dataitem("Production Order"; "Production Order")
        {
            DataItemTableView = SORTING(Status, "No.");
            RequestFilterFields = "No.", Status, "Source No.", "Date Livraison", Programme, "OF Client", "Commande Client", "Type OF";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Production_Order__TABLECAPTION_________ProdOrderFilter; TABLECAPTION + ':' + ProdOrderFilter)
            {
            }
            column(ProdOrderFilter; ProdOrderFilter)
            {
            }
            column(Prod__Order___ListCaption; Prod__Order___ListCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Production_Order__Source_No; "Source No.")
            {
                IncludeCaption = true;
            }
            column(Production_Order__OF_Client; "OF Client")
            {
                IncludeCaption = true;
            }
            column(Production_Order__Bloquant; Bloquant)
            {
                IncludeCaption = true;
            }
            column(Production_Order__No; "No.")
            {
                IncludeCaption = true;
            }
            column(Production_Order__Description; Description)
            {
                IncludeCaption = true;
            }
            column(Production_Order__Description2; Designation2)
            {
            }
            column(Production_Order__Type_OF_Longchamp; "Type OF")
            {
                IncludeCaption = true;
            }
            column(Production_Order__Commande_Client; "Commande Client")
            {
                IncludeCaption = true;
            }
            column(Production_Order__Programme; Programme)
            {
                IncludeCaption = true;
            }
            column(Production_Order__Quantity; Quantity)
            {
                IncludeCaption = true;
            }
            column(Production_Order__SemLiv; SemLiv)
            {
            }
            column(DateEntLbl; DateEntLbl)
            {
            }
            column(DateEnt; DateEnt)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SemLiv := '';

                IF ("Date Livraison" <> 0D) THEN BEGIN
                    SemLiv += FORMAT(DATE2DWY("Date Livraison", 2)) + '/' + COPYSTR(FORMAT(DATE2DWY("Date Livraison", 3)), 3, 2);
                END;


                CASE TypeDateEnt OF
                    TypeDateEnt::"Date Livraison":
                        BEGIN
                            DateEntLbl := 'Sem. Liv.';
                            DateEnt := FORMAT(DATE2DWY("Date Livraison", 2)) + '/' + COPYSTR(FORMAT(DATE2DWY("Date Livraison", 3)), 3, 2);
                        END;
                    TypeDateEnt::"Date Production":
                        BEGIN
                            DateEntLbl := 'Sem. Prod.';
                            DateEnt := "Production Order"."Délai de production (SSAA)"
                        END;
                END;


                Designation2 := "Production Order"."Description 2";
                IF "Masquer Désignatyion 2" THEN Designation2 := '';
            end;

            trigger OnPreDataItem()
            begin
                ProdOrderFilter := GETFILTERS;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Type Date"; TypeDateEnt)
                {
                    ApplicationArea = All;
                }
                field("Masquer Des. 2"; "Masquer Désignatyion 2")
                {
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        SourceNoCaption = 'Réf';
        OFClientCaption = 'OF Client';
        BloquantCaption = 'Bloquant';
        NoCaption = 'N°';
        DescriptionCaption = 'Désignation';
        TypeOFLongchampCaption = 'Type OF';
        CommandeClientCaption = 'Cde client';
        ProgrammeCaption = 'Prog';
        QuantityCaption = 'Qté';
        SemLivCaption = 'Sem Liv';
    }

    var
        ProdOrderFilter: Text;
        Prod__Order___ListCaptionLbl: Label 'Prod. Order - List';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Production_Order__Starting_Date_CaptionLbl: Label 'Starting Date';
        Production_Order__Ending_Date_CaptionLbl: Label 'Ending Date';
        Production_Order__Due_Date_CaptionLbl: Label 'Due Date';
        SemLiv: Text;
        DateEntLbl: Text[10];
        DateEnt: Text[10];
        TypeDateEnt: Option "Date Production","Date Livraison";
        "Masquer Désignatyion 2": Boolean;
        Designation2: Text[50];
}

