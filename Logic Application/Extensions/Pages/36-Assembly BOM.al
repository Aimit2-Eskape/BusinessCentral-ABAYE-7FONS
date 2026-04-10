pageextension 50012 "Assembly BOM" extends "Assembly BOM" //36
{
    layout
    {
        addafter("No.")
        {
            field("Parent Variant Code"; Rec."Parent Variant Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Variant Code field.';
            }
        }
        // addlast(factboxes)
        // {
        //     part("Item Availability FactBox"; "Item Availability FactBox")
        //     {
        //         ApplicationArea = All;
        //         Caption = 'Disponibilité composant';
        //         SubPageLink = "No." = field("No.");
        //     }
        // }
    }
}