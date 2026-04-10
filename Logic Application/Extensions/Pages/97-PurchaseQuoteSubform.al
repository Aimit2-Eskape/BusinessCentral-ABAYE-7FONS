pageextension 50173 "Purchase Quote Subform" extends "Purchase Quote Subform"//97 
{
    layout
    {
        modify(Quantity)
        {
            Visible = false;
        }
        addafter("Location Code")
        {
            field("Order Date"; Rec."Order Date")
            {
                ApplicationArea = Suite;
                Importance = Additional;
                ToolTip = 'Specifies the date the order was created. The order date is also used to determine the prices and discounts on the document.';
            }
        }
    }

}

