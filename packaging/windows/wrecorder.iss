; Instalador do WRecorder para Windows (Inno Setup 6).
; Compilado pelo workflow de release: iscc /DMyVersion=x.y.z /DSrcDir=<pasta com os arquivos> wrecorder.iss

#ifndef MyVersion
  #define MyVersion "0.0.0"
#endif
#ifndef SrcDir
  #define SrcDir "..\..\wrecorder-windows-x86_64"
#endif

[Setup]
AppId={{6B2F3C1E-7A4D-4E8B-9C1A-57D2E0F4A8B3}
AppName=WRecorder
AppVersion={#MyVersion}
AppPublisher=WKO8
AppPublisherURL=https://github.com/WKO8/wrecorder
AppSupportURL=https://github.com/WKO8/wrecorder/issues
; Instala só para o usuário atual, sem pedir administrador (mesma pasta do "wrecorder install").
PrivilegesRequired=lowest
DefaultDirName={localappdata}\Programs\WRecorder
DisableProgramGroupPage=yes
DisableDirPage=auto
UninstallDisplayIcon={app}\wrecorder.exe
UninstallDisplayName=WRecorder
OutputBaseFilename=WRecorder-Setup-{#MyVersion}
Compression=lzma2/max
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
WizardStyle=modern
LicenseFile={#SrcDir}\LICENSE

[Languages]
Name: "ptbr"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SrcDir}\wrecorder.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\ffmpeg.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\LICENSE-ffmpeg.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\WRecorder"; Filename: "{app}\wrecorder.exe"; WorkingDir: "{app}"; Comment: "Gravador de tela e áudio"
Name: "{userdesktop}\WRecorder"; Filename: "{app}\wrecorder.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\wrecorder.exe"; Description: "{cm:LaunchProgram,WRecorder}"; Flags: nowait postinstall skipifsilent
