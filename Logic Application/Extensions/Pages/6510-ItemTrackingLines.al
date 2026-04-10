pageextension 50127 "Item Tracking Lines" extends "Item Tracking Lines"//6510 
{
    trigger OnOpenPage()
    begin
        if CurrentRunMode = CurrentRunMode::Reclass then
            NewExpirationDateVisible := true;
        "NewExpirationDateEditable" := TRUE;
    end;

}

