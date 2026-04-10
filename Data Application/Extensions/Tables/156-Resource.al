tableextension 50026 Resource extends Resource //156
{
    fields
    {
        field(60000; "Internal Line Type"; Option)
        {
            Caption = 'Type ligne interne';
            Description = 'ESKVN1.0';
            OptionMembers = " ",Shipment,Packing,Header,Line,RuptureBl,Frais;
        }
    }
}