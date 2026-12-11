; Instalador de Monitor Al Aire (Inno Setup 6)
; Se compila en GitHub Actions; ver .github/workflows/compilar-windows.yml
; Instala para el usuario actual (no pide permisos de administrador).

#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\app\dist\MonitorAlAire"
#endif

[Setup]
AppId={{6C3A9E2B-4F1D-4B8E-9A57-2D1E0C7B5A31}
AppName=Monitor Al Aire
AppVersion={#AppVersion}
AppVerName=Monitor Al Aire {#AppVersion}
AppPublisher=Monitor Al Aire
DefaultDirName={localappdata}\Programs\Monitor Al Aire
DefaultGroupName=Monitor Al Aire
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=salida
OutputBaseFilename=MonitorAlAire_Instalador
SetupIconFile=..\app\icono.ico
UninstallDisplayIcon={app}\MonitorAlAire.exe
UninstallDisplayName=Monitor Al Aire
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "escritorio"; Description: "Crear un acceso directo en el Escritorio"; GroupDescription: "Accesos directos:"
Name: "inicio"; Description: "Abrir el monitor automáticamente al iniciar Windows (recomendado)"; GroupDescription: "Arranque:"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "instalado.flag"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Monitor Al Aire"; Filename: "{app}\MonitorAlAire.exe"
Name: "{group}\Desinstalar Monitor Al Aire"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Monitor Al Aire"; Filename: "{app}\MonitorAlAire.exe"; Tasks: escritorio
Name: "{userstartup}\Monitor Al Aire"; Filename: "{app}\MonitorAlAire.exe"; Parameters: "--minimizado"; Tasks: inicio

[Run]
Filename: "{app}\MonitorAlAire.exe"; Description: "Abrir Monitor Al Aire ahora"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM MonitorAlAire.exe /T"; Flags: runhidden; RunOnceId: "CerrarMonitor"

[UninstallDelete]
Type: files; Name: "{userstartup}\Monitor Al Aire.lnk"

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  DataDir: String;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    DataDir := ExpandConstant('{userappdata}\Monitor Al Aire');
    { En desinstalación silenciosa no se pregunta y se conserva la configuración }
    if DirExists(DataDir) and not UninstallSilent then
      if SuppressibleMsgBox('¿Borrar también la configuración (estaciones, Telegram y correo)?' + #13#10 +
                'Si vas a reinstalar el programa, elige No para conservarla.',
                mbConfirmation, MB_YESNO or MB_DEFBUTTON2, IDNO) = IDYES then
        DelTree(DataDir, True, True, True);
  end;
end;
