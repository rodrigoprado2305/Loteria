unit uLotoFacil;

interface

uses
  Controls, DBClient, SysUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Classes;

type
  TLotoFacil = Class
  private
    fBola06: integer;
    fBola07: integer;
    fConcurso_LotoFacil_ID: integer;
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
    FDT_SORTEIO: TDate;
    fcdsLotoFacil: TClientDataSet;
    fcdsDezenas: TClientDataSet;
    fdsDezenas: TDataSource;
    fdsLotoFacil: TDataSource;
    fiAux: ShortInt;

    sBola: String;
    fSequencia: string;
    fAtrasos: string;

  public
    //iDezenasQSairam: array[1..15] of Integer;
    //iDezenasQNSairam: array[1..10] of Integer;

    //Propriedades
    property Concurso_LotoFacil_ID : integer read fConcurso_LotoFacil_ID write fConcurso_LotoFacil_ID;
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
    property iAux : ShortInt read fiAux write fiAux;
    property cdsDezenas: TClientDataSet read fcdsDezenas write fcdsDezenas;
    property dsDezenas: TDataSource read fdsDezenas write fdsDezenas;
    property cdsLotoFacil: TClientDataSet read fcdsLotoFacil write fcdsLotoFacil;
    property dsLotoFacil: TDataSource read fdsLotoFacil write fdsLotoFacil;
    property Sequencia : string read fSequencia write fSequencia;
    property Atrasos : string read fAtrasos write fAtrasos;
    //Métodos
    procedure IniciarDataSets;
    procedure getHtmlLotoFacil(sLinha: String);
    procedure setHtmlLotoFacil;
    procedure getArquivoCsv(sLinha: String);
    procedure setArquivoCsv;
    procedure GravarlLotoFacil(iconcurso_lotofacil_id: Integer; dtSorteio: TDate; iDezenas: array of Integer);
    procedure ExcluirJogo(sConcurso: String);

    function  getSequencia: String;
    function  getAtrasos: String;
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

function TLotoFacil.concursoExiste(sConcurso: String): Boolean;
begin
  result := False;
  DM_Conexao.qryAux.Close;
  DM_Conexao.qryAux.SQL.Text := 'select 1 Concurso_LotoFacil_ID from lotofacil where Concurso_LotoFacil_ID = '+sConcurso;
  DM_Conexao.qryAux.Open;
  if not DM_Conexao.qryAux.IsEmpty then
    result := True;
end;

constructor TLotoFacil.create;
begin
  cdsLotoFacil := TClientDataSet.Create(nil);
  dsLotoFacil := TDataSource.Create(nil);
  cdsDezenas := TClientDataSet.Create(nil);
  dsDezenas := TDataSource.Create(nil);
end;

destructor TLotoFacil.destroy;
begin
  cdsLotoFacil.Free;
  dsLotoFacil.Free;
  cdsDezenas.Free;
  dsDezenas.Free;
end;

procedure TLotoFacil.ExcluirJogo(sConcurso: String);
begin
  DM_Conexao.qryAux.Close;
  DM_Conexao.qryAux.SQL.Text := 'Delete From lotofacil where Concurso_LotoFacil_ID = '+sConcurso;
  DM_Conexao.qryAux.ExecSQL;
end;

procedure TLotoFacil.IniciarDataSets;
var
  i: ShortInt;
begin
  cdsLotoFacil.FieldDefs.Add('Concurso_LotoFacil_ID', ftInteger, 0);
  cdsLotoFacil.FieldDefs.Add('DT_SORTEIO', ftDate, 0);
  for i:= 1 to NUM_MINDEZENAS do
  begin
    if i <= 9 then
      cdsLotoFacil.FieldDefs.Add('Bola0'+IntToStr(i), ftInteger, 0)
    else
      cdsLotoFacil.FieldDefs.Add('Bola'+IntToStr(i), ftInteger, 0);
  end;
  cdsLotoFacil.CreateDataSet;
  cdsLotoFacil.AddIndex('idxConcurso_LotoFacil_ID', 'Concurso_LotoFacil_ID', []);
  dsLotoFacil.DataSet := cdsLotoFacil;

  cdsDezenas.FieldDefs.Add('Dezenas', ftInteger, 0);
  cdsDezenas.FieldDefs.Add('Qtd', ftInteger, 0);
  cdsDezenas.CreateDataSet;
  cdsDezenas.AddIndex('idxDezenas', 'Dezenas', []);
  cdsDezenas.AddIndex('idxQtd', 'Qtd', [ixDescending]);
  dsDezenas.DataSet := cdsDezenas;
end;

procedure TLotoFacil.getHtmlLotoFacil(sLinha: String);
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
        if cdsLotoFacil.State <> dsEdit then //=
        begin
          cdsLotoFacil.Cancel;
          cdsLotoFacil.Append;
        end;
        cdsLotoFacil.Fields[iAux].Value := sAux;
        cdsLotoFacil.Post;
        cdsLotoFacil.Edit;
        iAux := iAux + 1;
      end;
    end;
  end;
  if pos('</tr>', sLinha ) > 0 then
  begin
    iAux:= 0;
    cdsLotoFacil.Cancel;
    cdsLotoFacil.Append;
  end;
end;

procedure TLotoFacil.getArquivoCsv(sLinha: String);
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

  cdsLotoFacil.Insert;
  cdsLotoFacil.FieldByName('Concurso_LotoFacil_ID').AsInteger := StrToInt(slCampo[0]);
  cdsLotoFacil.FieldByName('DT_SORTEIO').AsDateTime := StrToDateTime(slCampo[1]);
  cdsLotoFacil.FieldByName('bola01').AsInteger := StrToInt(slCampo[2]);
  cdsLotoFacil.FieldByName('bola02').AsInteger := StrToInt(slCampo[3]);
  cdsLotoFacil.FieldByName('bola03').AsInteger := StrToInt(slCampo[4]);
  cdsLotoFacil.FieldByName('bola04').AsInteger := StrToInt(slCampo[5]);
  cdsLotoFacil.FieldByName('bola05').AsInteger := StrToInt(slCampo[6]);
  cdsLotoFacil.FieldByName('bola06').AsInteger := StrToInt(slCampo[7]);
  cdsLotoFacil.FieldByName('bola07').AsInteger := StrToInt(slCampo[8]);
  cdsLotoFacil.FieldByName('bola08').AsInteger := StrToInt(slCampo[9]);
  cdsLotoFacil.FieldByName('bola09').AsInteger := StrToInt(slCampo[10]);
  cdsLotoFacil.FieldByName('bola10').AsInteger := StrToInt(slCampo[11]);
  cdsLotoFacil.FieldByName('bola11').AsInteger := StrToInt(slCampo[12]);
  cdsLotoFacil.FieldByName('bola12').AsInteger := StrToInt(slCampo[13]);
  cdsLotoFacil.FieldByName('bola13').AsInteger := StrToInt(slCampo[14]);
  cdsLotoFacil.FieldByName('bola14').AsInteger := StrToInt(slCampo[15]);
  {cdsDezenas.FieldByName('bola15').AsInteger := StrToInt(slCampo[16]);
  cdsDezenas.FieldByName('bola16').AsInteger := StrToInt(slCampo[17]);
  cdsDezenas.FieldByName('bola17').AsInteger := StrToInt(slCampo[18]);
  cdsDezenas.FieldByName('bola18').AsInteger := StrToInt(slCampo[19]);
  cdsDezenas.FieldByName('bola19').AsInteger := StrToInt(slCampo[20]);
  cdsDezenas.FieldByName('bola20').AsInteger := StrToInt(slCampo[21]);
  cdsDezenas.FieldByName('bola21').AsInteger := StrToInt(slCampo[22]);
  cdsDezenas.FieldByName('bola22').AsInteger := StrToInt(slCampo[23]);
  cdsDezenas.FieldByName('bola23').AsInteger := StrToInt(slCampo[24]);
  cdsDezenas.FieldByName('bola24').AsInteger := StrToInt(slCampo[25]);
  cdsDezenas.FieldByName('bola25').AsInteger := StrToInt(slCampo[26]);   }
  cdsLotoFacil.Post;
end;

procedure TLotoFacil.setHtmlLotoFacil;
var i: ShortInt;
  sAux: String;
begin
  cdsLotoFacil.First;
  //DM_Conexao.tsLoteria.StartTransaction;
  cdsLotoFacil.DisableControls;

  while not cdsLotoFacil.Eof do
  begin
     DM_Conexao.qryAux.Close;
     DM_Conexao.qryAux.SQL.Text :=
     ' insert into lotoFACIL ( concurso_lotofacil_id, dt_sorteio, ' +
     '    bola01, bola02, bola03, bola04, bola05, bola06, ' +
     '    bola07, bola08, bola09, bola10, bola11, bola12, ' +
     '    bola13, bola14, bola15 ' +
     '  ) values ( :concurso_lotofacil_id, :dt_sorteio, ' +
     '    :bola01, :bola02, :bola03, :bola04, :bola05, :bola06, ' +
     '    :bola07, :bola08, :bola09, :bola10, :bola11, :bola12, ' +
     '    :bola13, :bola14, :bola15)';


    DM_Conexao.qryAux.ParamByName('concurso_lotofacil_id').AsInteger := cdsLotoFacil.FieldByName('concurso_lotofacil_id').AsInteger;
    DM_Conexao.qryAux.ParamByName('dt_sorteio').ASDateTime := cdsLotoFacil.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.qryAux.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.qryAux.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola'+IntToStr(i)).AsInteger;
    {DM_Conexao.spLotofacil.ParamByName('concurso_lotofacil_id').AsInteger := cdsLotoFacil.FieldByName('concurso_lotofacil_id').AsInteger;
    DM_Conexao.spLotofacil.ParamByName('dt_sorteio').ASDateTime := cdsLotoFacil.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.spLotofacil.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.spLotofacil.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola'+IntToStr(i)).AsInteger;
    DM_Conexao.spLotofacil.ExecProc;}

    DM_Conexao.qryAux.ExecSQL;
    cdsLotoFacil.Next;
  end;
  cdsLotoFacil.EnableControls;
end;

procedure TLotoFacil.setArquivoCsv;
var i: ShortInt;
  sAux: String;
begin
  cdsLotoFacil.First;
  //DM_Conexao.tsLoteria.StartTransaction;
  cdsLotoFacil.DisableControls;

  while not cdsLotoFacil.Eof do
  begin
     DM_Conexao.qryAux.Close;
     DM_Conexao.qryAux.SQL.Text :=
     ' insert into lotoFACIL ( concurso_lotofacil_id, dt_sorteio, ' +
     '    bola01, bola02, bola03, bola04, bola05, bola06, ' +
     '    bola07, bola08, bola09, bola10, bola11, bola12, ' +
     '    bola13, bola14, bola15 ' +
     '  ) values ( :concurso_lotofacil_id, :dt_sorteio, ' +
     '    :bola01, :bola02, :bola03, :bola04, :bola05, :bola06, ' +
     '    :bola07, :bola08, :bola09, :bola10, :bola11, :bola12, ' +
     '    :bola13, :bola14, :bola15)';


    DM_Conexao.qryAux.ParamByName('concurso_lotofacil_id').AsInteger := cdsLotoFacil.FieldByName('concurso_lotofacil_id').AsInteger;
    DM_Conexao.qryAux.ParamByName('dt_sorteio').ASDateTime := cdsLotoFacil.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.qryAux.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.qryAux.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola'+IntToStr(i)).AsInteger;
    {DM_Conexao.spLotofacil.ParamByName('concurso_lotofacil_id').AsInteger := cdsLotoFacil.FieldByName('concurso_lotofacil_id').AsInteger;
    DM_Conexao.spLotofacil.ParamByName('dt_sorteio').ASDateTime := cdsLotoFacil.FieldByName('dt_sorteio').ASDateTime;
    for i := 1 to NUM_MINDEZENAS do
      if i <= 9 then
        DM_Conexao.spLotofacil.ParamByName('Bola0'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola0'+IntToStr(i)).AsInteger
      else
        DM_Conexao.spLotofacil.ParamByName('Bola'+IntToStr(i)).AsInteger := cdsLotoFacil.FieldByName('Bola'+IntToStr(i)).AsInteger;
    DM_Conexao.spLotofacil.ExecProc;}

    DM_Conexao.qryAux.ExecSQL;
    cdsLotoFacil.Next;
  end;
  cdsLotoFacil.EnableControls;
end;


procedure TLotoFacil.GravarlLotoFacil(iconcurso_lotofacil_id: Integer; dtSorteio: TDate; iDezenas: array of Integer);
var i: ShortInt;
//  idez: array[1..15] of integer;
begin
  DM_Conexao.spLotofacil.ParamByName('concurso_lotofacil_id').AsInteger := iconcurso_lotofacil_id;
  DM_Conexao.spLotofacil.ParamByName('dt_sorteio').ASDateTime := dtSorteio;
  for i := 1 to NUM_MINDEZENAS do
    if i <= 9 then
      DM_Conexao.spLotofacil.ParamByName('Bola0'+IntToStr(i)).AsInteger := iDezenas[i]
    else
      DM_Conexao.spLotofacil.ParamByName('Bola'+IntToStr(i)).AsInteger := iDezenas[i];
  DM_Conexao.spLotofacil.ExecProc;
end;

function TLotoFacil.getSequencia: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_10,1..NUM_MINDEZENAS] of integer;
  ArraySequencias: array[1..NUM_MINDEZENAS] of integer;
  i,j, iPrimLin, iLinProc, iColProc, iAux: integer;
  Achou: boolean;
  sQtd: string;
begin
  //-=-=-=-= Obter os jogos do dataset em matrix
  cdsLotoFacil.First;
  for i:= 1 to NUM_REGISTROS_10 do
    for j:= 1 to NUM_MINDEZENAS do
      iJogoTeste[i][j] := 0;
  i := 1;
  while not cdsLotoFacil.eof do
  begin
    for j := 1 to NUM_MINDEZENAS do
    begin
      if j <=9 then
        sBola := 'Bola0'+IntToStr(j)
      else
        sBola := 'Bola'+IntToStr(j);
      iJogoTeste[i][j] := cdsLotoFacil.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsLotoFacil.Next;
  end;

  //-=-=-=-= Iniciar a contagem da sequencia
  iPrimLin := 1;
  for i := 1 to NUM_MINDEZENAS do
  begin
    iLinProc := NUM_REGISTROS_10;
    repeat
      Dec(iLinProc);
      iColProc := Low(iJogoTeste[iLinProc]);
      iAux := iJogoTeste[NUM_REGISTROS_10, i];
      while (iColProc < High(iJogoTeste[iLinProc])) and
            (iJogoTeste[iLinProc, iColProc] <> iAux) do
        Inc(iColProc);
      Achou := iJogoTeste[iLinProc, iColProc] = iAux;
    until
      (iLinProc = iPrimLin) or (not Achou);
    if Achou then
      ArraySequencias[i] := Length(iJogoTeste)
    else
      ArraySequencias[i] := NUM_REGISTROS_10 - iLinProc;
  end;

  //-=-=-=-= Mostrar o Resultado
  for i := 1 to NUM_MINDEZENAS do
  begin
    sBola := FormatFloat('00', IJogoTeste[NUM_REGISTROS_10, i]);
    sQtd := FormatFloat('00', ArraySequencias[i]);
    Result := Result
      + ' Dezena ' + sBola + ' Está saindo a: '  + sQtd
      + ' jogo(s).' + sLineBreak;
  end;
end;

function TLotoFacil.getAtrasos: String;
var
  iJogoTeste: array[1..NUM_REGISTROS_10,1..NUM_MINDEZENAS] of integer;
  iSemSair: array[1..NUM_MAXDEZENAS] of integer;
  iQtdSemSair, i, j, L, C: integer;
begin
  cdsLotoFacil.First;
  for i:= 1 to NUM_REGISTROS_10 do
    for j:= 1 to NUM_MINDEZENAS do
      iJogoTeste[i][j] := 0;
  i:=1;
  while not cdsLotoFacil.eof do
  begin
    for j := 1 to NUM_MINDEZENAS do
    begin
      if j <=9 then
        sBola := 'Bola0'+IntToStr(j)
      else
        sBola := 'Bola'+IntToStr(j);
      iJogoTeste[i][j] := cdsLotoFacil.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsLotoFacil.Next;
  end;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := NUM_REGISTROS_10;
  iQtdSemSair := NUM_MAXDEZENAS;
  L := High(iJogoTeste); 
  repeat
      C := Low(iJogoTeste[L]);
      repeat 
          if iSemSair[iJogoTeste[L, C]] = NUM_REGISTROS_10 then
            begin
              iSemSair[iJogoTeste[L, C]] := NUM_REGISTROS_10 - l;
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

function TLotoFacil.getQtdVezDezenasSairam: String;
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
  {cdsLotoFacil.First;
  for i:= 1 to NUM_REGISTROS_10 do
    for j:= 1 to NUM_MINDEZENAS do
      iJogoTeste[i][j] := 0;
  i := 1;
  while not cdsLotoFacil.eof do
  begin
    for j := 1 to NUM_MINDEZENAS do
    begin
      if j <=9 then
        sBola := 'Bola0'+IntToStr(j)
      else
        sBola := 'Bola'+IntToStr(j);
      iJogoTeste[i][j] := cdsLotoFacil.FieldByName(sBola).AsInteger;
    end;
    inc(i);
    cdsLotoFacil.Next;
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

function TLotoFacil.getQtdVezesDezenaSaiu: String;
var
  i: Integer;
  iSomaDezenas25: array[1..25] OF INTEGER;
begin
  cdsLotoFacil.First;
  for i:= 1 to NUM_MAXDEZENAS DO
    iSomaDezenas25[i] := 0;

  result := '';
  cdsLotoFacil.DisableControls;
  while not cdsLotoFacil.Eof do //contar quantas vezes saiu cada num 2
  begin
    for i := 1 to NUM_MINDEZENAS do //1 a 15
    begin
      if i <=9 then
        sBola := 'Bola0'+IntToStr(i)
      else
        sBola := 'Bola'+IntToStr(i);
      inc(iSomaDezenas25[cdsLotoFacil.FieldByName(sBola).AsInteger]);
    end;
    cdsLotoFacil.Next;
  end;
  cdsLotoFacil.EnableControls;

  for i:= 1 to NUM_MAXDEZENAS do
    Result := Result + ' Dezena ' + FormatFloat('00',i) + ' Soma: '  + IntToStr(iSomaDezenas25[i]) + sLineBreak;

end;

function TLotoFacil.getJogo(DezQNSairam: Boolean): String;
var
  i: integer;
  iDezenas25: array[1..25] OF INTEGER;
  sResultado: string;
begin
  for i:= 1 to NUM_MAXDEZENAS DO
    iDezenas25[i] := 0;

  sResultado := EmptyStr;

  for i := 1 to NUM_MINDEZENAS do //1 a 15
  begin
    if i <=9 then
      sBola := 'Bola0'+IntToStr(i)
    else
      sBola := 'Bola'+IntToStr(i);
   iDezenas25[cdsLotoFacil.FieldByName(sBola).AsInteger] := 1;
  end;

  for i:= 1 to NUM_MAXDEZENAS DO
  begin
    if DezQNSairam then
    begin
      if iDezenas25[i] = 0 then
        sResultado := sResultado + ', ' +IntToStr(i)
    end
    else
    begin
      if iDezenas25[i] > 0 then
        sResultado := sResultado + ', ' +IntToStr(i);
    end;
  end;
  result := sResultado;
end;

procedure TLotoFacil.getQtdParImpar(var iPar, iImpar: integer);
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
   if odd(cdsLotoFacil.FieldByName(sBola).AsInteger) then
     inc(iImpar)
   else
     inc(iPar);
  end;
end;


end.

