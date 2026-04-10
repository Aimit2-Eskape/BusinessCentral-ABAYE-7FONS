page 50051 "LAD CodePostaux"
{
    PageType = List;
    SourceTable = 225;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Code;Rec.Code)
                {
                    ApplicationArea =all;
                }
                field(City;Rec.City)
                {
                    ApplicationArea =all;
                }
                field("Country/Region Code";Rec."Country/Region Code")
                {
                    ApplicationArea =all;
                }
            }
        }
    }

    actions
    {
    }
}

