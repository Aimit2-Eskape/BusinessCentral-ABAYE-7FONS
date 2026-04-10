report 50063 "Modif. Transporteur  sur Ship"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Ship-to Address"; "Ship-to Address")
        {
            RequestFilterFields = "Customer No.", "Post Code", "Shipping Agent Code", "Shipping Agent Service Code";

            trigger OnAfterGetRecord()
            begin
                Fenetre.UPDATE(2, "Ship-to Address"."Customer No." + '-' + "Ship-to Address".Code);

                //IF "Ship-to Address"."Shipping Agent Code" <> NewTransporteur THEN BEGIN
                "Ship-to Address"."Shipping Agent Service Code" := '';
                "Ship-to Address"."Shipping Agent Code" := NewTransporteur;
                IF NewPrestation <> '' THEN "Ship-to Address".VALIDATE("Shipping Agent Service Code", NewPrestation);
                "Ship-to Address".MODIFY();
                NbClientsModifiés := NbClientsModifiés + 1;

                //END;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Fin de la mise à jour => %1 adresse(s) modifiée(s)', NbClientsModifiés);
            end;

            trigger OnPreDataItem()
            begin
                IF NewTransporteur = '' THEN
                    ERROR('Vous devez saisir un nouveau code transporteur.');

                Fenetre.OPEN('         Mise à jour des Adresse de livraison \\' +
                              'Nouveau code transporteut    #1########\\' +
                              'Adresse(s) traitée(s)      #2##################\');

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

