pageextension 50000 "Company Information" extends "Company Information" //1
{
    layout
    {
        addafter(Picture)
        {
            field(PictureNotVPC; Rec.PictureNotVPC)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Picture Not VPC field.';
            }
            field("CNUF Code"; Rec."CNUF Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Code CNUF field.';
            }
        }
        addafter(CISD)
        {
            field("Intracom PArtyID"; Rec."Intracom PArtyID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Intracom PArtyID field.';
            }
        }
        addafter("System Indicator")
        {
            group(EDI)
            {
                Caption = 'EDI';
                field("Company EDI Code"; Rec."Company EDI Code")
                {
                    ToolTip = 'Specifies the value of the Code EDI Société field.';
                    ApplicationArea = All;

                }
                field("Import EDI Folder"; Rec."Import EDI Folder")
                {
                    ToolTip = 'Specifies the value of the Répertoire Import EDI field.';
                    ApplicationArea = All;

                }
                field("Export EDI Folder"; Rec."Export EDI Folder")
                {
                    ToolTip = 'Specifies the value of the Répertoire Export EDI field.';
                    ApplicationArea = All;

                }
                field("Default Cust EDI Code"; Rec."Default Cust EDI Code")
                {
                    ToolTip = 'Specifies the value of the Code client EDI si non trouvé field.';
                    ApplicationArea = All;

                }
            }
        }
    }
}