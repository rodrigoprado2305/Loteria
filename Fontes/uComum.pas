unit uComum;

interface

uses
  Windows, SysUtils, Graphics, Forms, Classes, Registry, Winsock;

  function getDir: String;
  function getVersaoExe(sNomeArq: String): String;
  function getDtCriacao: TDateTime;
  function getDtCompilacao: TDateTime;
  function getCaminhoBD: String;
  function getLinhasArq: Integer;

  function GetWindowsSO: string;
  function getMbRam: String;
  Function GetIP:string;
function fnNomeExe: String;
function getComputerName: string;

implementation

Uses uLotoFacil, uConstantes, IniFiles;

function getComputerName: string;
var
  I: DWord;
begin
  I := MAX_COMPUTERNAME_LENGTH + 1;
  SetLength(Result, I);
  Windows.GetComputerName(PChar(Result), I);
  Result := string(PChar(Result));
end;

function getDir: String;
begin
  Result:= ExtractFilePath(Application.ExeName);
end;

function fnNomeExe: String;
begin
   result := ExtractFileName(Application.ExeName);
end;

function getVersaoExe(sNomeArq: String): String;
type
  PFFI = ^vs_FixedFileInfo;
var
  F : PFFI;
  Handle : Dword;
  Len : Longint;
  Data : Pchar;
  Buffer : Pointer;
  Tamanho : Dword;
  Parquivo: Pchar;
  Arquivo : String;
begin
  Arquivo := sNomeArq;//Application.ExeName;
  Parquivo := StrAlloc(Length(Arquivo) + 1);
  StrPcopy(Parquivo, Arquivo);
  Len := GetFileVersionInfoSize(Parquivo, Handle);
  Result := '';
  if Len > 0 then
  begin
    Data:=StrAlloc(Len+1);
    if GetFileVersionInfo(Parquivo,Handle,Len,Data) then
    begin
      VerQueryValue(Data, '\',Buffer,Tamanho);
      F := PFFI(Buffer);
      Result := Format('%d.%d.%d.%d',
      [HiWord(F^.dwFileVersionMs),
      LoWord(F^.dwFileVersionMs),
      HiWord(F^.dwFileVersionLs),
      Loword(F^.dwFileVersionLs)]);
    end;
    StrDispose(Data);
  end;
  StrDispose(Parquivo);
end;

function getDtCriacao: TDateTime;
var
  ffd: TWin32FindData;
  dft: DWORD;
  lft: TFileTime;
  Handle: THandle;
begin
  Handle := Windows.FindFirstFile(PChar(Application.ExeName), ffd);
  try
    FileTimeToLocalFileTime(ffd.ftCreationTime, lft);
    FileTimeToDosDateTime(lft, LongRec(dft).Hi, LongRec(dft).Lo);
    Result := FileDateToDateTime(dft);
  finally
    Windows.FindClose(Handle);
  end;
end;

function getDtCompilacao: TDateTime;
begin
  Result := FileDateToDateTime(FileAge(Application.ExeName));//DateTimeToStr(FileDateToDateTime(FileAge(arquivo)))
end;

function getCaminhoBD: String;
var
  ArqIni: TIniFile;
begin
  try
    ArqIni := TIniFile.Create(getDir + CONFIG_INI);
    Result := ArqIni.ReadString('Banco', 'Caminho','');
    // := getDir+'BD\'+LOTERIA_BD;
  finally
    FreeAndNil(ArqIni);
  end;
end;

function getLinhasArq: Integer;
var
  Lista : TStringList;
begin
  Lista := TStringList.Create;
  Try
    Lista.LoadFromFile(getDir+DIRETORIO_TEMP);
    Result := Lista.Count;
  Finally
    FreeAndNil(Lista);
  End;
end;

function GetWindowsSO: string;
var
  Reg: TRegistry;
begin
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    if Reg.OpenKey('SOFTWARE\MICROSOFT\WINDOWS NT\CURRENTVERSION', False) then
    begin
      Result := Reg.ReadString('ProductName');
      Reg.CloseKey;
    end;
  finally
    Reg.Free;
  end;
end;

function getMbRam: String;
var
  MemoryStatus: TMemoryStatus;
begin
  MemoryStatus.dwLength:= sizeof(MemoryStatus);
  GlobalMemoryStatus(MemoryStatus);
  Result := FloatToStr((MemoryStatus.dwTotalPageFile/1024)/1024) + ' MB';
end;

Function GetIP: string;
//--> Declare a Winsock na clausula uses da unit
var
    WSAData: TWSAData;
    HostEnt: PHostEnt;
    Name: string;
begin
  WSAStartup(2, WSAData);
  SetLength(Name, 255);
  Gethostname(PAnsiChar(AnsiString(Name)), 255);
  SetLength(Name, StrLen(PChar(Name)));
  HostEnt := gethostbyname(PAnsiChar(AnsiString(Name)));
  with HostEnt^ do
  begin
    Result := Format('%d.%d.%d.%d',
    [Byte(h_addr^[0]),Byte(h_addr^[1]),
    Byte(h_addr^[2]),Byte(h_addr^[3])]);
  end;
    WSACleanup;
end;

end.
