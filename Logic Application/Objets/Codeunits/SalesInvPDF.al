codeunit 50051 "Sales Inv.-PDF"
{
    Permissions = TableData "Sales Invoice Header" = rimd;
    TableNo = "Sales Invoice Header";

    trigger OnRun()
    begin
        SalesInvHeader.COPY(Rec);
        Code;
        Rec := SalesInvHeader;
    end;

    var
        SalesInvHeader: Record "Sales Invoice Header";
        ServerSaveAsPdfFailedErr: Label 'An unexpected error occurred. Try the operation again or contact your system administrator.';
        ServerSaveAsPdfAbortedErr: Label 'You must select a sales invoice.';
        AttachmentFileNameCap: Label '%1 - %2 %3.pdf', Comment = '%1 = Company Name. %2 = Document Type %3 = Invoice No.';
        PostingDate: Date;
        // PathHelper: DotNet Path;
        // [RunOnClient]
        // DirectoryHelper: DotNet Directory;
        AFS: Codeunit AfsMgt;


    local procedure "Code"()
    begin
        IF SalesInvHeader.FINDFIRST() THEN
            REPEAT
                SaveDocumentReport(SalesInvHeader); // cf Codeunit 452 Report Distribution Management
                SalesInvHeader.GET(SalesInvHeader."No.");
                SalesInvHeader."Date PDF Print" := WORKDATE();
                SalesInvHeader.MODIFY();
            UNTIL SalesInvHeader.NEXT() = 0;
    end;

    local procedure GetAttachmentFileName(DocumentNo: Code[20]; DocumentType: Text): Text
    var
        FileMgt: Codeunit "File Management";
        lDocumentNo: Text;
    begin
        //EXIT(STRSUBSTNO(AttachmentFileNameCap,FileMgt.StripNotsupportChrInFileName(COMPANYNAME),DocumentType,DocumentNo));
        //EXIT(STRSUBSTNO(AttachmentFileNameCap,FORMAT(SalesInvHeader."Posting Date",0,'<Closing><Year4><Month,2><Day,2>'),DocumentType,DocumentNo));
        lDocumentNo := FORMAT(DocumentNo);
        Token(lDocumentNo, '-'); // FV-1600XXXX => 1600XXXX
        EXIT(STRSUBSTNO('%1.pdf', lDocumentNo)); // => 1600XXXX.pdf
    end;

    local procedure SaveDocumentReport(SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        ReportSelections: Record "Report Selections";
        ReportID: Integer;
    begin
        ReportSelections.SETRANGE(Usage, ReportSelections.Usage::"S.Invoice");
        ReportSelections.FINDFIRST();
        ReportID := ReportSelections."Report ID";

        IF SalesInvoiceHeader."Nature Commande" = SalesInvoiceHeader."Nature Commande"::"V.P.C." THEN
            ReportID := 50006;

        SendSalesInvoiceReport(SalesInvoiceHeader, ReportID);
    end;

    local procedure SendSalesInvoiceReport(SalesInvHeader: Record "Sales Invoice Header"; ReportID: Integer)
    var
        SalesHeader: Record "Sales Header";
        FileManagement: Codeunit "File Management";
        ServerAttachmentFilePath: Text;
        DocumentType: Text;
        SalesSetup: Record "Sales & Receivables Setup";
        lRecordRef: RecordRef;
        lTempBlob: codeunit "Temp Blob";
        lInSstream: InStream;
        lOutStream: OutStream;
    begin
        // ServerAttachmentFilePath := FileManagement.ServerTempFileName('pdf');

        SalesInvHeader.SETRECFILTER;

        //GB Le 30-06-2016 : Pour le besoin d'être appelé par file project
        // On retire la gestion DotNet de copie de fichier et on fait un SAVEASPDF direct
        SalesSetup.GET();
        SalesSetup.TESTFIELD("Sales Inv. PDF Folder Path");
        // IF NOT REPORT.SAVEASPDF(ReportID, SalesSetup."Sales Inv. PDF Folder Path" + '\' + GetAttachmentFileName(SalesInvHeader."No.", DocumentType), SalesInvHeader) THEN;

        lRecordRef.GetTable(SalesInvHeader);
        lTempBlob.CreateOutStream(lOutStream);
        REPORT.SaveAs(ReportID, '', ReportFormat::Pdf, lOutStream, lRecordRef);
        lTempBlob.CreateInStream(lInSstream);

        AFS.CreateFile(SalesSetup."Sales Inv. PDF Folder Path" + '\' + GetAttachmentFileName(SalesInvHeader."No.", DocumentType), lInSstream);

        //IF NOT REPORT.SAVEASPDF(ReportID,ServerAttachmentFilePath,SalesInvHeader) THEN;
        //ERROR(ServerSaveAsPdfFailedErr);

        //IF NOT EXISTS(ServerAttachmentFilePath) THEN;
        //ERROR(ServerSaveAsPdfAbortedErr);

        //DocumentType := FORMAT(SalesHeader."Document Type"::Invoice);
        //SendAttachment("No.","Bill-to Customer No.","Bill-to Name",ServerAttachmentFilePath,DocumentType)

        //FIN GB Le 30-06-2016


    end;

    local procedure SendAttachment(DocumentNo: Code[20]; BillToCustomerNo: Code[20]; BillToName: Text; AttachmentFilePath: Text; DocumentType: Text)
    var
        FileManagement: Codeunit "File Management";
        AttachmentFileName: Text;
        ToAddress: Text;
        EmailSubject: Text;
    begin
        AttachmentFileName := GetAttachmentFileName(DocumentNo, DocumentType);

        SaveAsPdfOnClient(AttachmentFilePath, AttachmentFileName);
    end;

    local procedure SaveAsPdfOnClient(ServerPdfFilePath: Text; AttachmentFilename: Text)
    var
        FileManagement: Codeunit "File Management";
        SalesSetup: Record "Sales & Receivables Setup";
        lFilename: Text[1024];
    begin
        SalesSetup.GET();
        SalesSetup.TESTFIELD("Sales Inv. PDF Folder Path");

        // création du dossier si inexistant
        ValidatePath(GetDirectoryName(SalesSetup."Sales Inv. PDF Folder Path" + '\' + AttachmentFilename));

        // FileManagement.DownloadToFile(ServerPdfFilePath, SalesSetup."Sales Inv. PDF Folder Path" + '\' + AttachmentFilename);
        // FileManagement.DeleteServerFile(ServerPdfFilePath);
    end;

    procedure GetDirectoryName(FileName: Text): Text
    begin
        IF FileName = '' THEN
            EXIT(FileName);

        FileName := DELCHR(FileName, '<');
        // EXIT(PathHelper.GetDirectoryName(FileName));
        exit(AFS.GetParentPath(FileName));
    end;

    local procedure ValidatePath(FilePath: Text)
    begin
        IF FilePath = '' THEN
            EXIT;

        // IF DirectoryHelper.Exists(FilePath) THEN
        IF AFS.DirectoryExistsInAzure(FilePath) THEN
            EXIT;

        // DirectoryHelper.CreateDirectory(FilePath)
        AFS.CreateDirectory(FilePath);
    end;

    local procedure Token(var pText: Text[1024]; pSeparator: Text[1]) Token: Text[1024]
    var
        Pos: Integer;
    begin
        Pos := STRPOS(pText, pSeparator);
        IF Pos > 0 THEN BEGIN
            Token := COPYSTR(pText, 1, Pos - 1);
            IF Pos + 1 <= STRLEN(pText) THEN
                pText := COPYSTR(pText, Pos + 1)
            ELSE
                pText := '';
        END ELSE BEGIN
            Token := pText;
            pText := '';
        END;
    end;
}

