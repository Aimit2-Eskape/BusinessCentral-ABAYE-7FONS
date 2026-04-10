pageextension 50104 "Warehouse Setup" extends "Warehouse Setup" //5775
{
    layout
    {
        addafter("Shipment Posting Policy")
        {
            field("Dossier Armoire Picking"; Rec."Dossier Armoire Picking")
            {
                ApplicationArea = All;
            }
        }
    }
}

