xmlport 50010 ImportGestionTransport
{
    Direction = Import;
    FieldDelimiter = 'None';
    FieldSeparator = ';';
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement(Integer; Integer)
            {
                AutoSave = false;
                XmlName = 'integer';
                textelement(_Type)
                {
                }
                textelement(_CodeSecteur)
                {
                }
                textelement(_CodePrestation)
                {
                }
                textelement(_PoidsMaxi)
                {
                }

                trigger OnBeforeInsertRecord()
                var
                    LInteger: Integer;
                    LDecimal: Decimal;
                    LIdentifiant: Record "Item Identifier";
                    LItemUOM: Record "Item Unit of Measure";
                    LTrack: Record "Item Tracking Code";
                begin

                    GestionTrsp.VALIDATE("Shipping Agent Code", CodeTransporteur);
                    GestionTrsp.VALIDATE("Shipping Agent Services Code", _CodePrestation);
                    CASE _Type OF
                        'TOUS':
                            GestionTrsp.VALIDATE(Type, GestionTrsp.Type::"All Customers");
                        'SECTEUR':
                            GestionTrsp.VALIDATE(Type, GestionTrsp.Type::"Transport Sector Code");
                    END;

                    GestionTrsp.Code := _CodeSecteur;
                    EVALUATE(GestionTrsp."Max Weight", _PoidsMaxi);

                    GestionTrsp.VALIDATE("Transport Type", GestionTrsp."Transport Type"::Ressource);
                    GestionTrsp.VALIDATE("Transport Code", 'FDPORT');
                    GestionTrsp.VALIDATE("Unit Price", 6.5);
                    GestionTrsp.VALIDATE("Unit Cost", 6.5);
                    GestionTrsp.INSERT;

                    /*
                    GestionTrsp."Shipping Type"
                    GestionTrsp."Shipping Code"
                    GestionTrsp."Unit Price"
                    GestionTrsp."Unit Cost"
                    */

                end;
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Transporteur; CodeTransporteur)
                {
                    TableRelation = "Shipping Agent";
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    trigger OnPreXmlPort()
    begin
        IF CodeTransporteur = '' THEN
            ERROR('Code Transporteur Obligatoire !');

        IF CONFIRM('Suppression des anciennes ligne de ce transporteur ?') THEN BEGIN
            GestionTrsp.SETRANGE("Shipping Agent Code", CodeTransporteur);
            GestionTrsp.DELETEALL();
        END;
    end;

    var
        GestionTrsp: Record "Shipping Agent Services Line";
        CodeTransporteur: Code[20];
}

