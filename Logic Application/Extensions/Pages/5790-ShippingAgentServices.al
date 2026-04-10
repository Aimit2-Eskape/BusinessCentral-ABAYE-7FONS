pageextension 50105 "Shipping Agent Services" extends "Shipping Agent Services" //5790
{
    layout
    {
        addafter(CustomizedCalendar)
        {
            field("N° Téléphone Obligatoire"; Rec."N° Téléphone Obligatoire")
            {
                ApplicationArea = All;
            }
            field("N° Portable Obligatoire"; Rec."N° Portable Obligatoire")
            {
                ApplicationArea = All;
            }
            field("Code PRESTASHOP"; Rec."Code PRESTASHOP")
            {
                ApplicationArea = All;
            }
        }
    }
}

