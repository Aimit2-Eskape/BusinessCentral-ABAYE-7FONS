codeunit 50010 AfsMgt
{
    var
        gExternalFileStorage: Codeunit "External File Storage";
        gInitDone: Boolean;

    procedure Init()
    var
        TempDefaultFileAccount: Record "File Account" temporary;
        FileScenario: Codeunit "File Scenario";
    begin
        if gInitDone then
            exit;
        IF Not FileScenario.GetDefaultFileAccount(TempDefaultFileAccount) then
            Error('Aucun compte de stockage de fichiers externes disponible.');
        // Initialiser External File Storage avec le compte par défaut
        gExternalFileStorage.Initialize(TempDefaultFileAccount);
        gInitDone := true;
    end;


    procedure GetFile(Path: Text; iStream: InStream)
    begin
        Init();
        gExternalFileStorage.GetFile(Path, iStream);
    end;

    procedure FileExistsInAzure(Path: Text): Boolean
    begin
        Init();
        if gExternalFileStorage.FileExists(Path) then
            exit(true)
        else
            exit(false);
    end;

    procedure CreateFile(pfilepath: Text; InStream: InStream)
    begin
        Init();
        // Créer le fichier dans le stockage externe
        if not gExternalFileStorage.CreateFile(pfilepath, InStream) then
            Error('Erreur lors de l''écriture du fichier %1 dans le stockage externe.', pfilepath);
    end;

    procedure DirectoryExists(RecPTransporteur: Record "Shipping Agent")
    begin
        Init();
        if not gExternalFileStorage.DirectoryExists(RecPTransporteur."Label Folder") then
            error('Transporteur %1 : Répertoire %2 inexistant', RecPTransporteur.Name, RecPTransporteur."Label Folder");
    end;

    procedure ListFiles(Path: Text): List of [Text]
    var
        TempFileAccountContent: Record "File Account Content" temporary;
        FilePaginationData: Codeunit "File Pagination Data";
        FileNames: List of [Text];
    begin
        Init();

        gExternalFileStorage.ListFiles(Path, FilePaginationData, TempFileAccountContent);

        // Remplir la liste avec les noms de fichiers
        Clear(FileNames);
        if TempFileAccountContent.FindSet() then
            repeat
                FileNames.Add(TempFileAccountContent.Name);
            until TempFileAccountContent.Next() = 0;
        exit(FileNames);
    end;

    procedure DeleteFile(SourcePath: Text)
    begin
        Init();
        gExternalFileStorage.DeleteFile(SourcePath);
    end;

    procedure CreateDirectory(SourcePath: Text)
    begin
        Init();
        // Créer le répertoire dans le stockage externe
        if not gExternalFileStorage.CreateDirectory(SourcePath) then
            Error('Erreur lors de répertoire %1 dans le stockage externe.', SourcePath);
    end;


    procedure DirectoryExistsInAzure(SourcePath: Text): Boolean
    begin
        Init();
        exit(gExternalFileStorage.DirectoryExists(SourcePath));
    end;

    procedure GetParentPath(SourcePath: Text): Text
    begin
        Init();
        exit(gExternalFileStorage.GetParentPath(SourcePath));
    end;

    procedure CopyFile(SourcePath: Text; TargetPath: Text): Boolean
    begin
        Init();
        exit(gExternalFileStorage.CopyFile(SourcePath, TargetPath));
    end;

    procedure ListDirectories(SourcePath: Text): List of [Text]
    var
        FilePaginationData: Codeunit "File Pagination Data";
        TempFileAccountContent: Record "File Account Content" temporary;
        DirectoryNames: List of [Text];
    begin
        Init();
        gExternalFileStorage.ListDirectories(SourcePath, FilePaginationData, TempFileAccountContent);

        // Remplir la liste avec les noms de fichiers
        if TempFileAccountContent.FindSet() then
            repeat
                DirectoryNames.Add(TempFileAccountContent.Name);
            until TempFileAccountContent.Next() = 0;
        exit(DirectoryNames);
    end;
}
