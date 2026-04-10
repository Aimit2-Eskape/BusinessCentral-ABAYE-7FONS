report 50064 "Modif. Transporteur  sur cli"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "Shipping Agent Code", "No.", "Post Code";

            trigger OnAfterGetRecord()
            begin
                Fenetre.UPDATE(2, Customer."No.");

                //IF Customer."Shipping Agent Code" <> NewTransporteur THEN BEGIN
                Customer."Shipping Agent Service Code" := '';
                Customer."Shipping Agent Code" := NewTransporteur;
                IF NewPrestation <> '' THEN Customer.VALIDATE("Shipping Agent Service Code", NewPrestation);
                Customer.MODIFY();
                NbClientsModifiés := NbClientsModifiés + 1;

                //END;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Fin de la mise à jour => %1 client(s) modifié(s)', NbClientsModifiés);
            end;

            trigger OnPreDataItem()
            begin
                IF NewTransporteur = '' THEN
                    ERROR('Vous devez saisir un nouveau code transporteur.');

                Fenetre.OPEN('         Mise à jour des clients \\' +
                              'Nouveau code transporteut    #1########\\' +
                              'Client(s) traité(s)      #2##################\');

                Fenetre.UPDATE(1, NewTransporteur);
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
                field("Nouveau Transporteur"; NewTransporteur)
                {
                    TableRelation = "Shipping Agent";
                    ApplicationArea = All;
                }
                field("Nouvel Prestation"; NewPrestation)
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LShipService: Record "Shipping Agent Services";
                        LShipServiceForm: Page "Shipping Agent Services";
                    begin
                        CLEAR(LShipService);
                        LShipService.SETRANGE("Shipping Agent Code", NewTransporteur);
                        LShipServiceForm.SETTABLEVIEW(LShipService);
                        LShipServiceForm.LOOKUPMODE(TRUE);

                        IF LShipServiceForm.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            LShipServiceForm.GETRECORD(LShipService);
                            NewPrestation := LShipService.Code;
                        END;
                    end;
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
        NewTransporteur: Code[10];
        NewPrestation: Code[10];
        "NbClientsModifiés": Integer;
        Fenetre: Dialog;
}

