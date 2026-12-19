; Inno Setup script for AutoStart by.Maks4xe
[Setup]
AppId={{A4F5C92B-4A4E-4C8A-8E52-8B1A0D4D4A21}
AppName=AutoStart by.Maks4xe
AppVersion=0.1.0
AppPublisher=Maks4xe
DefaultDirName={autopf}\AutoStart by.Maks4xe
DefaultGroupName=AutoStart by.Maks4xe
OutputDir=installer_output
OutputBaseFilename=AutoStart_by_Maks4xe_Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64

[Files]
Source: "dist\AutoStart by.Maks4xe\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\AutoStart by.Maks4xe"; Filename: "{app}\AutoStart by.Maks4xe.exe"
Name: "{autodesktop}\AutoStart by.Maks4xe"; Filename: "{app}\AutoStart by.Maks4xe.exe"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Создать ярлык на рабочем столе"; GroupDescription: "Дополнительные значки:"
