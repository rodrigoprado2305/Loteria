unit uLotoMania;

interface

uses
  Controls, DB, DBClient, SysUtils;

type
  TLotoMania = Class
  private
    fBola06: integer;
    fBola07: integer;
    fConcurso_LotoMania_ID: integer;
    fBola11: integer;
    fBola05: integer;
    fBola15: integer;
    fBola04: integer;
    fBola14: integer;
    fBola01: integer;
    fBola02: integer;
    fBola09: integer;
    fBola08: integer;
    fBola12: integer;
    fBola10: integer;
    fBola13: integer;
    fBola03: integer;
    fBola16: integer;
    fBola17: integer;
    fBola18: integer;
    fBola19: integer;
    fBola20: integer;
    FDT_SORTEIO: TDate;
    fcdsLotoFacil: TClientDataSet;
    fcdsDezenas: TClientDataSet;
    fdsDezenas: TDataSource;
    fdsLotoFacil: TDataSource;
    fiAux: ShortInt;
    fcdsLotoMania: TClientDataSet;
    fdsLotoMania: TDataSource;

    sBola: String;
  public
    property Concurso_LotoMania_ID : integer read fConcurso_LotoMania_ID write fConcurso_LotoMania_ID;
    property DT_SORTEIO: TDate read FDT_SORTEIO write FDT_SORTEIO;
    property Bola01 : integer read fBola01 write fBola01;
    property Bola02 : integer read fBola02 write fBola02;
    property Bola03 : integer read fBola03 write fBola03;
    property Bola04 : integer read fBola04 write fBola04;
    property Bola05 : integer read fBola05 write fBola05;
    property Bola06 : integer read fBola06 write fBola06;
    property Bola07 : integer read fBola07 write fBola07;
    property Bola08 : integer read fBola08 write fBola08;
    property Bola09 : integer read fBola09 write fBola09;
    property Bola10 : integer read fBola10 write fBola10;
    property Bola11 : integer read fBola11 write fBola11;
    property Bola12 : integer read fBola12 write fBola12;
    property Bola13 : integer read fBola13 write fBola13;
    property Bola14 : integer read fBola14 write fBola14;
    property Bola15 : integer read fBola15 write fBola15;
    property Bola16 : integer read fBola16 write fBola16;
    property Bola17 : integer read fBola17 write fBola17;
    property Bola19 : integer read fBola18 write fBola18;
    property Bola18 : integer read fBola19 write fBola19;
    property Bola20 : integer read fBola20 write fBola20;
    property iAux : ShortInt read fiAux write fiAux;

    property cdsDezenas: TClientDataSet read fcdsDezenas write fcdsDezenas;
    property dsDezenas: TDataSource read fdsDezenas write fdsDezenas;
    property cdsLotoMania: TClientDataSet read fcdsLotoMania write fcdsLotoMania;
    property dsLotoMania: TDataSource read fdsLotoMania write fdsLotoMania;

    procedure IniciarDataSets;
    procedure getHtmlLotoMania(sLinha: String);
    procedure setHtmlLotoMania;
    function  getSequencia: String;
    function  getAtrasos: String;
    function  getJogo(DezQNSairam: Boolean): String;

    constructor create;
    destructor destroy;
  end;

implementation

uses uConstantes, DMConexao;

{ TLotoMania }

constructor TLotoMania.create;
begin
  cdsLotoMania := TClientDataSet.Create(nil);
  dsLotoMania := TDataSource.Create(nil);
  cdsDezenas := TClientDataSet.Create(nil);
  dsDezenas := TDataSource.Create(nil);
end;

destructor TLotoMania.destroy;
begin
  cdsLotoMania.Free;
  dsLotoMania.Free;
  cdsDezenas.Free;
  dsDezenas.Free;
end;

procedure TLotoMania.getHtmlLotoMania(sLinha: String);
var sAux: string;
begin
  if iAux < 22 then
  begin
    if( pos('<td>', sLinha ) > 0 ) and (( pos('</td>', sLinha ) > 0 ) ) then
    begin
      sAux := StringReplace(sLinha,'<td>', '', [rfReplaceAll]);
      sAux := StringReplace(sAux,'</td>', '', [rfReplaceAll]);
      if cdsLotoMania.State <> dsEdit then
      begin
        cdsLotoMania.Cancel;
        cdsLotoMania.Append;
      end;
      cdsLotoMania.Fields[iAux].Value := sAux;
      cdsLotoMania.Post;
      cdsLotoMania.Edit;
      iAux := iAux + 1;
    end;
  end;
  if pos('</tr>', sLinha ) > 0 then
  begin
    iAux:= 0;
    cdsLotoMania.Cancel;
    cdsLotoMania.Append;
  end;
end;

procedure TLotoMania.IniciarDataSets;
var
  i: ShortInt;
begin
  cdsLotoMania.FieldDefs.Add('Concurso_LotoMania_ID', ftInteger, 0);
  cdsLotoMania.FieldDefs.Add('DT_SORTEIO', ftDate, 0);
  for i:= 1 to NUM_MINDEZENASLOTOMANIA do
  begin
    if i <= 9 then
      cdsLotoMania.FieldDefs.Add('Bola0'+IntToStr(i), ftInteger, 0)
    else
      cdsLotoMania.FieldDefs.Add('Bola'+IntToStr(i), ftInteger, 0);
  end;
  cdsLotoMania.CreateDataSet;
  cdsLotoMania.AddIndex('idxConcurso_LotoMania_ID', 'Concurso_LotoMania_ID', []);
  dsLotoMania.DataSet := cdsLotoMania;

  cdsDezenas.FieldDefs.Add('Dezenas', ftInteger, 0);
  cdsDezenas.FieldDefs.Add('Qtd', ftInteger, 0);
  cdsDezenas.CreateDataSet;
  cdsDezenas.AddIndex('idxDezenas', 'Dezenas', []);
  cdsDezenas.AddIndex('idxQtd', 'Qtd', [ixDescending]);
  dsDezenas.DataSet := cdsDezenas;
end;

procedure TLotoMania.setHtmlLotoMania;
var i: integer;
begin
  DM_Conexao.qryAux.SQL.Text := SQL_INSERT_LOTOMANIA;
  cdsLotoMania.First;
  cdsLotoMania.DisableControls;
  while not cdsLotoMania.Eof do
  begin
    DM_Conexao.qryAux.ParamByName('concurso_lotomania_id').AsInteger := cdsLotoMania.FieldByName('concurso_lotomania_id').AsInteger;
    DM_Conexao.qryAux.ParamByName('dt_sorteio').ASDateTime := cdsLotoMania.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENASLOTOMANIA do
      if i <= 9 then
        DM_Conexao.qryAux.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsLotoMania.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.qryAux.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsLotoMania.FieldByName('Bola'+IntToStr(i)).AsInteger;
    DM_Conexao.qryAux.ExecSQL;
    cdsLotoMania.Next;
  end;
  cdsLotoMania.EnableControls;
end;

function TLotoMania.getSequencia: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_30,1..NUM_MINDEZENASLOTOMANIA] of integer;
  ArraySequencias: array[1..NUM_MINDEZENASLOTOMANIA] of integer;
  i,j, iPrimLin, iLinProc, iColProc, iAux: integer;
  Achou: boolean;
  sBola, sQtd: string;
begin
  //-=-=-=-= Obter os jogos do dataset em matrix
  cdsLotoMania.First;
  for i:= 1 to NUM_REGISTROS_30 do
    for j:= 1 to NUM_MINDEZENASLOTOMANIA do
      iJogoTeste[i][j] := 0;
  i := 1;
  while not cdsLotoMania.eof do
  begin
    for j := 1 to NUM_MINDEZENASLOTOMANIA do //1 a 15
    begin
      if j <=9 then
        sBola := 'Bola0'+IntToStr(j)
      else
        sBola := 'Bola'+IntToStr(j);
      iJogoTeste[i][j] := cdsLotoMania.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsLotoMania.Next;
  end;

  //-=-=-=-= Iniciar a contagem da sequencia
  iPrimLin := 1;
  for i := 1 to NUM_MINDEZENASLOTOMANIA do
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
  for i := 1 to NUM_MINDEZENASLOTOMANIA do
  begin
    sBola := FormatFloat('00', IJogoTeste[NUM_REGISTROS_30, i]);
    sQtd := FormatFloat('00', ArraySequencias[i]);
    Result := Result
      + ' Dezena ' + sBola + ' Está saindo a: '  + sQtd
      + ' jogo(s).' + sLineBreak;
  end;
end;

function TLotoMania.getAtrasos: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_30,1..NUM_MINDEZENASLOTOMANIA] of integer;
  iSemSair: array[0..NUM_MAXDEZENASLOTOMANIA-1] of integer;
  iQtdSemSair, i, j, L, C: integer;
  sBola: string;

  procedure setOrdenar(var iNum: array of Integer); //-=-=-=-= Método bolha
  var i,j,k: integer;
  begin
    for i := 0 to NUM_MAXDEZENASLOTOMANIA-1 do
      for j := i + 1 to NUM_MAXDEZENASLOTOMANIA-1 do
        if (iNum[i] > iNum[j]) then
        begin
          k := iNum[i];
          iNum[i] := iNum[j];
          iNum[j] := k;
        end;
  end;
begin
  cdsLotoMania.First;
  for i:= 1 to NUM_REGISTROS_30 do
    for j:= 1 to NUM_MINDEZENASLOTOMANIA do
      iJogoTeste[i][j] := 0;
  i:=1;
  while not cdsLotoMania.eof do
  begin
    for j := 1 to NUM_MINDEZENASLOTOMANIA do
    begin
      if j <=9 then
        sBola := 'Bola0'+IntToStr(j)
      else
        sBola := 'Bola'+IntToStr(j);
      iJogoTeste[i][j] := cdsLotoMania.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsLotoMania.Next;
  end;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := NUM_REGISTROS_30;
  iQtdSemSair := NUM_MAXDEZENASLOTOMANIA-1;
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
    end;
  end;
end;

function TLotoMania.getJogo(DezQNSairam: Boolean): String;
var
  i: integer;
  iDezenas100: array[1..100] OF INTEGER;
begin
  for i:= 1 to NUM_MAXDEZENASLOTOMANIA DO
    iDezenas100[i] := 0;

  result := '';

  for i := 1 to NUM_MINDEZENASLOTOMANIA do //1 a 15
  begin
    if i <=9 then
      sBola := 'Bola0'+IntToStr(i)
    else
      sBola := 'Bola'+IntToStr(i);
   if cdsLotoMania.FieldByName(sBola).AsInteger = 0 then
     iDezenas100[100] := 1
   else
     iDezenas100[cdsLotoMania.FieldByName(sBola).AsInteger] := 1;
  end;

  for i:= 1 to NUM_MAXDEZENASLOTOMANIA DO
  begin
    if DezQNSairam then
    begin
      if iDezenas100[i] = 0 then
        if i = 100 then
          Result := Result + ', 00'
        else
          Result := Result + ', ' +IntToStr(i);
    end
    else
    begin
      if iDezenas100[i] > 0 then
        if i = 100 then
          Result := Result + ', 00'
        else
          Result := Result + ', ' +IntToStr(i);
    end;
  end;
end;

end.
