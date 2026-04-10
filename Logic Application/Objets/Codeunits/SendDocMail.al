codeunit 50030 "Send Doc Mail"
{
    trigger OnRun()
    begin
    end;

    procedure SendMailInvoice(InvoiceNo: Code[20]; MailFrom: Text[80]; MailTo: Text[1024]; MailCC: Text[1024]; MailSubject: Text[1024])
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit "Email";

        Mail: Codeunit Mail;

        Tofile: Text[250];
        FileName: Text[250];
        RecInvoice: Record "Sales Invoice Header";
        ReportSelection: Record "Report Selections";
        ReportToUse: Integer;
        lTempBlob: codeunit "Temp Blob";
        lInSstream: InStream;
        lOutStream: OutStream;
        lRecordRef: RecordRef;

        TxtTOMailList: List of [Text];
        TxtCCMailList: List of [Text];
        TxtBCCMailList: List of [Text];
    begin
        TxtTOMailList.Add(MailTo);
        TxtCCMailList.Add(MailCC);

        //GB Le 03-08-2017 => FE20170512
        CLEAR(RecInvoice);
        IF RecInvoice.GET(InvoiceNo) THEN BEGIN
            RecInvoice.SETRECFILTER;

            ReportSelection.SETRANGE(Usage, ReportSelection.Usage::"S.Invoice");
            ReportSelection.SETFILTER("Report ID", '<>0');
            ReportSelection.FINDFIRST();
            IF RecInvoice."Nature Commande" = RecInvoice."Nature Commande"::"V.P.C." THEN
                ReportToUse := 50006
            ELSE
                ReportToUse := ReportSelection."Report ID";

            FileName := 'FACTURE ' + RecInvoice."No." + '.pdf';

            // IF REPORT.SAVEASPDF(ReportToUse, FileName, RecInvoice) THEN BEGIN

            lRecordRef.GetTable(RecInvoice);
            lTempBlob.CreateOutStream(lOutStream);
            if REPORT.SaveAs(ReportToUse, '', ReportFormat::Pdf, lOutStream, lRecordRef) then begin
                lTempBlob.CreateInStream(lInSstream);
                // Tofile := DownloadToClientFileName(FileName, Tofile);
                // Mail.NewMessage(MailTo, MailCC, MailSubject, '', Tofile, TRUE);
                EmailMessage.Create(TxtTOMailList, MailSubject, '', false, TxtCCMailList, TxtBCCMailList);
                EmailMessage.AddAttachment(FileName, 'PDF', lInSstream);
                Email.Send(EmailMessage);
            end
            ELSE
                ERROR('Erreur à la création du document PDF');
        END;
        //FIN GB
    end;

    //TODO
    // procedure DownloadToClientFileName(ServerFileName: Text[250]; ToFile: Text[250]): Text[250]
    // var
    //     ClientFileName: Text[250];
    //     objScript: Automation;
    //     CR: Text[1];
    // begin
    //     //GB Le 03-08-2017 => FE20170512
    //     ClientFileName := ToFile;
    //     IF NOT DOWNLOAD(ServerFileName, '', '<TEMP>', '', ClientFileName) THEN
    //         EXIT('');
    //     IF CREATE(objScript, TRUE, TRUE) THEN BEGIN
    //         CR := ' ';
    //         CR[1] := 13;
    //         objScript.Language := 'VBScript';
    //         objScript.AddCode(
    //         'function RenameTempFile(fromFile, toFile)' + CR +
    //         'set fso = createobject("Scripting.FileSystemObject")' + CR +
    //         'set x = createobject("Scriptlet.TypeLib")' + CR +
    //         'path = fso.getparentfoldername(fromFile)' + CR +
    //         'toPath = path+"\"+left(x.GUID,38)' + CR +
    //         'fso.CreateFolder toPath' + CR +
    //         'fso.MoveFile fromFile, toPath+"\"+toFile' + CR +
    //         'RenameTempFile = toPath' + CR +
    //         'end function');
    //         ClientFileName := objScript.Eval('RenameTempFile("' + ClientFileName + '","' + ToFile + '")');
    //         ClientFileName := ClientFileName + '\' + ToFile;
    //     END;
    //     EXIT(ClientFileName);
    //     //FIN GB
    // end;
}

