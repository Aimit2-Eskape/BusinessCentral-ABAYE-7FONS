tableextension 50191 "Comment Line" extends "Comment Line" //97
{
    fields
    {
        modify("No.")
        {
            TableRelation = if ("Table Name" = const("G/L Account")) "G/L Account"
            else if ("Table Name" = const(Customer)) Customer
            else if ("Table Name" = const(Vendor)) Vendor
            else if ("Table Name" = const(Item)) Item
            else if ("Table Name" = const(Resource)) Resource
            else if ("Table Name" = const(Job)) Job
            else if ("Table Name" = const("Resource Group")) "Resource Group"
            else if ("Table Name" = const("Bank Account")) "Bank Account"
            else if ("Table Name" = const(Campaign)) Campaign
            else if ("Table Name" = const("Fixed Asset")) "Fixed Asset"
            else if ("Table Name" = const(Insurance)) Insurance
            else if ("Table Name" = const("IC Partner")) "IC Partner"
            else if ("Table Name" = const(Centrale)) "VN Generals Parameters".Code where(Type = const('CLI_CENTRAL'));
        }

        field(99999; "Old Comment"; Text[80])
        {
            Description = 'AD Le 06-01-2016 => 7FONS';
            Caption = 'Old Comment';
        }
    }
    keys
    {
        key(FKey1; "Table Name", "No.", Date)
        {
        }
    }
}

