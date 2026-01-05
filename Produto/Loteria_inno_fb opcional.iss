#define MainBinaryName    "Loteria.exe"
#define SetupBaseName     "instalador_Loteria_"
#define AppVersion        GetFileVersion(AddBackslash(SourcePath) + MainBinaryName)
#define AVF1              Copy(AppVersion, 1, Pos(".", AppVersion) - 1) + "_" + Copy(AppVersion, Pos(".", AppVersion) + 1)
#define AVF2              Copy(AVF1,       1, Pos(".", AVF1      ) - 1) + "_" + Copy(AVF1      , Pos(".", AVF1      ) + 1)
#define AppVersionFile    Copy(AVF2,       1, Pos(".", AVF2      ) - 1) + "_" + Copy(AVF2      , Pos(".", AVF2      ) + 1)

[InnoIDE_Settings]
LogFileOverwrite=false
[Setup]
AppId                   ={{56EAC463-A2A1-4E07-BAB6-09883995A35F}
AppName                 =Loteria - Versão {#AppVersion}
AppVerName              =Loteria - Versão {#AppVersion}
AppPublisher            =Rodrigo Prado - Rod -
AppPublisherURL         =http://www.linkedin.com/profile/view?id=76254729&trk=tab_pro
AppSupportURL           =http://www.linkedin.com/profile/view?id=76254729&trk=tab_pro
AppUpdatesURL           =http://www.linkedin.com/profile/view?id=76254729&trk=tab_pro
DefaultDirName          ={pf}\Loteria
DisableDirPage          =true
DefaultGroupName        =Loteria
DisableProgramGroupPage =true
OutputDir               =D:\Desenvolvimento\Trunk\Loteria\Produto\
OutputBaseFilename      ={#SetupBaseName + AppVersionFile}
Compression             =lzma
SolidCompression        =true
AppMutex                =Loteria
VersionInfoCompany      =Rodrigo Prado - Rod -
VersionInfoCopyright    =Todos os Direitos Reservados - 2011/2013 - Rodrigo Prado - Rod -
VersionInfoVersion      ={#AppVersion}
PrivilegesRequired      =poweruser

[Languages]
Name: brazilianportuguese; MessagesFile: compiler:Languages\BrazilianPortuguese.isl

[Tasks]
Name: desktopicon; Description: {cm:CreateDesktopIcon}; GroupDescription: {cm:AdditionalIcons}; Flags: unchecked
Name: quicklaunchicon; Description: {cm:CreateQuickLaunchIcon}; GroupDescription: {cm:AdditionalIcons}; Flags: unchecked

[Dirs]
Name: {app}\BD; Permissions: users-full; Flags: uninsalwaysuninstall
Name: {app}\Arquivos; Permissions: users-full; Flags: uninsalwaysuninstall

[Files]
Source: D:\Desenvolvimento\Trunk\Loteria\Produto\Loteria.exe; DestDir: {app}; Flags: ignoreversion
Source: D:\Desenvolvimento\Trunk\Loteria\Produto\Arquivos\LotoFacil\D_LOTFAC.HTM; DestDir: {app}\Arquivos\LotoFacil\; Flags: ignoreversion
Source: D:\Desenvolvimento\Trunk\Loteria\Produto\Arquivos\LotoMania\D_LOTMAN.HTM; DestDir: {app}\Arquivos\LotoMania\; Flags: ignoreversion
Source: D:\Desenvolvimento\Trunk\Loteria\Produto\BD\Loteria.FDB; DestDir: {app}\BD\; Flags: ignoreversion
;Source: D:\Desenvolvimento\Trunk\Loteria\Produto\fbclient.dll; DestDir: {app};  Flags: ignoreversion
;Source: D:\Desenvolvimento\Trunk\Loteria\Produto\Config.ini; DestDir: {app};  Flags: ignoreversion
Source: D:\Desenvolvimento\Trunk\Loteria\Produto\Firebird-2.5.1.26351_1_Win32.exe; DestDir: {app}\Firebird; Flags: deleteafterinstall

[Icons]
Name: {group}\Loteria; Filename: {app}\Loteria.exe
Name: {group}\{cm:ProgramOnTheWeb,Loteria}; Filename: http://www.linkedin.com/profile/view?id=76254729&trk=tab_pro
Name: {group}\{cm:UninstallProgram,Loteria}; Filename: {uninstallexe}
Name: {commondesktop}\Loteria; Filename: {app}\Loteria.exe; Tasks: desktopicon
Name: {userappdata}\Microsoft\Internet Explorer\Quick Launch\Loteria; Filename: {app}\Loteria.exe; Tasks: quicklaunchicon

[Code]
function VerificaFirebirdInstalado : Boolean;
begin
  Result := not RegKeyExists(HKEY_LOCAL_MACHINE, 'SYSTEM\CurrentControlSet\Services\FirebirdServerDefaultInstance')
  if  not Result then
    begin
      MsgBox('Já existe uma instância do servidor de banco de dados instalada!', mbInformation, MB_OK);
    end
  {endIf};
end;

[Run]
;Filename: {app}\Loteria.exe; Description: {cm:LaunchProgram,Loteria}; Flags: nowait postinstall skipifsilent
;Filename: {app}\Firebird\Firebird-2.5.1.26351_1_Win32.exe; Description: Instalar Firebird 2.5; Flags: postinstall; check: VerificaFirebirdInstalado; Parameters: "/DIR=""{pf}\Firebird\Firebird-2.5.1.26351_1_Win32"" /SP- /Group=""Firebird-2.5.1.26351_1_Win32"""
Filename: {app}\Firebird\Firebird-2.5.1.26351_1_Win32.exe; Parameters: /SILENT 

[UninstallDelete]
Name: {app}\data\*.*; Type: files
Name: {app}; Type: filesandordirs
Name: {app}\*.*; Type: files
[_ISTool]
UseAbsolutePaths=false
