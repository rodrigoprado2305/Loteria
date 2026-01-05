unit uMegaSena;

interface

uses
  Controls, DBClient, SysUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Classes;

type
  TMegaSena = Class
  private
    fBola06: integer;
    fConcurso_MegaSena_ID: integer;
    fBola05: integer;
    fBola04: integer;
    fBola01: integer;
    fBola02: integer;
    fBola03: integer;
    FDT_SORTEIO: TDate;
    fcdsMegaSena: TClientDataSet;
    fcdsDezenas: TClientDataSet;
    fdsDezenas: TDataSource;
    fdsMegaSena: TDataSource;
    fiAux: ShortInt;

    sBola: String;
    fSequencia: string;
    fAtrasos: string;

  public
    //iDezenasQSairam: array[1..15] of Integer;
    //iDezenasQNSairam: array[1..10] of Integer;


    //Propriedades
    property Concurso_MegaSena_ID : integer read fConcurso_MegaSena_ID write fConcurso_MegaSena_ID;
    property DT_SORTEIO: TDate read FDT_SORTEIO write FDT_SORTEIO;
    property Bola01 : integer read fBola01 write fBola01;
    property Bola02 : integer read fBola02 write fBola02;
    property Bola03 : integer read fBola03 write fBola03;
    property Bola04 : integer read fBola04 write fBola04;
    property Bola05 : integer read fBola05 write fBola05;
    property Bola06 : integer read fBola06 write fBola06;
    property iAux : ShortInt read fiAux write fiAux;
    property cdsDezenas: TClientDataSet read fcdsDezenas write fcdsDezenas;
    property dsDezenas: TDataSource read fdsDezenas write fdsDezenas;
    property cdsMegaSena: TClientDataSet read fcdsMegaSena write fcdsMegaSena;
    property dsMegaSena: TDataSource read fdsMegaSena write fdsMegaSena;
    property Sequencia : string read fSequencia write fSequencia;
    property Atrasos : string read fAtrasos write fAtrasos;
    //Métodos
    procedure IniciarDataSets;
    procedure getHtmlMegaSena(sLinha: String);
    procedure setHtmlMegaSena;
    procedure getArquivoCsv(sLinha: String);
    procedure setArquivoCsv;
    procedure GravarlMegaSena(iconcurso_MegaSena_id: Integer; dtSorteio: TDate; iDezenas: array of Integer);
    procedure ExcluirJogo(sConcurso: String);

    function  getSequencia: String;
    function  getSequencia50: String;
    function  getAtrasos: String;
    function  getAtrasos40: String;
    function  getAtrasos50: String;
    function  getAtrasos60: String;
    function  getJogo(DezQNSairam: Boolean): String;
    function  concursoExiste(sConcurso: String): Boolean;
    procedure getQtdParImpar(var iPar, iImpar: integer);
    function  getQtdVezDezenasSairam: String;

    //function  get9Mais;

    //-=-=-=-= saber quantas vezes cada dezena saiu ate hoje.
    function  getQtdVezesDezenaSaiu: String;

    constructor create;
    destructor destroy;
  end;

implementation

uses uConstantes, DMConexao;

function TMegaSena.concursoExiste(sConcurso: String): Boolean;
begin
  result := False;
  DM_Conexao.qryAux.Close;
  DM_Conexao.qryAux.SQL.Text := 'select 1 Concurso_MegaSena_ID from MegaSena where Concurso_MegaSena_ID = '+sConcurso;
  DM_Conexao.qryAux.Open;
  if not DM_Conexao.qryAux.IsEmpty then
    result := True;
end;

constructor TMegaSena.create;
begin
  cdsMegaSena := TClientDataSet.Create(nil);
  dsMegaSena := TDataSource.Create(nil);
  cdsDezenas := TClientDataSet.Create(nil);
  dsDezenas := TDataSource.Create(nil);
end;

destructor TMegaSena.destroy;
begin
  cdsMegaSena.Free;
  dsMegaSena.Free;
  cdsDezenas.Free;
  dsDezenas.Free;
end;

procedure TMegaSena.ExcluirJogo(sConcurso: String);
begin
  DM_Conexao.qryAux.Close;
  DM_Conexao.qryAux.SQL.Text := 'Delete From MegaSena where Concurso_MegaSena_ID = '+sConcurso;
  DM_Conexao.qryAux.ExecSQL;
end;

procedure TMegaSena.IniciarDataSets;
var
  i: ShortInt;
begin
  cdsMegaSena.FieldDefs.Add('Concurso_MegaSena_ID', ftInteger, 0);
  cdsMegaSena.FieldDefs.Add('DT_SORTEIO', ftDate, 0);
  for i:= 1 to NUM_MINDEZENAS do
  begin
    if i <= 9 then
      cdsMegaSena.FieldDefs.Add('Bola0'+IntToStr(i), ftInteger, 0)
    else
      cdsMegaSena.FieldDefs.Add('Bola'+IntToStr(i), ftInteger, 0);
  end;
  cdsMegaSena.CreateDataSet;
  cdsMegaSena.AddIndex('idxConcurso_MegaSena_ID', 'Concurso_MegaSena_ID', []);
  dsMegaSena.DataSet := cdsMegaSena;

  cdsDezenas.FieldDefs.Add('Dezenas', ftInteger, 0);
  cdsDezenas.FieldDefs.Add('Qtd', ftInteger, 0);
  cdsDezenas.CreateDataSet;
  cdsDezenas.AddIndex('idxDezenas', 'Dezenas', []);
  cdsDezenas.AddIndex('idxQtd', 'Qtd', [ixDescending]);
  dsDezenas.DataSet := cdsDezenas;
end;

procedure TMegaSena.getHtmlMegaSena(sLinha: String);
var
  sAux, sTag: string;
  function fnValidar(sTemp: String): Boolean;
  begin
    result := False;
    if pos('.', sLinha ) > 0 then
      result := False
    else if pos(',', sLinha ) > 0 then
      result := False
    else if pos('/', sLinha ) > 0 then
      result := True
    else if StrToInt(sTemp) > 25 then
      result := False
    else
      result := True;
  end;
begin
  if iAux < 17 then
  begin
    //sTag := 5,1,2,3,9
    //<td rowspan="5">1</td>
    //5">1
    //if ( pos('<td>', sLinha ) > 0 ) and (( pos('</td>', sLinha ) > 0 ) ) then
    if ( pos('<td rowspan="', sLinha ) > 0 ) and (( pos('</td>', sLinha ) > 0 ) ) then
    begin
      sAux := StringReplace(sLinha,'<td rowspan="', '', [rfReplaceAll]);
      sAux := StringReplace(sAux,'</td>', '', [rfReplaceAll]);
      sAux := Copy(sAux,4,10);
      sAux := StringReplace(sAux,'>', '', [rfReplaceAll]);
      if fnValidar(sAux) then
      begin
        if cdsMegaSena.State <> dsEdit then //=
        begin
          cdsMegaSena.Cancel;
          cdsMegaSena.Append;
        end;
        cdsMegaSena.Fields[iAux].Value := sAux;
        cdsMegaSena.Post;
        cdsMegaSena.Edit;
        iAux := iAux + 1;
      end;
    end;
  end;
  if pos('</tr>', sLinha ) > 0 then
  begin
    iAux:= 0;
    cdsMegaSena.Cancel;
    cdsMegaSena.Append;
  end;
end;

procedure TMegaSena.setHtmlMegaSena;
var i: ShortInt;
  sAux: String;
begin
  cdsMegaSena.First;
  //DM_Conexao.tsLoteria.StartTransaction;
  cdsMegaSena.DisableControls;

  while not cdsMegaSena.Eof do
  begin
     DM_Conexao.qryAux.Close;
     DM_Conexao.qryAux.SQL.Text :=
     ' insert into MegaSena ( concurso_MegaSena_id, dt_sorteio, ' +
     '    bola01, bola02, bola03, bola04, bola05, bola06 ' +
     '  ) values ( :concurso_MegaSena_id, :dt_sorteio, ' +
     '    :bola01, :bola02, :bola03, :bola04, :bola05, :bola06 ' +
     '    )';

    DM_Conexao.qryAux.ParamByName('concurso_MegaSena_id').AsInteger := cdsMegaSena.FieldByName('concurso_MegaSena_id').AsInteger;
    DM_Conexao.qryAux.ParamByName('dt_sorteio').ASDateTime := cdsMegaSena.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.qryAux.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.qryAux.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola'+IntToStr(i)).AsInteger;
    {DM_Conexao.spMegaSena.ParamByName('concurso_MegaSena_id').AsInteger := cdsMegaSena.FieldByName('concurso_MegaSena_id').AsInteger;
    DM_Conexao.spMegaSena.ParamByName('dt_sorteio').ASDateTime := cdsMegaSena.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.spMegaSena.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.spMegaSena.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola'+IntToStr(i)).AsInteger;
    DM_Conexao.spMegaSena.ExecProc;}

    DM_Conexao.qryAux.ExecSQL;
    cdsMegaSena.Next;
  end;
  cdsMegaSena.EnableControls;
end;


procedure TMegaSena.GravarlMegaSena(iconcurso_MegaSena_id: Integer; dtSorteio: TDate; iDezenas: array of Integer);
var i: ShortInt;
//  idez: array[1..15] of integer;
begin
  DM_Conexao.spMegaSena.ParamByName('concurso_MegaSena_id').AsInteger := iconcurso_MegaSena_id;
  DM_Conexao.spMegaSena.ParamByName('dt_sorteio').ASDateTime := dtSorteio;
  for i := 1 to NUM_MINDEZENAS do
    if i <= 9 then
      DM_Conexao.spMegaSena.ParamByName('Bola0'+IntToStr(i)).AsInteger := iDezenas[i]
    else
      DM_Conexao.spMegaSena.ParamByName('Bola'+IntToStr(i)).AsInteger := iDezenas[i];
  DM_Conexao.spMegaSena.ExecProc;
end;

function TMegaSena.getSequencia: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_30,1..NUM_MINDEZENASMEGASENA] of integer;
  ArraySequencias: array[1..NUM_MINDEZENASMEGASENA] of integer;
  i,j, iPrimLin, iLinProc, iColProc, iAux: integer;
  Achou: boolean;
  sBola, sQtd: string;
begin
  //-=-=-=-= Obter os jogos do dataset em matrix
  cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_30 do
    for j:= 1 to NUM_MINDEZENASMEGASENA do
      iJogoTeste[i][j] := 0;
  i := 1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENASMEGASENA do //1 a 6
    begin
      sBola := 'Bola0'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  //-=-=-=-= Iniciar a contagem da sequencia
  iPrimLin := 1;
  for i := 1 to NUM_MINDEZENASMEGASENA do
  begin
    iLinProc := NUM_REGISTROS_30;
    repeat
      Dec(iLinProc);
      iColProc := Low(iJogoTeste[iLinProc]);
      iAux := iJogoTeste[NUM_REGISTROS_30, i];
      while (iColProc < High(iJogoTeste[iLinProc])) and
            (iJogoTeste[iLinProc, iColProc] <> iAux) do
        Inc(iColProc);
      Achou := iJogoTeste[iLinProc, iColProc] = iAux;
    until
      (iLinProc = iPrimLin) or (not Achou);
    if Achou then
      ArraySequencias[i] := Length(iJogoTeste)
    else
      ArraySequencias[i] := NUM_REGISTROS_30 - iLinProc;
  end;

  //-=-=-=-= Mostrar o Resultado
  for i := 1 to NUM_MINDEZENASMEGASENA do
  begin
    sBola := FormatFloat('00', IJogoTeste[NUM_REGISTROS_30, i]);
    sQtd := FormatFloat('00', ArraySequencias[i]);
    Result := Result
      + ' Dezena ' + sBola + ' Está saindo a: '  + sQtd
      + ' jogo(s).' + sLineBreak;
  end;
end;

function TMegaSena.getSequencia50: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_50,1..NUM_MINDEZENASMEGASENA] of integer;
  ArraySequencias: array[1..NUM_MINDEZENASMEGASENA] of integer;
  i,j, iPrimLin, iLinProc, iColProc, iAux: integer;
  Achou: boolean;
  sBola, sQtd: string;
begin
  //-=-=-=-= Obter os jogos do dataset em matrix
  cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_50 do
    for j:= 1 to NUM_MINDEZENASMEGASENA do
      iJogoTeste[i][j] := 0;
  i := 1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENASMEGASENA do //1 a 6
    begin
      sBola := 'Bola0'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  //-=-=-=-= Iniciar a contagem da sequencia
  iPrimLin := 1;
  for i := 1 to NUM_MINDEZENASMEGASENA do
  begin
    iLinProc := NUM_REGISTROS_50;
    repeat
      Dec(iLinProc);
      iColProc := Low(iJogoTeste[iLinProc]);
      iAux := iJogoTeste[NUM_REGISTROS_50, i];
      while (iColProc < High(iJogoTeste[iLinProc])) and
            (iJogoTeste[iLinProc, iColProc] <> iAux) do
        Inc(iColProc);
      Achou := iJogoTeste[iLinProc, iColProc] = iAux;
    until
      (iLinProc = iPrimLin) or (not Achou);
    if Achou then
      ArraySequencias[i] := Length(iJogoTeste)
    else
      ArraySequencias[i] := NUM_REGISTROS_30 - iLinProc;
  end;

  //-=-=-=-= Mostrar o Resultado
  for i := 1 to NUM_MINDEZENASMEGASENA do
  begin
    sBola := FormatFloat('00', IJogoTeste[NUM_REGISTROS_30, i]);
    sQtd := FormatFloat('00', ArraySequencias[i]);
    Result := Result
      + ' Dezena ' + sBola + ' Está saindo a: '  + sQtd
      + ' jogo(s).' + sLineBreak;
  end;
end;


function TMegaSena.getAtrasos: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_30,1..NUM_MINDEZENASMEGASENA] of integer;
  iSemSair: array[1..NUM_MAXDEZENASMEGASENA] of integer;
  iQtdSemSair, i, j, L, C: integer;
begin
  cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_30 do
    for j:= 1 to NUM_MINDEZENASMEGASENA do
      iJogoTeste[i][j] := 0;
  i:=1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENASMEGASENA do
    begin
      sBola := 'Bola0'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := NUM_REGISTROS_30;
  iQtdSemSair := NUM_MAXDEZENASMEGASENA;
  L := High(iJogoTeste);
  repeat
      C := Low(iJogoTeste[L]);
      repeat
          if iSemSair[iJogoTeste[L, C]] = NUM_REGISTROS_30 then
            begin
              iSemSair[iJogoTeste[L, C]] := NUM_REGISTROS_30 - l;
              Dec(iQtdSemSair);
            end;
          Inc(C);
      until (C > High(iJogoTeste[L])) or
            (iQtdSemSair = 0);
      Dec(L);
  until (L < Low(iJogoTeste)) or
        (iQtdSemSair = 0);

  for i := Low(iSemSair) to High(iSemSair) do
  begin
    if iSemSair[i] > 0 then
    begin
      sBola := FormatFloat('00',iSemSair[i]);
      Result := Result + 'Dezena ' +  FormatFloat('00',i) +
        ' está com: ' + sBola + ' atraso(s).'+sLineBreak;
      //Atrasos := Atrasos + sBola;
    end;
  end;
end;

function TMegaSena.getAtrasos40: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_40,1..NUM_MINDEZENASMEGASENA] of integer;
  iSemSair: array[1..NUM_MAXDEZENASMEGASENA] of integer;
  iQtdSemSair, i, j, L, C: integer;
begin
  cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_40 do
    for j:= 1 to NUM_MINDEZENASMEGASENA do
      iJogoTeste[i][j] := 0;
  i:=1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENASMEGASENA do
    begin
      sBola := 'Bola0'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := NUM_REGISTROS_40;
  iQtdSemSair := NUM_MAXDEZENASMEGASENA;
  L := High(iJogoTeste);
  repeat
      C := Low(iJogoTeste[L]);
      repeat
          if iSemSair[iJogoTeste[L, C]] = NUM_REGISTROS_40 then
            begin
              iSemSair[iJogoTeste[L, C]] := NUM_REGISTROS_40 - l;
              Dec(iQtdSemSair);
            end;
          Inc(C);
      until (C > High(iJogoTeste[L])) or
            (iQtdSemSair = 0);
      Dec(L);
  until (L < Low(iJogoTeste)) or
        (iQtdSemSair = 0);

  for i := Low(iSemSair) to High(iSemSair) do
  begin
    if iSemSair[i] > 0 then
    begin
      sBola := FormatFloat('00',iSemSair[i]);
      Result := Result + 'Dezena ' +  FormatFloat('00',i) +
        ' está com: ' + sBola + ' atraso(s).'+sLineBreak;
      //Atrasos := Atrasos + sBola;
    end;
  end;
end;

function TMegaSena.getAtrasos50: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_50,1..NUM_MINDEZENASMEGASENA] of integer;
  iSemSair: array[1..NUM_MAXDEZENASMEGASENA] of integer;
  iQtdSemSair, i, j, L, C: integer;
begin
  cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_50 do
    for j:= 1 to NUM_MINDEZENASMEGASENA do
      iJogoTeste[i][j] := 0;
  i:=1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENASMEGASENA do
    begin
      sBola := 'Bola0'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := NUM_REGISTROS_50;
  iQtdSemSair := NUM_MAXDEZENASMEGASENA;
  L := High(iJogoTeste);
  repeat
      C := Low(iJogoTeste[L]);
      repeat
          if iSemSair[iJogoTeste[L, C]] = NUM_REGISTROS_50 then
            begin
              iSemSair[iJogoTeste[L, C]] := NUM_REGISTROS_50 - l;
              Dec(iQtdSemSair);
            end;
          Inc(C);
      until (C > High(iJogoTeste[L])) or
            (iQtdSemSair = 0);
      Dec(L);
  until (L < Low(iJogoTeste)) or
        (iQtdSemSair = 0);

  for i := Low(iSemSair) to High(iSemSair) do
  begin
    if iSemSair[i] > 0 then
    begin
      sBola := FormatFloat('00',iSemSair[i]);
      Result := Result + 'Dezena ' +  FormatFloat('00',i) +
        ' está com: ' + sBola + ' atraso(s).'+sLineBreak;
      //Atrasos := Atrasos + sBola;
    end;
  end;
end;

function TMegaSena.getAtrasos60: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_60,1..NUM_MINDEZENASMEGASENA] of integer;
  iSemSair: array[1..NUM_MAXDEZENASMEGASENA] of integer;
  iQtdSemSair, i, j, L, C: integer;
begin
  cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_60 do
    for j:= 1 to NUM_MINDEZENASMEGASENA do
      iJogoTeste[i][j] := 0;
  i:=1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENASMEGASENA do
    begin
      sBola := 'Bola0'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := NUM_REGISTROS_60;
  iQtdSemSair := NUM_MAXDEZENASMEGASENA;
  L := High(iJogoTeste);
  repeat
      C := Low(iJogoTeste[L]);
      repeat
          if iSemSair[iJogoTeste[L, C]] = NUM_REGISTROS_60 then
            begin
              iSemSair[iJogoTeste[L, C]] := NUM_REGISTROS_60 - l;
              Dec(iQtdSemSair);
            end;
          Inc(C);
      until (C > High(iJogoTeste[L])) or
            (iQtdSemSair = 0);
      Dec(L);
  until (L < Low(iJogoTeste)) or
        (iQtdSemSair = 0);

  for i := Low(iSemSair) to High(iSemSair) do
  begin
    if iSemSair[i] > 0 then
    begin
      sBola := FormatFloat('00',iSemSair[i]);
      Result := Result + 'Dezena ' +  FormatFloat('00',i) +
        ' está com: ' + sBola + ' atraso(s).'+sLineBreak;
      //Atrasos := Atrasos + sBola;
    end;
  end;
end;

function TMegaSena.getQtdVezDezenasSairam: String;
var                    [1..25][1..25]
  iDezenas: array[1..NUM_MAXDEZENAS] of integer;
  iDezenas2: array[1..NUM_MAXDEZENAS,1..NUM_MAXDEZENAS] of integer;
  iJogoTeste: array[1..NUM_REGISTROS_10,1..NUM_MINDEZENAS] of integer;
  ArraySequencias: array[1..NUM_MINDEZENAS] of integer;
  i,j, iPrimLin, iLinProc, iColProc, iAux: integer;
  Achou: boolean;
  sQtd: string;
begin
  //-=-=-=-= Obter os jogos do dataset em matrix
  {cdsMegaSena.First;
  for i:= 1 to NUM_REGISTROS_10 do
    for j:= 1 to NUM_MINDEZENAS do
      iJogoTeste[i][j] := 0;
  i := 1;
  while not cdsMegaSena.eof do
  begin
    for j := 1 to NUM_MINDEZENAS do
    begin
      if j <=9 then
        sBola := 'Bola0'+IntToStr(j)
      else
        sBola := 'Bola'+IntToStr(j);
      iJogoTeste[i][j] := cdsMegaSena.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsMegaSena.Next;
  end;

  //-=-=-=-= Mostrar o Resultado
  for i := 1 to NUM_MINDEZENAS do
  begin
    sBola := FormatFloat('00', IJogoTeste[NUM_REGISTROS_10, i]);
    sQtd := FormatFloat('00', ArraySequencias[i]);
    Result := Result
      + ' Dezena ' + sBola + ' Está saindo a: '  + sQtd
      + ' jogo(s).' + sLineBreak;
  end;      }
end;

function TMegaSena.getQtdVezesDezenaSaiu: String;
var
  i: Integer;
  iSomaDezenas25: array[1..25] OF INTEGER;
begin
  cdsMegaSena.First;
  for i:= 1 to NUM_MAXDEZENAS DO
    iSomaDezenas25[i] := 0;

  result := '';
  cdsMegaSena.DisableControls;
  while not cdsMegaSena.Eof do //contar quantas vezes saiu cada num 2
  begin
    for i := 1 to NUM_MINDEZENAS do //1 a 15
    begin
      if i <=9 then
        sBola := 'Bola0'+IntToStr(i)
      else
        sBola := 'Bola'+IntToStr(i);
      inc(iSomaDezenas25[cdsMegaSena.FieldByName(sBola).AsInteger]);
    end;
    cdsMegaSena.Next;
  end;
  cdsMegaSena.EnableControls;

  for i:= 1 to NUM_MAXDEZENAS do
    Result := Result + ' Dezena ' + FormatFloat('00',i) + ' Soma: '  + IntToStr(iSomaDezenas25[i]) + sLineBreak;

end;

function TMegaSena.getJogo(DezQNSairam: Boolean): String;
var
  i: integer;
  iDezenas60: array[1..60] OF INTEGER;
begin
  for i:= 1 to NUM_MAXDEZENASMEGASENA DO
    iDezenas60[i] := 0;

  result := '';

  for i := 1 to NUM_MINDEZENASMEGASENA do
  begin
    sBola := 'Bola0'+IntToStr(i);
    iDezenas60[cdsMegaSena.FieldByName(sBola).AsInteger] := 1;
  end;

  for i:= 1 to NUM_MAXDEZENASMEGASENA DO
  begin
    if DezQNSairam then
    begin
      if iDezenas60[i] = 0 then
        Result := Result + ', ' +IntToStr(i)
    end
    else
    begin
      if iDezenas60[i] > 0 then
        Result := Result + ', ' +IntToStr(i);
    end;
  end;
end;

procedure TMegaSena.getQtdParImpar(var iPar, iImpar: integer);
var
  i: integer;
  iDezenas100: array[1..100] OF INTEGER;
begin
  iPar := 0;
  iImpar := 0;
  for i:= 1 to NUM_MAXDEZENAS DO
    iDezenas100[i] := 0;

  for i := 1 to NUM_MINDEZENAS DO //1 a 15
  begin
    if i <=9 then
      sBola := 'Bola0'+IntToStr(i)
    else
      sBola := 'Bola'+IntToStr(i);
   if odd(cdsMegaSena.FieldByName(sBola).AsInteger) then
     inc(iImpar)
   else
     inc(iPar);
  end;
end;

procedure TMegaSena.getArquivoCsv(sLinha: String);
var
  slCampo: TStringList;
begin
  {Concurso;Data;bola 1;bola 2;bola 3;bola 4;bola 5;bola 6
  2954;20/12/2025;37;1;42;44;39;9  }
  slCampo := TStringList.Create;
  slCampo.StrictDelimiter := True;
  slCampo.Delimiter := ';';
  slCampo.DelimitedText := sLinha;  // ? CORRETO

  if (pos('Concurso', sLinha ) > 0) then
  begin
    exit;
  end;

  cdsMegaSena.Insert;
  cdsMegaSena.FieldByName('Concurso_MegaSena_ID').AsInteger := StrToInt(slCampo[0]);
  cdsMegaSena.FieldByName('DT_SORTEIO').AsDateTime := StrToDateTime(slCampo[1]);
  cdsMegaSena.FieldByName('bola01').AsInteger := StrToInt(slCampo[2]);
  cdsMegaSena.FieldByName('bola02').AsInteger := StrToInt(slCampo[3]);
  cdsMegaSena.FieldByName('bola03').AsInteger := StrToInt(slCampo[4]);
  cdsMegaSena.FieldByName('bola04').AsInteger := StrToInt(slCampo[5]);
  cdsMegaSena.FieldByName('bola05').AsInteger := StrToInt(slCampo[6]);
  cdsMegaSena.FieldByName('bola06').AsInteger := StrToInt(slCampo[7]);
  cdsMegaSena.Post;
end;

procedure TMegaSena.setArquivoCsv;
var i: ShortInt;
  sAux: String;
begin
  cdsMegaSena.First;
  //DM_Conexao.tsLoteria.StartTransaction;
  cdsMegaSena.DisableControls;

  while not cdsMegaSena.Eof do
  begin
     DM_Conexao.qryAux.Close;
     DM_Conexao.qryAux.SQL.Text :=
     ' insert into MegaSena ( concurso_MegaSena_id, dt_sorteio, ' +
     '    bola01, bola02, bola03, bola04, bola05, bola06 ' +
     '  ) values ( :concurso_MegaSena_id, :dt_sorteio, ' +
     '    :bola01, :bola02, :bola03, :bola04, :bola05, :bola06 ' +
     '    )';

    DM_Conexao.qryAux.ParamByName('concurso_MegaSena_id').AsInteger := cdsMegaSena.FieldByName('concurso_MegaSena_id').AsInteger;
    DM_Conexao.qryAux.ParamByName('dt_sorteio').ASDateTime := cdsMegaSena.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENASMEGASENA do
      DM_Conexao.qryAux.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola0'+IntToStr(i)).AsInteger;

    {DM_Conexao.spMegaSena.ParamByName('concurso_MegaSena_id').AsInteger := cdsMegaSena.FieldByName('concurso_MegaSena_id').AsInteger;
    DM_Conexao.spMegaSena.ParamByName('dt_sorteio').ASDateTime := cdsMegaSena.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.spMegaSena.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.spMegaSena.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsMegaSena.FieldByName('Bola'+IntToStr(i)).AsInteger;
    DM_Conexao.spMegaSena.ExecProc;}

    DM_Conexao.qryAux.ExecSQL;
    cdsMegaSena.Next;
  end;
  cdsMegaSena.EnableControls;
end;


end.

