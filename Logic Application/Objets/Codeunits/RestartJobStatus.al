codeunit 50026 "Restart Job Status"
{
    trigger OnRun()
    var
        ChangeJob: Boolean;
    begin
        ChangeJob := ChangeJobStatus();

        IF GUIALLOWED THEN BEGIN
            IF ChangeJob THEN
                MESSAGE('Jobs Status Changed!')
            ELSE
                MESSAGE('Nothing Changed!');
        END;
    end;

    local procedure ChangeJobStatus() JobStatusChanged: Boolean
    var
        JobEntry: Record "Job Queue Entry";
        JobLog: Record "Job Queue Log Entry";
        MustRestart: Boolean;
    begin
        //"Restart Job" IF in errorin processfinished state
        JobStatusChanged := FALSE;

        JobEntry.RESET();
        //JobEntry.SETRANGE(Scheduled, TRUE);
        JobEntry.SETFILTER(Status, '%1|%2', JobEntry.Status::"In Process", JobEntry.Status::Error);

        IF JobEntry.FINDSET() then
            REPEAT
                CASE JobEntry.Status OF
                    //*** STATE: IN PROCESS
                    JobEntry.Status::"In Process":
                        BEGIN
                            GetLastLog(JobLog, JobEntry);

                            //Check Duration Process Max
                            IF JobEntry."Duration Process Max" > 0 THEN
                                IF JobLog."Start Date/Time" <> 0DT THEN BEGIN
                                    IF (CURRENTDATETIME - JobLog."Start Date/Time") > JobEntry."Duration Process Max" THEN BEGIN //CHECK MAX DURATION TIME
                                        SendMailError(JobLog, JobEntry, TRUE);
                                        JobEntry.Restart();
                                        //JobEntry.Status := JobEntry.Status::Ready; // –> SET STATUS TO READY
                                        //JobEntry.MODIFY(FALSE);
                                        JobStatusChanged := TRUE;
                                    END
                                END
                        END;

                    //*** STATE: ERROR OR FINISHED
                    JobEntry.Status::Error, JobEntry.Status::Finished: //IF "ERROR" OR "FINISHED"
                        BEGIN
                            // on récupére la dernier log pour ce job
                            GetLastLog(JobLog, JobEntry);

                            // restart planifié ?
                            MustRestart := FALSE;
                            IF JobEntry."Restart Enabled" THEN
                                IF (JobEntry."Restart Filter" = '') OR (STRPOS(JobLog."Error Message", JobEntry."Restart Filter") > 0) THEN
                                    MustRestart := TRUE;

                            // envoi du mail
                            SendMailError(JobLog, JobEntry, MustRestart);
                            IF MustRestart THEN BEGIN
                                // restart
                                JobEntry.Restart();
                                JobStatusChanged := TRUE;
                            END;
                        END;
                END; //END CASE

                COMMIT();
            UNTIL JobEntry.NEXT() = 0;

        EXIT(JobStatusChanged);
    end;

    local procedure SendMailError(pJobLog: Record "Job Queue Log Entry"; pJobEntry: Record "Job Queue Entry"; Restart: Boolean)
    var
        // SMTP: Codeunit 400;
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit "Email";

        Company: Record "Company Information";
        SenderName: Text[50];
        SenderAddress: Text[50];
        Sujet: Text[50];
        Body: Text[1024];
    begin
        // envoi email planifié ?
        IF pJobEntry."Send Error Email" = '' THEN EXIT;
        // déjà envoyé ?
        // IF pJobLog."Error Message 4" <> '' THEN EXIT;
        IF pJobLog."Error Message" <> '' THEN EXIT;

        // expéditeur
        Company.GET();
        Company.TESTFIELD("E-Mail");
        SenderName := 'NAV ' + Company.Name;
        SenderAddress := Company."E-Mail";
        // sujet / body
        Sujet := 'Job Queue en erreur';
        Body := 'Une tâche planifiée Dynamics Nav est en erreur.<br><br>';
        Body += 'Objet : ' + FORMAT(pJobEntry."Object Type to Run") + ' ' + FORMAT(pJobEntry."Object ID to Run") + '<br>';
        Body += 'Description : ' + pJobEntry.Description + '<br><br>';
        Body += 'Erreur : ' + pJobLog."Error Message" + '<br><br>';
        IF Restart THEN
            Body += 'Remarque : un restart automatique a été planifié.<br>';

        // envoi du mail
        EmailMessage.Create(pJobEntry."Send Error Email", Sujet, Body, TRUE);
        Email.Send(EmailMessage);
        // SMTP.Send;

        // on flag le log comme envoyé ...
        // pJobLog."Error Message 4" := ' [MAIL ' + FORMAT(CURRENTDATETIME) + ']';
        pJobLog."Error Message" := ' [MAIL ' + FORMAT(CURRENTDATETIME) + ']';
        pJobLog.MODIFY();
    end;

    local procedure GetLastLog(var JobQueueLog: Record "Job Queue Log Entry"; pJobEntry: Record "Job Queue Entry")
    begin
        JobQueueLog.RESET();
        JobQueueLog.SETRANGE("Object Type to Run", pJobEntry."Object Type to Run"); //Check Run.Time
        JobQueueLog.SETRANGE("Object ID to Run", pJobEntry."Object ID to Run");
        IF JobQueueLog.FINDLAST() then;
    end;
}

