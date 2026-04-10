report 50018 "Copie Article"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = SORTING("No.");

            trigger OnAfterGetRecord()
            begin


                //Nouvelle référence remplace l'ancienne
                IF NvRefRemplaceAnc = TRUE THEN BEGIN
                    TSubstituttionRemp.INIT();
                    TSubstituttionRemp."No." := Item."No.";
                    TSubstituttionRemp."Substitute No." := NvNo;
                    TSubstituttionRemp.INSERT(TRUE);
                END;

                //Article
                Article.INIT();
                Article.TRANSFERFIELDS(Item, TRUE);
                Article."No." := NvNo;
                // AD Le 03-06-2014 => Codé plus loin
                //Article."Production BOM No." := NvNo;
                Article."Production BOM No." := '';
                // FINAD Le 03-06-2014
                Article.VALIDATE(Description, NewDesc);


                //WORMS - SDS - 30 03 2011 - 1
                CLEAR(Article."Unit Price");
                //----

                //DEBUG SL 06/10/06 NSC1.11
                //Article."Creation Date" := WORKDATE();
                //Fin DEBUG SL 06/10/06 NSC1.11

                Article.INSERT;

                //Créer point de Stock magasin
                IF CreerPtStMag = TRUE THEN BEGIN

                    //DEBUG SL 06/10/06 NSC1.11
                    StockkeepingUnit.RESET();
                    StockkeepingUnit.SETRANGE("Item No.", Item."No.");
                    IF StockkeepingUnit.FINDFIRST() THEN
                        REPEAT
                            StockkeepingUnitNew.INIT();
                            StockkeepingUnitNew.TRANSFERFIELDS(StockkeepingUnit, TRUE);
                            StockkeepingUnitNew."Item No." := NvNo;
                            StockkeepingUnitNew.INSERT(TRUE);
                        UNTIL StockkeepingUnit.NEXT() = 0;
                END;

                //Image
                Item.CALCFIELDS(Picture);
                // IF Image AND Item.Picture.HASVALUE THEN BEGIN
                //     Article.Picture.CREATEOUTSTREAM(OutS);
                //     Item.Picture.CREATEINSTREAM(InS);
                //     COPYSTREAM(OutS, InS);
                // END;


                Article.MODIFY();

                //Unit of Measure

                TUniteMesure.SETRANGE(TUniteMesure."Item No.", Item."No.");
                IF TUniteMesure.FINDFIRST() THEN
                    REPEAT
                        TUniteMesureNew.INIT();
                        TUniteMesureNew.TRANSFERFIELDS(TUniteMesure, TRUE);

                        TUniteMesureNew."Item No." := NvNo;
                        TUniteMesureNew.INSERT(TRUE);
                    UNTIL TUniteMesure.NEXT() = 0;


                //Prix d'achats
                IF PrixAchat = TRUE THEN BEGIN
                    TPrixAchats.SETRANGE(TPrixAchats."Item No.", Item."No.");
                    IF TPrixAchats.FINDFIRST() THEN
                        REPEAT
                            TPrixAchatsNew.INIT();
                            TPrixAchatsNew.TRANSFERFIELDS(TPrixAchats, TRUE);
                            TPrixAchatsNew."Item No." := NvNo;
                            TPrixAchatsNew."Entry No." := 0;
                            TPrixAchatsNew.INSERT(TRUE);
                        UNTIL TPrixAchats.NEXT() = 0;
                END;


                //Prix de ventes
                IF PrixVentes = TRUE THEN BEGIN
                    TPrixVentes.SETRANGE(TPrixVentes."Item No.", Item."No.");
                    IF TPrixVentes.FINDFIRST() THEN
                        REPEAT
                            TPrixVentesNew.INIT();
                            TPrixVentesNew.TRANSFERFIELDS(TPrixVentes, TRUE);
                            TPrixVentesNew."Item No." := NvNo;
                            TPrixVentesNew."Entry No." := 0;
                            TPrixVentesNew.INSERT(TRUE);
                        UNTIL TPrixVentes.NEXT() = 0;
                END;

                //Remises ventes
                IF RemisesVentes = TRUE THEN BEGIN
                    TRemisesVentes.SETRANGE(TRemisesVentes.Code, Item."No.");
                    IF TRemisesVentes.FINDFIRST() THEN
                        REPEAT
                            TRemisesVentesNew.INIT();
                            TRemisesVentesNew.TRANSFERFIELDS(TRemisesVentes, TRUE);
                            TRemisesVentesNew.Code := NvNo;
                            TRemisesVentesNew."Entry No." := 0;
                            TRemisesVentesNew.INSERT(TRUE);
                        UNTIL TRemisesVentes.NEXT() = 0;
                END;


                //Remises achats
                IF RemisesAchats = TRUE THEN BEGIN
                    TRemisesAchats.SETRANGE(TRemisesAchats."Item No.", Item."No.");
                    IF TRemisesAchats.FINDFIRST() THEN
                        REPEAT
                            TRemisesAchatsNew.INIT();
                            TRemisesAchatsNew.TRANSFERFIELDS(TRemisesAchats, TRUE);
                            TRemisesAchatsNew."Item No." := NvNo;
                            TRemisesAchatsNew."Entry No." := 0;
                            TRemisesAchatsNew.INSERT(TRUE);
                        UNTIL TRemisesAchats.NEXT() = 0;
                END;

                //Catalogue Fournisseur
                IF CatalogueFour = TRUE THEN BEGIN
                    TCataFour.SETRANGE(TCataFour."Item No.", Item."No.");
                    IF TCataFour.FINDFIRST() THEN
                        REPEAT
                            TCataFourNew.INIT();
                            TCataFourNew.TRANSFERFIELDS(TCataFour, TRUE);
                            TCataFourNew."Item No." := NvNo;
                            TCataFourNew.INSERT(TRUE);
                        UNTIL TCataFour.NEXT() = 0;
                END;


                //Substitution
                IF Substitution = TRUE THEN BEGIN
                    TSubstituttion.SETRANGE("No.", Item."No.");
                    IF TSubstituttion.FINDFIRST() THEN
                        REPEAT
                            TSubstituttionNew.INIT();
                            TSubstituttionNew.TRANSFERFIELDS(TSubstituttion, TRUE);
                            TSubstituttionNew."No." := NvNo;
                            //DEBUG SL 20/09/06 NSC1.07
                            TSubstituttionNew."Substitute No." := '';
                            //Fin DEBUG SL 20/09/06 NSC1.07
                            TSubstituttionNew.INSERT(TRUE);
                        UNTIL TSubstituttion.NEXT() = 0;
                END;


                //Traductions
                IF Traductions = TRUE THEN BEGIN
                    TTraductions.SETRANGE(TTraductions."Item No.", Item."No.");
                    IF TTraductions.FINDFIRST() THEN
                        REPEAT
                            TTraductionsNew.INIT();
                            TTraductionsNew.TRANSFERFIELDS(TTraductions, TRUE);
                            TTraductionsNew."Item No." := NvNo;
                            TTraductionsNew.INSERT(TRUE);
                        UNTIL TTraductions.NEXT() = 0;
                END;

                //Référence externe
                IF RéférencesEx = TRUE THEN BEGIN
                    TRefExterne.SETRANGE("Item No.", Item."No.");
                    IF TRefExterne.FINDFIRST() THEN
                        REPEAT
                            TRefExterneNew.INIT();
                            TRefExterneNew.TRANSFERFIELDS(TRefExterne, TRUE);
                            TRefExterneNew.VALIDATE("Item No.", NvNo);
                            IF NOT TRefExterneNew.INSERT(TRUE) THEN
                                TRefExterneNew.MODIFY(TRUE)
                        UNTIL TRefExterne.NEXT() = 0;
                END;

                //Variantes
                IF Variantes = TRUE THEN BEGIN
                    TVariantes.SETRANGE(TVariantes."Item No.", Item."No.");
                    IF TVariantes.FINDFIRST() THEN
                        REPEAT
                            TVariantesNew.INIT();
                            TVariantesNew.TRANSFERFIELDS(TVariantes, TRUE);
                            TVariantesNew."Item No." := NvNo;
                            TVariantesNew.INSERT(TRUE);
                        UNTIL TVariantes.NEXT() = 0;
                END;

                //Commentaires
                IF Commentaires = TRUE THEN BEGIN
                    TComment.SETRANGE(TComment."Table Name", TComment."Table Name"::Item);
                    TComment.SETRANGE(TComment."No.", Item."No.");
                    IF TComment.FINDFIRST() THEN
                        REPEAT
                            TCommentNew.INIT();
                            TCommentNew.TRANSFERFIELDS(TComment, TRUE);
                            TCommentNew."No." := NvNo;
                            TCommentNew.INSERT(TRUE);
                        UNTIL TComment.NEXT() = 0;
                END;


                //Axes Analytique
                IF AxesAnalytiques = TRUE THEN BEGIN
                    TAxesAnaly.SETRANGE(TAxesAnaly."Table ID", 27);
                    TAxesAnaly.SETRANGE(TAxesAnaly."No.", Item."No.");
                    IF TAxesAnaly.FINDFIRST() THEN
                        REPEAT
                            TAxesAnalyNew.INIT();
                            TAxesAnalyNew.TRANSFERFIELDS(TAxesAnaly, TRUE);
                            TAxesAnalyNew."No." := NvNo;
                            TAxesAnalyNew.INSERT(TRUE);
                        UNTIL TAxesAnaly.NEXT() = 0;
                END;

                //texte étendu Général Entete
                IF TextGen = TRUE THEN BEGIN
                    TTextGenEntete.SETRANGE(TTextGenEntete."Table Name", TTextGenEntete."Table Name"::Item);
                    TTextGenEntete.SETRANGE(TTextGenEntete."No.", Item."No.");
                    IF TTextGenEntete.FINDFIRST() THEN
                        REPEAT
                            TTextGenEnteteNew.INIT();
                            TTextGenEnteteNew.TRANSFERFIELDS(TTextGenEntete, TRUE);
                            TTextGenEnteteNew."No." := NvNo;
                            TTextGenEnteteNew.INSERT();
                        UNTIL TTextGenEntete.NEXT() = 0;
                END;

                //texte étendu Général Ligne
                IF TextGen = TRUE THEN BEGIN
                    TTextGenLigne.SETRANGE(TTextGenLigne."Table Name", TTextGenLigne."Table Name"::Item);
                    TTextGenLigne.SETRANGE(TTextGenLigne."No.", Item."No.");
                    IF TTextGenLigne.FINDFIRST() THEN
                        REPEAT
                            TTextGenLigneNew.INIT();
                            TTextGenLigneNew.TRANSFERFIELDS(TTextGenLigne, TRUE);
                            TTextGenLigneNew."No." := NvNo;
                            TTextGenLigneNew.INSERT(TRUE);
                        UNTIL TTextGenLigne.NEXT() = 0;
                END;

                //Nomenclature de production
                IF CopieNomenclature THEN BEGIN
                    IF EnteteNom.GET("No.") THEN BEGIN
                        NewEnteteNom.INIT();
                        NewEnteteNom.TRANSFERFIELDS(EnteteNom, TRUE);
                        NewEnteteNom."No." := NvNo;
                        NewEnteteNom.Status := NewEnteteNom.Status::New;
                        NewEnteteNom.Description := NewDesc;
                        NewEnteteNom.INSERT(TRUE);

                        LigneNom.SETFILTER(LigneNom."Production BOM No.", AncienNo);

                        EnteteNom.VALIDATE(EnteteNom.Status, EnteteNom.Status::New);

                        IF LigneNom.FINDFIRST() THEN
                            REPEAT
                                NewLigneNom.INIT();
                                NewLigneNom.TRANSFERFIELDS(LigneNom, TRUE);
                                NewLigneNom."Production BOM No." := NvNo;
                                NewLigneNom.INSERT(TRUE);
                            UNTIL LigneNom.NEXT() = 0;
                        EnteteNom.VALIDATE(EnteteNom.Status, EnteteNom.Status::Certified);

                        Article."Production BOM No." := NvNo; // AD Le 03-06-2014
                        Article.MODIFY();
                    END;
                END;

                // MN03080005
                MESSAGE('Vous venez de créer un nouvel article : %1\' +
                        NvNo);
            end;

            trigger OnPreDataItem()
            begin
                Item.SETRANGE("No.", AncienNo);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Article)
                {
                    Caption = 'Article';
                    field(AncienNo; AncienNo)
                    {
                        Caption = 'Article Source';
                        ApplicationArea = All;
                    }
                    field(NvNo; NvNo)
                    {
                        Caption = 'Article Destination';
                        ApplicationArea = All;
                    }
                    field(NewDesc; NewDesc)
                    {
                        Caption = 'Nouvelle désignation';
                        ApplicationArea = All;
                    }
                    field(CreerPtStMag; CreerPtStMag)
                    {
                        Caption = 'Créer Point de stock';
                        ApplicationArea = All;
                    }
                    field(NvRefRemplaceAnc; NvRefRemplaceAnc)
                    {
                        Caption = 'Nouvelle Ref. remplace l''ancienne';
                        ApplicationArea = All;
                    }
                }
                group("Duplier les enregistrements :")
                {
                    Caption = 'Duplier les enregistrements :';
                    field(ToutSelectionner; ToutSelectionner)
                    {
                        Caption = 'Tout sélectionner';
                        ApplicationArea = All;
                        trigger OnValidate()
                        begin

                            IF (ToutSelectionner = TRUE) THEN BEGIN
                                Substitution := TRUE;
                                AxesAnalytiques := TRUE;
                                Image := TRUE;
                                Commentaires := TRUE;
                                Variantes := TRUE;
                                RéférencesEx := TRUE;
                                Traductions := TRUE;
                                TextGen := TRUE;
                                PrixVentes := TRUE;
                                RemisesVentes := TRUE;
                                CatalogueFour := TRUE;
                                PrixAchat := TRUE;
                                RemisesAchats := TRUE;
                                CopieNomenclature := TRUE;
                            END
                            ELSE BEGIN
                                Substitution := FALSE;
                                AxesAnalytiques := FALSE;
                                Image := FALSE;
                                Commentaires := FALSE;
                                Variantes := FALSE;
                                RéférencesEx := FALSE;
                                Traductions := FALSE;
                                TextGen := FALSE;
                                PrixVentes := FALSE;
                                RemisesVentes := FALSE;
                                CatalogueFour := FALSE;
                                PrixAchat := FALSE;
                                RemisesAchats := FALSE;
                                CopieNomenclature := FALSE;
                            END
                        end;
                    }
                    field(Substitution; Substitution)
                    {
                        Caption = 'Substitution';
                        ApplicationArea = All;
                    }
                    field(AxesAnalytiques; AxesAnalytiques)
                    {
                        Caption = 'Axes Analytiques';
                        ApplicationArea = All;
                    }
                    field(Image; Image)
                    {
                        Caption = 'Image';
                        ApplicationArea = All;
                    }
                    field(Commentaires; Commentaires)
                    {
                        Caption = 'Commentaires';
                        ApplicationArea = All;
                    }
                    field(Variantes; Variantes)
                    {
                        Caption = 'Variantes';
                        ApplicationArea = All;

                    }
                    field(RéférencesEx; RéférencesEx)
                    {
                        Caption = 'références Externes';
                        ApplicationArea = All;

                    }
                    field(Traductions; Traductions)
                    {
                        Caption = 'Traductions';
                        ApplicationArea = All;

                    }
                    field(TextGen; TextGen)
                    {
                        Caption = 'Textes étendus';
                        ApplicationArea = All;

                    }
                    field(PrixVentes; PrixVentes)
                    {
                        Caption = 'Prix ventes';
                        ApplicationArea = All;

                    }
                    field(RemisesVentes; RemisesVentes)
                    {
                        Caption = 'Remises ventes';
                        ApplicationArea = All;

                    }
                    field(CatalogueFour; CatalogueFour)
                    {
                        Caption = 'catalogue fournisseur';
                        ApplicationArea = All;

                    }
                    field(PrixAchat; PrixAchat)
                    {
                        Caption = 'Prix achat';
                        ApplicationArea = All;

                    }
                    field(RemisesAchats; RemisesAchats)
                    {
                        Caption = 'Remises achat';
                        ApplicationArea = All;

                    }
                    field(CopieNomenclature; CopieNomenclature)
                    {
                        Caption = 'Nomenclature';
                        ApplicationArea = All;

                    }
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
        AncienNo: Code[20];
        Article: Record Item;
        NvNo: Code[20];
        CreerPtStMag: Boolean;
        NvRefRemplaceAnc: Boolean;
        Substitution: Boolean;
        AxesAnalytiques: Boolean;
        Image: Boolean;
        Commentaires: Boolean;
        Variantes: Boolean;
        "RéférencesEx": Boolean;
        Traductions: Boolean;
        TextGen: Boolean;
        TextVentes: Boolean;
        TextAchats: Boolean;
        NomenclatureAssemblage: Boolean;
        PrixVentes: Boolean;
        RemisesVentes: Boolean;
        CatalogueFour: Boolean;
        PrixAchat: Boolean;
        RemisesAchats: Boolean;
        Criteres: Boolean;
        Marketing: Boolean;
        PcDetach: Boolean;
        TUniteMesure: Record "Item Unit of Measure";
        TUniteMesureNew: Record "Item Unit of Measure";
        TSubstituttion: Record "Item Substitution";
        TSubstituttionNew: Record "Item Substitution";
        TSubstituttionRemp: Record "Item Substitution";
        TAxesAnaly: Record "Default Dimension";
        TAxesAnalyNew: Record "Default Dimension";
        TComment: Record "Comment Line";
        TCommentNew: Record "Comment Line";
        TVariantes: Record "Item Variant";
        TVariantesNew: Record "Item Variant";
        TRefExterne: Record "Item Reference";
        TRefExterneNew: Record "Item Reference";
        TTraductions: Record "Item Translation";
        TTraductionsNew: Record "Item Translation";
        TTextGenEntete: Record "Extended Text Header";
        TTextGenEnteteNew: Record "Extended Text Header";
        TTextGenLigne: Record "Extended Text Line";
        TTextGenLigneNew: Record "Extended Text Line";
        TPrixVentes: Record "Sales Price ESK";
        TPrixVentesNew: Record "Sales Price ESK";
        TRemisesVentes: Record "Sales Line Discount ESK";
        TRemisesVentesNew: Record "Sales Line Discount ESK";
        TCataFour: Record "Item Vendor";
        TCataFourNew: Record "Item Vendor";
        TPrixAchats: Record "Purchase Price ESK";
        TPrixAchatsNew: Record "Purchase Price ESK";
        TRemisesAchats: Record "Purchase Line Discount ESK";
        TRemisesAchatsNew: Record "Purchase Line Discount ESK";
        InS: InStream;
        OutS: OutStream;
        ItemNew: Record Item;
        "--NSC1.11--": Integer;
        StockkeepingUnit: Record "Stockkeeping Unit";
        StockkeepingUnitNew: Record "Stockkeeping Unit";
        "--WORMS": Integer;
        ToutSelectionner: Boolean;
        DataTech: Boolean;
        CopieNomenclature: Boolean;
        EnteteNom: Record "Production BOM Header";
        LigneNom: Record "Production BOM Line";
        NewEnteteNom: Record "Production BOM Header";
        NewLigneNom: Record "Production BOM Line";
        NewDesc: Text[50];
        CopieArticleTexte01: Label 'Numéro d''aticle %1 n''existe pas';
        CopieArticleTexte02: Label 'Numéro d''aticle %1 existe déjà';

    procedure setAncienNo(pAncienNo: Code[20])
    var
        tmpitem: Record Item;
    begin
        AncienNo := pAncienNo;
        NvNo := AncienNo;
        IF tmpitem.GET(AncienNo) THEN
            NewDesc := tmpitem.Description;
    end;
}

