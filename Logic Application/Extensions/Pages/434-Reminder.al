pageextension 50039 Reminder extends Reminder //434
{
    layout
    {
        addafter("Address 2")
        {
            field(County; Rec.County)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the County field.';
            }
        }
    }
}

