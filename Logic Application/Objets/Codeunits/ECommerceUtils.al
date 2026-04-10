codeunit 50072 "ECommerce Utils"
{

    trigger OnRun()
    var
    begin
    end;

    var
        Error_002: Label 'Article [%1] inconnu';

    procedure CreatePDF(tableID: Integer; "Document No": Code[20]; "Document Type": Option; var pdf: BigText): Boolean
    var
        bOK: Boolean;
        strFilename: Text[250];
        strTempFilename: Text[250];
        "---": Integer;
        recSalesInvHeader: Record "Sales Invoice Header";
        recSalesInvShipment: Record "Sales Shipment Header";
        recPurchHeader: Record "Purchase Header";
        recSalesHeader: Record "Sales Header";
        recPurchInvHeader: Record "Purch. Inv. Header";
        "-- Eskape --": Integer;
        recAvoir: Record "Sales Cr.Memo Header";
        recBlRetour: Record "Return Receipt Header";
        "-----": Integer;
        lRecordRef: RecordRef;
        // Bytes: DotNet Array;
        // Convert: DotNet Convert;
        // MemoryStream: DotNet MemoryStream;
        IStream: InStream;
        lTempBlob: codeunit "Temp Blob";
        lInSstream: InStream;
        lOutStream: OutStream;
        TempFile: File;
        TempFileName: Text[1024];
        OutStr: OutStream;
        InStr: InStream;
        // Path: DotNet Path;
        Language: Record Language;
        AFS: Codeunit AfsMgt;

    begin
        GLOBALLANGUAGE := 1036;

        bOK := FALSE;

        strTempFilename := 'ECommerce ' + FORMAT(RANDOM(10000)) + '.pdf';
        //ERROR(strTempFilename);
        CASE tableID OF
            110:
                BEGIN
                    recSalesInvShipment.RESET();
                    recSalesInvShipment.SETRANGE("No.", "Document No");
                    // REPORT.SAVEASPDF(208, strTempFilename, recSalesInvShipment);

                    lRecordRef.GetTable(recSalesInvShipment);
                    lTempBlob.CreateOutStream(lOutStream);
                    REPORT.SaveAs(208, '', ReportFormat::Pdf, lOutStream, lRecordRef);
                    lTempBlob.CreateInStream(lInSstream);

                    bOK := TRUE;
                END;

            112:
                BEGIN
                    recSalesInvHeader.RESET();
                    recSalesInvHeader.SETRANGE("No.", "Document No");
                    // REPORT.SAVEASPDF(206, strTempFilename, recSalesInvHeader);

                    lRecordRef.GetTable(recSalesInvHeader);
                    lTempBlob.CreateOutStream(lOutStream);
                    REPORT.SaveAs(206, '', ReportFormat::Pdf, lOutStream, lRecordRef);
                    lTempBlob.CreateInStream(lInSstream);

                    bOK := TRUE;
                END;

            38:
                BEGIN
                    recPurchHeader.RESET();
                    recPurchHeader.SETRANGE("Document Type", "Document Type");
                    recPurchHeader.SETRANGE("No.", "Document No");
                    // REPORT.SAVEASPDF(405, strTempFilename, recPurchHeader);

                    lRecordRef.GetTable(recPurchHeader);
                    lTempBlob.CreateOutStream(lOutStream);
                    REPORT.SaveAs(405, '', ReportFormat::Pdf, lOutStream, lRecordRef);
                    lTempBlob.CreateInStream(lInSstream);

                    bOK := TRUE;
                END;

            36:
                BEGIN
                    recSalesHeader.RESET();
                    recSalesHeader.SETRANGE("Document Type", "Document Type");
                    recSalesHeader.SETRANGE("No.", "Document No");

                    /*CASE "Document Type" OF
                      recSalesHeader."Document Type"::Order: REPORT.SAVEASPDF( 205, strTempFilename, recSalesHeader );
                      recSalesHeader."Document Type"::Quote: REPORT.SAVEASPDF( 204, strTempFilename, recSalesHeader );
                      recSalesHeader."Document Type"::"Return Order": REPORT.SAVEASPDF( 50014, strTempFilename, recSalesHeader );
                    END;*/

                    bOK := TRUE;
                END;

            122:
                BEGIN
                    recPurchInvHeader.RESET();
                    recPurchInvHeader.SETRANGE("No.", "Document No");
                    // REPORT.SAVEASPDF(406, strTempFilename, recPurchInvHeader);

                    lRecordRef.GetTable(recPurchInvHeader);
                    lTempBlob.CreateOutStream(lOutStream);
                    REPORT.SaveAs(406, '', ReportFormat::Pdf, lOutStream, lRecordRef);
                    lTempBlob.CreateInStream(lInSstream);

                    bOK := TRUE;
                END;

            114:
                BEGIN
                    recAvoir.RESET();
                    recAvoir.SETRANGE("No.", "Document No");

                    // REPORT.SAVEASPDF(50015, strTempFilename, recAvoir);

                    lRecordRef.GetTable(recAvoir);
                    lTempBlob.CreateOutStream(lOutStream);
                    REPORT.SaveAs(50015, '', ReportFormat::Pdf, lOutStream, lRecordRef);
                    lTempBlob.CreateInStream(lInSstream);

                    bOK := TRUE;
                END;

            6660:
                BEGIN
                    recBlRetour.RESET();
                    recBlRetour.SETRANGE("No.", "Document No");

                    // REPORT.SAVEASPDF(50041, strTempFilename, recBlRetour);

                    lRecordRef.GetTable(recBlRetour);
                    lTempBlob.CreateOutStream(lOutStream);
                    REPORT.SaveAs(50041, '', ReportFormat::Pdf, lOutStream, lRecordRef);
                    lTempBlob.CreateInStream(lInSstream);

                    bOK := TRUE;
                END;
        END;

        // CLEAR(pdf);
        // TempBlob.INIT();
        // TempFile.TEXTMODE(FALSE);
        // TempFile.WRITEMODE(FALSE);
        // TempFile.OPEN(strTempFilename);
        // TempFile.CREATEINSTREAM(InStr);
        // TempBlob.Blob.CREATEOUTSTREAM(OutStr);
        // COPYSTREAM(OutStr, InStr);
        // TempBlob.INSERT;
        // TempBlob.CALCFIELDS(Blob);
        // TempFile.CLOSE;
        // IF TempBlob.Blob.HASVALUE THEN BEGIN
        //     TempBlob.Blob.CREATEINSTREAM(IStream);
        //     MemoryStream := MemoryStream.MemoryStream();
        //     COPYSTREAM(MemoryStream, IStream);
        //     Bytes := MemoryStream.GetBuffer();

        //     pdf.ADDTEXT(Convert.ToBase64String(Bytes));
        // END;

        // FILE.ERASE(strTempFilename);

        AFS.CreateFile(strTempFilename, lInSstream);

        EXIT(bOK);

    end;
}

