report 50023 "MAJ  N° portable client"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer;Customer)
        {
            DataItemTableView = WHERE("Customer Price Group"=CONST('VPC'),
                                      "Country/Region Code"=CONST('FR'),
                                      "GSM No."=FILTER(''),
                                      "Phone No."=FILTER(<>''));
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                IF COPYSTR("Phone No.",1,2) IN ['06','07'] THEN
                  BEGIN
                   VALIDATE("GSM No.", "Phone No.");
                   VALIDATE("Phone No." ,'');
                   MODIFY;
                   Int := Int+1;
                  END;
            end;

            trigger OnPostDataItem()
            begin
                 MESSAGE('%1 clients mis a jours',Int);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
         IF NOT CONFIRM ('lancer la mis a jours des portables client?') THEN CurrReport.QUIT;
    end;

    var
        Int: Integer;
}

