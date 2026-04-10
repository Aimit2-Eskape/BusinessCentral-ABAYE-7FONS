tableextension 50000 "Shipping Label" extends "Shipping Label" //60012
{


    fields
    {
        field(50100; "External Document No."; Code[20])
        {
            Caption = 'External Document No.';
            Description = 'AD Le 24-01-2011';
        }
        field(50107; "Document No."; Code[20])
        {
            Caption = 'N° document';
            Description = 'ANI le 19-04-2016 : FE20160316 => N° de FVT édition de l''étiquette';
        }
        field(50108; "Document Type"; Option)
        {
            Caption = 'Document Type';
            Description = 'ANI le 19-04-2016 : FE20160316 => N° de FVT édition de l''étiquette';
            OptionCaption = ' ,Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = " ",Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
    }

}

