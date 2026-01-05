unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DB, DBClient, DBGrids,
  IBCustomDataSet, IBTable, IBDatabase, IBQuery;

type
  TForm1 = class(TForm)
    mmoTeste: TMemo;
    btnSeq: TButton;
    btnAtras: TButton;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    procedure Button2Click(Sender: TObject);
    procedure btnSeqClick(Sender: TObject);
    procedure btnAtrasClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    iJogoTeste: array[1..7,1..3] of integer;
    iJogoTeste2: array[1..5,1..3] of integer;
    iJogoDezenas: array[1..5] of integer;
    iJogoAtual: array[1..1,1..3] of integer;
    iChave: array[1..3] of integer;
    iSequencia: array[1..5,1..3] of integer;
    procedure setOrdenar(var iNum : array of Integer);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Math;

const
  iLin = 7;
  iCol = 3;
  iDezenas = 5;

{$R *.dfm}

procedure TForm1.Button2Click(Sender: TObject);
const
  LIN = 8;
  COL = 3;
  QTDDEZENAS = 5;
var 
  iJogoTeste: array[1..LIN,1..COL] of integer; 
  iSemSair: array[1..QTDDEZENAS] of integer; 
  iQtdSemSair, i, L, C: integer;
  s: string; 
begin 
  iJogoTeste[1][1] := 2;
  iJogoTeste[1][2] := 3;
  iJogoTeste[1][3] := 1; 
  iJogoTeste[2][1] := 3; 
  iJogoTeste[2][2] := 2; 
  iJogoTeste[2][3] := 5;
  iJogoTeste[3][1] := 2; 
  iJogoTeste[3][2] := 1; 
  iJogoTeste[3][3] := 5; 
  iJogoTeste[4][1] := 3;
  iJogoTeste[4][2] := 2; 
  iJogoTeste[4][3] := 1; 
  iJogoTeste[5][1] := 1; 
  iJogoTeste[5][2] := 2;
  iJogoTeste[5][3] := 3; 
  iJogoTeste[6][1] := 3; 
  iJogoTeste[6][2] := 2; 
  iJogoTeste[6][3] := 5;
  iJogoTeste[7][1] := 4;
  iJogoTeste[7][2] := 2;
  iJogoTeste[7][3] := 5;
///////////
  iJogoTeste[8][1] := 4;
  iJogoTeste[8][2] := 2;
  iJogoTeste[8][3] := 5;

  for i := Low(iSemSair) to High(iSemSair) do
      iSemSair[i] := LIN;
  iQtdSemSair := QTDDEZENAS;
  L := High(iJogoTeste); 
  repeat
      C := Low(iJogoTeste[L]);
      repeat 
          if iSemSair[iJogoTeste[L, C]] = LIN then
            begin 
              iSemSair[iJogoTeste[L, C]] := LIN - l;
              Dec(iQtdSemSair); 
            end; 
          Inc(C);
      until (C > High(iJogoTeste[L])) or 
            (iQtdSemSair = 0); 
      Dec(L);
  until (L < Low(iJogoTeste)) or 
        (iQtdSemSair = 0); 

  s := EmptyStr; 
  for i := Low(iSemSair) to High(iSemSair) do
      if iSemSair[i] > 0 then 
          s := s + 'Número '      + IntToStr(i) +
                   ' > Atraso = ' + IntToStr(iSemSair[i]) +
                   sLineBreak;
  ShowMessage(s);
end;


procedure TForm1.btnSeqClick(Sender: TObject);
const
  ILIN = 7;
  ICOL = 3;
var
  ArraySequencias: array[1..iCol] of integer;
  i, iPrimLin, iLinProc, iColProc, iAux: integer;
  Achou: boolean;
  s: string;
begin
{
1   2 3 1
2   3 4 5
3   1 5 3
4   2 3 1
5   1 2 3
6   3 2 5
7   4 2 5
----------  seq
2 = 5
5 = 2
4 = 1
}
  iJogoTeste[1][1] := 2;
  iJogoTeste[1][2] := 3;
  iJogoTeste[1][3] := 1;
  iJogoTeste[2][1] := 3;
  iJogoTeste[2][2] := 4;
  iJogoTeste[2][3] := 5;
  iJogoTeste[3][1] := 2;
  iJogoTeste[3][2] := 1;
  iJogoTeste[3][3] := 5;
  iJogoTeste[4][1] := 3;
  iJogoTeste[4][2] := 2;
  iJogoTeste[4][3] := 1;
  iJogoTeste[5][1] := 1;
  iJogoTeste[5][2] := 2;
  iJogoTeste[5][3] := 3;
  iJogoTeste[6][1] := 3;
  iJogoTeste[6][2] := 2;
  iJogoTeste[6][3] := 5;
  iJogoTeste[7][1] := 4;
  iJogoTeste[7][2] := 2;
  iJogoTeste[7][3] := 5;
  ArraySequencias[1] := 0;
  ArraySequencias[2] := 0;
  ArraySequencias[3] := 0;
  iPrimLin := Low(iJogoTeste); //primeira linha da matrix
  for i := 1 to ICOL do
  begin
    iLinProc := ILIN;//7
    repeat
      Dec(iLinProc);
      iColProc := Low(iJogoTeste[iLinProc]);
      iAux := iJogoTeste[ILIN, i];
      while (iColProc < High(iJogoTeste[iLinProc])) and
            (iJogoTeste[iLinProc, iColProc] <> iAux) do
        Inc(iColProc);
      Achou := iJogoTeste[iLinProc, iColProc] = iAux;
    until
      (iLinProc = iPrimLin) or (not Achou);
    if Achou then
      ArraySequencias[i] := Length(iJogoTeste)
    else
      ArraySequencias[i] := ILIN - iLinProc;
  end;
  s := EmptyStr;
  for i := Low(ArraySequencias) to High(ArraySequencias) do
    s := s                                 +
         IntToStr(IJogoTeste[ILIN, i]) +
         ' - '                             + 
         IntToStr(ArraySequencias[i])    +
         ' jogo(s)'                        +
         sLineBreak;
  mmoTeste.lines.add('sequencias');
  mmoTeste.lines.add(s);
end;

procedure TForm1.btnAtrasClick(Sender: TObject);
const
  LIN = 7;
  COL = 3;
  QTDDEZENAS = 5;
var
  iDezAtrasos: array[1..COL] of integer;
  iDezenas: array[1..QTDDEZENAS] of integer;
  iUltJogo: array[1..COL] of integer;
  iUltJogoNSairam: array[1..QTDDEZENAS-COL] of integer;
  i,j,k,l : Integer;
  bAchou: Boolean;
begin
  iJogoTeste[1][1] := 2;
  iJogoTeste[1][2] := 3;
  iJogoTeste[1][3] := 1;
  iJogoTeste[2][1] := 3;
  iJogoTeste[2][2] := 2;
  iJogoTeste[2][3] := 5;
  iJogoTeste[3][1] := 2;
  iJogoTeste[3][2] := 1;
  iJogoTeste[3][3] := 5;
  iJogoTeste[4][1] := 3;
  iJogoTeste[4][2] := 2;
  iJogoTeste[4][3] := 1;
  iJogoTeste[5][1] := 1;
  iJogoTeste[5][2] := 2;
  iJogoTeste[5][3] := 3;
  iJogoTeste[6][1] := 3;
  iJogoTeste[6][2] := 2;
  iJogoTeste[6][3] := 5;
  iJogoTeste[7][1] := 4;
  iJogoTeste[7][2] := 2;
  iJogoTeste[7][3] := 5;

  iUltJogo[1] := 4;
  iUltJogo[2] := 2;
  iUltJogo[3] := 5;

  iUltJogoNSairam[1] := 1;
  iUltJogoNSairam[2] := 3;

  //zerar a matriz de dezenas total de numeros
  for i := 1 to 5 do
    iDezenas[i] := -1;

  bAchou:=False;
  l:=1;
  for i := 7-1 downto 1 do
  begin
    for j := 1 to COL do
    begin
      for k := 1 to 2 do
      begin
        if iJogoTeste[i][j] = iUltJogoNSairam[k] then
        begin
          iDezenas[iUltJogo[k]] := 0;
        end;
      end;
    end;
//    ----linha
  end;

  showmessage('Ok');

{
1   3 2 1      1 2 3 4 5
2   2 3 5      1 0 1 0 0--- EM ATRASOS 1 3
3   1 2 5      1 0 0 0 0--- EM ATRASOS 1
4   2 3 1      0 0 0 0 0--- EM ATRASOS
5   1 2 3
6   3 2 5
7   4 2 5      1 3
----------  atrasados
1 = 2 jogs sem sair
3 = 1 jogo sem sair
}

end;

procedure TForm1.Button1Click(Sender: TObject);
const
  LIN = 7;
  COL = 3;
  QTDDEZENAS = 5;
var
  iDezAtrasos: array[1..COL] of integer;
  iDezenas: array[1..5] of integer;
  iUltJogo: array[1..COL] of integer;
  i,j,k : Integer;
begin
  iJogoTeste[1][1] := 2;
  iJogoTeste[1][2] := 3;
  iJogoTeste[1][3] := 1;
  iJogoTeste[2][1] := 3;
  iJogoTeste[2][2] := 4;
  iJogoTeste[2][3] := 5;
  iJogoTeste[3][1] := 2;
  iJogoTeste[3][2] := 1;
  iJogoTeste[3][3] := 5;
  iJogoTeste[4][1] := 3;
  iJogoTeste[4][2] := 2;
  iJogoTeste[4][3] := 1;
  iJogoTeste[5][1] := 1;
  iJogoTeste[5][2] := 2;
  iJogoTeste[5][3] := 3;
  iJogoTeste[6][1] := 3;
  iJogoTeste[6][2] := 2;
  iJogoTeste[6][3] := 5;
  iJogoTeste[7][1] := 4;
  iJogoTeste[7][2] := 2;
  iJogoTeste[7][3] := 5;

  //Obter ultimo jogo, para iniciar a sequencia
  iUltJogo[1] := 4;
  iUltJogo[2] := 2;
  iUltJogo[3] := 5;
  //zerar a matriz de dezenas total de numeros
  for i := 1 to 5 do
    iDezenas[i] := 0;
  //deixar como apenas as dezenas que sairam no ultimo jogo
  for i := 1 to 3 do
    Inc(iDezenas[iUltJogo[i]]);

  for i := 7-1 downto 1 do
    for j := 1 to COL do
      for k := 1 to 3 do
        if iJogoTeste[i][j] = iUltJogo[k] then
          inc(iDezenas[iJogoTeste[i][j]]);

  mmoTeste.Lines.Clear;
  for i := 1 to 3 do
    mmoTeste.Lines.Add('Num: ' + IntToStr(iUltJogo[i]) + ' - ' + IntToStr(iDezenas[iUltJogo[i]]) + ' seq');
{
1   2 3 1    4 2 5
2   3 4 5    3 2 5
3   2 1 5    1 2 3
4   2 3 1    2 3 1
5   1 2 3    2 1 5
6   3 2 5    3 4 5
7   4 2 5    2 3 1
----------  seq
2 = 5
5 = 2
4 = 1
}
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  vetor : array [0..4] of integer;
  i, j, aux : integer;
begin
  vetor[0] := 5;
  vetor[1] := 4;
  vetor[2] := 2;
  vetor[3] := 1;
  vetor[4] := 3;

  {Ordenação pelo metodo da bolha}
  for i := 0 to 4 do
    for j := i + 1 to 4 do
      if (vetor[i] > vetor[j]) then
      begin
        aux := vetor[i];
        vetor[i] := vetor[j];
        vetor[j] := aux;
      end;

  for i := 0 to 4 do
    mmoTeste.Lines.Text := mmoTeste.Lines.Text + ' ' +IntToStr(vetor[i]);
end;


procedure TForm1.setOrdenar(var iNum: array of Integer);
var i,j,k: integer;
begin
  for i := 0 to 9 do
    for j := i + 1 to 9 do
      if (iNum[i] > iNum[j]) then
      begin
        k := iNum[i];
        iNum[i] := iNum[j];
        iNum[j] := k;
      end;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  vetor : array [0..9] of integer;
  i: integer;
begin
  Randomize;
  for i := 0 to 9 do
    vetor[i] := Random(10);
  for i := 0 to 9 do
    mmoTeste.Lines.Text := mmoTeste.Lines.Text + ' ' +IntToStr(vetor[i]);
  setOrdenar(vetor);
  mmoTeste.Lines.Add('');
  for i := 0 to 9 do
    mmoTeste.Lines.Text := mmoTeste.Lines.Text + ' ' +IntToStr(vetor[i]);
end;

end.





