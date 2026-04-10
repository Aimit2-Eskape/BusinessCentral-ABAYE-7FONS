report 50065 "Modif. Vendeur  sur client"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; customer)
        {
            RequestFilterFields = "Salesperson Code", "No.", "Post Code";

            trigger OnAfterGetRecord()
            begin
                Fenetre.UPDATE(2, Customer."No.");
                Customer."Salesperson Code" := NewReprésentant;
                Customer.MODIFY();
                NbClientsModifiés := NbClientsModifiés + 1;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Fin de la mise à jour => %1 client(s) modifié(s)', NbClientsModifiés);
            end;

            trigger OnPreDataItem()
            begin
                IF NewReprésentant = '' THEN
                    ERROR('Vous devez saisir un nouveau code représentant.');

                Fenetre.OPEN('         Mise à jour des clients \\' +
                              'Nouveau code représentant    #1########\\' +
                              'Client traité      #2##################\');

                Fenetre.UPDATE(1, NewReprésentant);
                NbClientsModifiés := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Nouveau Vendeur"; NewReprésentant)
                {
                    TableRelation = "Salesperson/Purchaser";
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
    }

    var
        "NewReprésentant": Code[10];
        "NbClientsModifiés": Integer;
        Fenetre: Dialog;
}

