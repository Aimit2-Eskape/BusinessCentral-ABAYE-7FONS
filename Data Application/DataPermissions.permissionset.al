namespace PermissionsSet;

permissionset 50000 DataPermissions
{
    Assignable = true;
    Permissions = tabledata Broulliard=RIMD,
        tabledata "Customer Duplicate"=RIMD,
        tabledata "EDI Error__"=RIMD,
        tabledata "EDI Orders Adress___"=RIMD,
        tabledata "EDI Orders Line___"=RIMD,
        tabledata "EDI Ordes Header__"=RIMD,
        tabledata "Entete import"=RIMD,
        tabledata "Export Armoire picking"=RIMD,
        tabledata "LAD Import Données"=RIMD,
        tabledata "Ligne import"=RIMD,
        tabledata "Lot VPC"=RIMD,
        tabledata "Packing List EDI"=RIMD,
        tabledata "PARAM IMPORT"=RIMD,
        tabledata ParametreTVAIntracom=RIMD,
        tabledata "Shipement Packaging"=RIMD,
        tabledata "Web Import Données"=RIMD,
        table Broulliard=X,
        table "Customer Duplicate"=X,
        table "EDI Error__"=X,
        table "EDI Orders Adress___"=X,
        table "EDI Orders Line___"=X,
        table "EDI Ordes Header__"=X,
        table "Entete import"=X,
        table "Export Armoire picking"=X,
        table "LAD Import Données"=X,
        table "Ligne import"=X,
        table "Lot VPC"=X,
        table "Packing List EDI"=X,
        table "PARAM IMPORT"=X,
        table ParametreTVAIntracom=X,
        table "Shipement Packaging"=X,
        table "Web Import Données"=X;
}