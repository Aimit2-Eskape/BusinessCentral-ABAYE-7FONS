pageextension 50106 "Source Documents" extends "Source Documents" //5793
{
    layout
    {
        addafter("Destination No.")
        {
            field("Nom Destinataire"; Rec.GetDestinationName())
            {
                ApplicationArea = all;
                Caption = 'Nom Destinataire';
            }
        }
    }
}

