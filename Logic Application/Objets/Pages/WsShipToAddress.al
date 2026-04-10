page 50076 WsShipToAddress
{
    PageType = List;
    SourceTable = "Ship-to Address";
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;
                }
                field(Code; Rec.Code)
                {
                    ApplicationArea = all;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
                field("Name 2"; Rec."Name 2")
                {
                    ApplicationArea = all;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = all;
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = all;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = all;
                }
                field("Nom Personne"; Rec."Nom Personne")
                {
                    ApplicationArea = all;
                }
                field("Prénom Personne"; Rec."Prénom Personne")
                {
                    ApplicationArea = all;
                }
                field(Particule; Rec.Particule)
                {
                    ApplicationArea = all;
                }
                field("GSM No."; Rec."GSM No.")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

