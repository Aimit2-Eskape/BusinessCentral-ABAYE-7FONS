page 50053 "LAD Adresses"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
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
                field(Particule; Rec.Particule)
                {
                    ApplicationArea = all;
                }
                field(Nom_Personne; Rec."Nom Personne")
                {
                    ApplicationArea = all;
                }
                field(Prenom_Personne; Rec."Prénom Personne")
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
                field(Address_3; Rec.County)
                {
                    ApplicationArea = all;
                }
                field(PostCode; Rec."Post Code")
                {
                    ApplicationArea = all;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = all;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = all;
                }
                field("Phone_No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("Mobile_No."; Rec."Telex No.")
                {
                    ApplicationArea = all;
                }
                field("E-Mail"; Rec."E-Mail")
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

