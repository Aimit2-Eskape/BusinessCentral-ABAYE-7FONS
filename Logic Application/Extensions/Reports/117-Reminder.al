reportextension 50003 Reminder extends Reminder//117
{
    RDLCLayout = 'Extensions\Reports\RDLC\Reminder.rdlc';
    dataset
    {
        add(Integer)
        {
            column(ReminderCaptionESK; formaTReminderCaptionLbl())
            {
            }
        }

        addafter(DimensionLoop)
        {
            dataitem(DebutIssuedReminderLine; "Issued Reminder Line")
            {

                DataItemLink = "Reminder No." = FIELD("No.");
                DataItemLinkReference = "Issued Reminder Header";
                DataItemTableView = SORTING("Reminder No.", "Line No.")
                                        WHERE("Line Type" = CONST("Beginning Text"));


                column(DebutDesc1_IssuedReminderLine; Description)
                {
                }
                column(DebutLineNo1_IssuedReminderLine; "Line No.")
                {
                }
                trigger OnPreDataItem()
                begin
                    SetFilter("Line No.", '>=%1', EndLineNo);
                end;
            }

        }
    }

    PROCEDURE formaTReminderCaptionLbl(): Text[50];
    BEGIN
        EXIT('Relance Nø ' + "Issued Reminder Header"."No.");
    END;


}