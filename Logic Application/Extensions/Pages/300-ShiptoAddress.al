pageextension 50030 "Ship-to Address" extends "Ship-to Address" //300
{
    layout
    {
        addafter("Code")
        {
            grid("Rows")
            {
                GridLayout = Rows;
                group(Option)
                {
                    ShowCaption = false;
                    field(Particule; Rec.Particule)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Particule field.';
                    }
                    field("Prénom Personne"; Rec."Prénom Personne")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Prénom Personne field.';
                    }
                    field("Nom Personne"; Rec."Nom Personne")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Nom Personne field.';
                    }
                }
            }
        }
        moveafter("Address 2"; County)
        moveafter("Shipment Method Code"; "Transport Sector Code")

        addafter("Phone No.")
        {
            field("GSM No."; Rec."GSM No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Phone No. field.';
            }
        }
        addafter(General)
        {
            group("NAViNégoce - EDI")
            {
                field("Customer EDI Code"; Rec."Customer EDI Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code EDI Client field.';
                }
            }
        }
    }
}

