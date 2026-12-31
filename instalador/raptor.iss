; Raptor Studio - instalador de Windows (Inno Setup 6)
; Las rutas las pasa GitHub Actions por linea de comandos (/D...).
#ifndef ExePath
  #define ExePath "DragonStudio.exe"
#endif
#ifndef IconPath
  #define IconPath "raptor.ico"
#endif
#ifndef LicenseFile
  #define LicenseFile "Aviso-Raptor-Studio.txt"
#endif
#ifndef GplLicense
  #define GplLicense "LICENSE"
#endif
#ifndef ThirdParty
  #define ThirdParty "THIRD-PARTY-NOTICES.txt"
#endif
#ifndef Aviso
  #define Aviso "Aviso-Raptor-Studio.txt"
#endif
#ifndef OutDir
  #define OutDir "Output"
#endif

[Setup]
AppId={{B7D2A1E4-9C3F-4A6B-8D2E-5F1A9C7B6E04}
AppName=Raptor Studio
AppVersion=1.0.0
AppVerName=Raptor Studio 1.0
AppPublisher=Raptor Studio
AppPublisherURL=https://github.com/carlosmusiccruz88-prog/my-daw
AppSupportURL=https://github.com/carlosmusiccruz88-prog/my-daw/issues
AppUpdatesURL=https://github.com/carlosmusiccruz88-prog/my-daw
DefaultDirName={autopf}\RaptorStudio
DefaultGroupName=Raptor Studio
DisableProgramGroupPage=yes
LicenseFile="{#LicenseFile}"
OutputDir="{#OutDir}"
OutputBaseFilename=RaptorStudio-Instalador-v1.0
SetupIconFile="{#IconPath}"
UninstallDisplayIcon={app}\DragonStudio.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Crear acceso directo en el Escritorio"; GroupDescription: "Accesos directos:"; Flags: checkedonce

[Files]
Source: "{#ExePath}"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Aviso}"; DestDir: "{app}"; DestName: "Aviso-Raptor-Studio.txt"
Source: "{#GplLicense}"; DestDir: "{app}"; DestName: "LICENSE.txt"
Source: "{#ThirdParty}"; DestDir: "{app}"; DestName: "THIRD-PARTY-NOTICES.txt"

[Icons]
Name: "{group}\Raptor Studio"; Filename: "{app}\DragonStudio.exe"; IconFilename: "{app}\DragonStudio.exe"
Name: "{group}\Aviso legal y licencia"; Filename: "{app}\Aviso-Raptor-Studio.txt"
Name: "{group}\Desinstalar Raptor Studio"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Raptor Studio"; Filename: "{app}\DragonStudio.exe"; IconFilename: "{app}\DragonStudio.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\DragonStudio.exe"; Description: "Abrir Raptor Studio ahora"; Flags: nowait postinstall skipifsilent
