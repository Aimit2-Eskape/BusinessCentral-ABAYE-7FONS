tableextension 50173 "Posted Invt. Put-away Line" extends "Posted Invt. Put-away Line" //7341
{
    procedure ShowRegisteredActivityDoc()
    var
        RegisteredWhseActivHeader: Record "Registered Whse. Activity Hdr.";
        RegisteredPutAwayCard: Page "Registered Put-away";
    begin
        RegisteredWhseActivHeader.SETRANGE("No.", "No.");
        RegisteredPutAwayCard.SETTABLEVIEW(RegisteredWhseActivHeader);
        RegisteredPutAwayCard.RUNMODAL;
    end;

    procedure ShowWhseEntries(RegisterDate: Date)
    var
        WhseEntry: Record "Warehouse Entry";
        WhseEntries: Page "Warehouse Entries";
    begin
        WhseEntry.SETCURRENTKEY("Reference No.", "Registering Date");
        WhseEntry.SETRANGE("Reference No.", "No.");
        WhseEntry.SETRANGE("Registering Date", RegisterDate);
        WhseEntry.SETRANGE("Reference Document", WhseEntry."Reference Document"::"Put-away");
        WhseEntries.SETTABLEVIEW(WhseEntry);
        WhseEntries.RUNMODAL;
    end;
}

