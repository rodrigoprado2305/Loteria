unit FrmLoteria;

interface

uses
  SysUtils, Forms, Dialogs, ComCtrls, ExtCtrls,
  jpeg, StdCtrls, Spin, Graphics, Controls, Grids, DBGrids, Classes, MidasLib,
  uLotoFacil, uLotoMania, uMegaSena, OleCtrls, Vcl.Buttons, Vcl.Menus, Vcl.Samples.Gauges,
  Vcl.Imaging.pngimage, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, SHDocVw, Data.DB;

type
  TFormLoteria = class(TForm)
    pgcLoteria: TPageControl;
    tabLotoFacil: TTabSheet;
    pnlControles: TPanel;
    tabEstatistica: TTabSheet;
    OpenDialog: TOpenDialog;
    shpSelecao: TShape;
    imgCarregar: TImage;
    imgImportar: TImage;
    imgLimpar: TImage;
    grdLoteria: TDBGrid;
    sbarMensagens: TStatusBar;
    tabSobre: TTabSheet;
    gbxSeqs: TGroupBox;
    mmoSeqs: TMemo;
    rbtLotoFacil: TRadioButton;
    rbtLotoMania: TRadioButton;
    gbxFiltro: TGroupBox;
    cmbFiltro: TComboBox;
    pnlControlesTendencias: TPanel;
    imgTendencias: TImage;
    TabSheet1: TTabSheet;
    gbxInfo: TGroupBox;
    imgSobre: TImage;
    gbxSistema: TGroupBox;
    Version: TLabel;
    Copyright: TLabel;
    Label1: TLabel;
    lblDtCriacaoExe: TLabel;
    gbxComputador: TGroupBox;
    lblSistemaOperacional: TLabel;
    lblHardware: TLabel;
    IP: TLabel;
    gbxDll: TGroupBox;
    lblFbClient: TLabel;
    mmoProbLotoFacil: TMemo;
    Memo1: TMemo;
    gbxAtrasos: TGroupBox;
    mmoAtrasos: TMemo;
    Splitter1: TSplitter;
    popMnu: TPopupMenu;
    Excluiresteregistro1: TMenuItem;
    imgAddJogo: TImage;
    Gauge1: TGauge;
    mmoOrdem: TMemo;
    mmoNsairam: TMemo;
    mmoLog: TMemo;
    TabSheet2: TTabSheet;
    mmoJogos: TMemo;
    gbxRestringir: TGroupBox;
    edt01: TEdit;
    edt02: TEdit;
    edt03: TEdit;
    edt04: TEdit;
    edt05: TEdit;
    edt06: TEdit;
    edt10: TEdit;
    edt09: TEdit;
    edt08: TEdit;
    edt07: TEdit;
    Panel1: TPanel;
    imgJogos: TImage;
    rbtMegaSena: TRadioButton;
    procedure FormShow(Sender: TObject);
    procedure imgImportarClick(Sender: TObject);
    procedure imgCarregarClick(Sender: TObject);
    procedure imgCarregarMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure imgLimparClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure imgLimpaJogoClick(Sender: TObject);
    procedure cmbFiltroChange(Sender: TObject);
    procedure grdLoteriaTitleClick(Column: TColumn);
    procedure Image2Click(Sender: TObject);
    procedure rbtLotoManiaClick(Sender: TObject);
    procedure rbtLotoFacilClick(Sender: TObject);
    procedure imgTendenciasClick(Sender: TObject);
    procedure Excluiresteregistro1Click(Sender: TObject);
    procedure imgAddJogoClick(Sender: TObject);
    procedure imgJogosClick(Sender: TObject);
    procedure grdLoteriaCellClick(Column: TColumn);
    procedure rbtMegaSenaClick(Sender: TObject);

  private
    LotoFacil : TLotoFacil;
    LotoMania : TLotoMania;
    MegaSena : TMegaSena;

  public
    { Public declarations }
  end;

var
  FormLoteria: TFormLoteria;

implementation

uses Math, DMConexao, uConstantes, uMsg, uComum;

{$R *.dfm}

procedure TFormLoteria.FormShow(Sender: TObject);
var i: integer;
begin
  LotoFacil := TLotoFacil.Create;
  LotoFacil.IniciarDataSets;
  LotoMania := TLotoMania.Create;
  LotoMania.IniciarDataSets;
  MegaSena := TMegaSena.Create;
  MegaSena.IniciarDataSets;

  pgcLoteria.ActivePageIndex := 0;
  if DM_Conexao.bConectado then
    sbarMensagens.Panels[0].Text := ' Conectado - BD'
  else
  begin
    sbarMensagens.Panels[0].Text := 'Desconectado - BD';
    fnMsg(tpErroConectarBD);
  end;
  sbarMensagens.Panels[2].Text := ' Versão: ' + getVersaoExe(Application.ExeName);
  sbarMensagens.Panels[1].Text := ' DtCompilação: ' + DateTimeToStr(getDtCompilacao);

  Version.Caption := 'Estatísticas da Loteria: ' + getVersaoExe(Application.ExeName);
  lblSistemaOperacional.Caption := 'SO: ' + GetWindowsSO;
  lblHardware.Caption := 'Mémoria: ' + getMbRam;
  //IP.Caption := 'IP: ' + GetIP + ' - PCNome: ' + getComputerName;
  IP.Caption := 'PCNome: ' + getComputerName;
  i := FileOpen(fnNomeExe, fmShareDenyNone);
  lblDtCriacaoExe.Caption :=  'Compilação: ' + FormatDateTime('dd/mm/yyyy hh:mm:ss', FileDateToDateTime(FileGetDate(i)));
  lblFbClient.Caption := 'fbclient.dll: ' + getVersaoExe(getDir + 'fbclient.dll');

  rbtMegaSena.Checked := True;
  imgCarregarClick(sender);
end;

procedure TFormLoteria.imgAddJogoClick(Sender: TObject);
begin
  if rbtLotoFacil.Checked then
  begin
//    Application.CreateForm(TFormNovoJogo, FormNovoJogo);
  //  FormNovoJogo.prInciarlizarForm(True);
    //FormNovoJogo.ShowModal;
  end
  else
    fnMsg(tpOPC_N_DISPONIVEL);
end;

procedure TFormLoteria.imgCarregarClick(Sender: TObject);
  procedure prCarregarLotoFacil;
  var i: integer;
    function fnGetSQL: String;
    begin
      case cmbFiltro.ItemIndex of
        0:Result := SQL_SELECT_LOTOFACIL;
        1:Result := SQL_SELECT_LOTOFACIL_10;
        2:Result := SQL_SELECT_LOTOFACIL_15;
        3:Result := SQL_SELECT_LOTOFACIL_20;
        4:Result := SQL_SELECT_LOTOFACIL_25;
        5:Result := SQL_SELECT_LOTOFACIL_30;
       end;
    end;
  begin
    with TFDQuery.create(nil) do
    try
      Connection := DM_Conexao.DBLoteria;
      SQL.Text := fnGetSQL;
      Open;
      Lotofacil.cdsLotoFacil.EmptyDataSet;
      if IsEmpty then
      begin
        fnMsg(tpNExisteJogos);
        Exit;
      end;
      Gauge1.Progress := 0;
      FetchAll;
      Gauge1.MaxValue := RecordCount;
      Gauge1.MinValue := 0;
      application.ProcessMessages;
      while not Eof do
      begin
        Lotofacil.cdsLotoFacil.Append;
        Lotofacil.cdsLotoFacil.FieldByName('concurso_lotofacil_id').AsInteger := FieldByName('concurso_lotofacil_id').AsInteger;
        Lotofacil.cdsLotoFacil.FieldByName('dt_sorteio').ASDateTime := FieldByName('DT_SORTEIO').ASDateTime;
        for i := 1 to NUM_MINDEZENAS do
          if i<=9 then
            Lotofacil.cdsLotoFacil.FieldByName('Bola0'+IntToStr(i)).AsInteger := FieldByName('Bola0'+IntToStr(i)).AsInteger
          else
            Lotofacil.cdsLotoFacil.FieldByName('Bola'+IntToStr(i)).AsInteger := FieldByName('Bola'+IntToStr(i)).AsInteger;
        Lotofacil.cdsLotoFacil.Post;
        Gauge1.Progress := Gauge1.Progress + 1;
        Next;
        application.ProcessMessages;
      end;
    finally
      Free;
      pgcLoteria.ActivePageIndex := 0;
      Lotofacil.cdsDezenas.EmptyDataSet;
      Lotofacil.cdsLotoFacil.IndexName := 'idxConcurso_LotoFacil_ID';
      Lotofacil.cdsLotoFacil.Last;
    end;
  end;

  procedure prCarregarLotoMania;
  var i: integer;
    function fnGetSQL: String;
    begin
      case cmbFiltro.ItemIndex of
        0:Result := SQL_SELECT_LOTOMANIA;
        1:Result := SQL_SELECT_LOTOMANIA_10;
        2:Result := SQL_SELECT_LOTOMANIA_15;
        3:Result := SQL_SELECT_LOTOMANIA_20;
        4:Result := SQL_SELECT_LOTOMANIA_25;
        5:Result := SQL_SELECT_LOTOMANIA_30;
       end;
    end;
  begin
    with TFDQuery.create(nil) do
    try
      Connection := DM_Conexao.DBLoteria;
      SQL.Text := fnGetSQL;
      Open;
      LotoMania.cdsLotoMania.EmptyDataSet;
      if IsEmpty then
      begin
        fnMsg(tpNExisteJogos);
        Exit;
      end;
      Gauge1.Progress:= 0;
      FetchAll;
      Gauge1.MaxValue := RecordCount;
      Gauge1.MinValue := 0;
      application.ProcessMessages;
      while not Eof do
      begin
        LotoMania.cdsLotoMania.Append;
        LotoMania.cdsLotoMania.FieldByName('concurso_lotomania_id').AsInteger := FieldByName('concurso_lotomania_id').AsInteger;
        LotoMania.cdsLotoMania.FieldByName('dt_sorteio').ASDateTime := FieldByName('DT_SORTEIO').ASDateTime;
        for i := 1 to NUM_MINDEZENASLOTOMANIA do
          if i<=9 then
            LotoMania.cdsLotoMania.FieldByName('Bola0'+IntToStr(i)).AsInteger := FieldByName('Bola0'+IntToStr(i)).AsInteger
          else
            LotoMania.cdsLotoMania.FieldByName('Bola'+IntToStr(i)).AsInteger := FieldByName('Bola'+IntToStr(i)).AsInteger;
        LotoMania.cdsLotoMania.Post;
        Gauge1.Progress := Gauge1.Progress + 1;
        Next;
        application.ProcessMessages;
      end;
    finally
      Free;
      pgcLoteria.ActivePageIndex := 0;
      LotoMania.cdsDezenas.EmptyDataSet;
      LotoMania.cdsLotoMania.IndexName := 'idxConcurso_LotoMania_ID';
      LotoMania.cdsLotoMania.Last;
    end;
  end;

  procedure prCarregarMegaSena;
  var i: integer;
    function fnGetSQL: String;
    begin
      case cmbFiltro.ItemIndex of
        0:Result := SQL_SELECT_MEGASENA;
        1:Result := SQL_SELECT_MEGASENA_10;
        2:Result := SQL_SELECT_MEGASENA_15;
        3:Result := SQL_SELECT_MEGASENA_20;
        4:Result := SQL_SELECT_MEGASENA_25;
        5:Result := SQL_SELECT_MEGASENA_30;
        6:Result := SQL_SELECT_MEGASENA_40;
        7:Result := SQL_SELECT_MEGASENA_50;
        8:Result := SQL_SELECT_MEGASENA_60;
       end;
    end;
  begin
    with TFDQuery.create(nil) do
    try
      Connection := DM_Conexao.DBLoteria;
      SQL.Text := fnGetSQL;
      Open;
      MegaSena.cdsMegaSena.EmptyDataSet;
      if IsEmpty then
      begin
        fnMsg(tpNExisteJogos);
        Exit;
      end;
      Gauge1.Progress:= 0;
      FetchAll;
      Gauge1.MaxValue := RecordCount;
      Gauge1.MinValue := 0;
      application.ProcessMessages;
      while not Eof do
      begin
        MegaSena.cdsMegaSena.Append;
        MegaSena.cdsMegaSena.FieldByName('concurso_megasena_id').AsInteger := FieldByName('concurso_megasena_id').AsInteger;
        MegaSena.cdsMegaSena.FieldByName('dt_sorteio').ASDateTime := FieldByName('DT_SORTEIO').ASDateTime;
        for i := 1 to NUM_MINDEZENASMEGASENA do
          MegaSena.cdsMegaSena.FieldByName('Bola0'+IntToStr(i)).AsInteger := FieldByName('Bola0'+IntToStr(i)).AsInteger;

        MegaSena.cdsMegaSena.Post;
        Gauge1.Progress := Gauge1.Progress + 1;
        Next;
        application.ProcessMessages;
      end;
    finally
      Free;
      pgcLoteria.ActivePageIndex := 0;
      MegaSena.cdsDezenas.EmptyDataSet;
      MegaSena.cdsMegaSena.IndexName := 'idxConcurso_MegaSena_ID';
      MegaSena.cdsMegaSena.Last;
    end;
  end;
begin
  try
    if not DM_Conexao.bConectado then
    begin
      fnMsg(tpModoDesconectado);
      exit;
    end;
    mmoSeqs.Lines.Clear;
    mmoAtrasos.Lines.Clear;
    DM_Conexao.DBLoteria.Connected := False;
    DM_Conexao.DBLoteria.Connected := True;

    if rbtLotoFacil.Checked then
      prCarregarLotoFacil
    else if rbtLotoMania.Checked then
      prCarregarLotoMania
    else
      prCarregarMegasena;
  except
    fnMsg(tpErroAoCarregar)
  end;
end;

procedure TFormLoteria.imgImportarClick(Sender: TObject);
var
  ArqTexto : TextFile;
  sLinha : String;
  Lista: TStringList;
begin
  if rbtLotoFacil.Checked then
    OpenDialog.Filter := ARQUIVO_LOTOFACIL
  else if rbtLotoMania.Checked then
    OpenDialog.Filter := ARQUIVO_LOTOMANIA
  else
    OpenDialog.Filter := ARQUIVO_MEGASENA;

  LotoFacil.cdsDezenas.EmptyDataSet;
  LotoMania.cdsDezenas.EmptyDataSet;
  MegaSena.cdsDezenas.EmptyDataSet;
  pgcLoteria.ActivePageIndex := 0;

  OpenDialog.InitialDir := getDir+'Arquivos';

  if OpenDialog.execute then
  begin
    try
      Gauge1.Progress := 0;
      Gauge1.MaxValue := 0;
      Lista := TStringList.create;
      Lista.LoadFromFile(OpenDialog.FileName);
      Lista.SaveToFile(getDir+DIRETORIO_TEMP);
    finally
      FreeAndNil(Lista);
    end;
    Gauge1.MinValue := 0;
    Gauge1.MaxValue := getLinhasArq;
    Application.ProcessMessages;
    AssignFile(ArqTexto, getDir+DIRETORIO_TEMP);
    Reset(ArqTexto);

    if rbtLotoFacil.Checked then
    begin
      {Try
        LotoFacil.cdsLotoFacil.DisableControls;
        while not Eof(ArqTexto) do
        begin
          ReadLn(ArqTexto, sLinha);
          Application.ProcessMessages;
          try
            //if ( pos('<td rowspan="22', sLinha ) > 0 ) then
              //showmessage('ddd');
            LotoFacil.getHtmlLotoFacil(sLinha);
          except
            //fnMsg(tpErroAoCarregar)
            showmessage('erro na linha: ' + slinha);
          end;
          Gauge1.progress := Gauge1.progress + 1;
        end;
      finally
        Lotofacil.cdsLotoFacil.Cancel;
        CloseFile(ArqTexto);
        LotoFacil.cdsLotoFacil.EnableControls;
      end;}

      Try
        MegaSena.cdsMegaSena.DisableControls;
        while not Eof(ArqTexto) do
        begin
          ReadLn(ArqTexto, sLinha);
          Application.ProcessMessages;
          LotoFacil.getArquivoCsv(sLinha);
          Gauge1.progress := Gauge1.progress + 1;
        end;
      finally
        MegaSena.cdsMegaSena.Cancel;
        MegaSena.cdsMegaSena.EnableControls;
        CloseFile(ArqTexto);
      end;
    end;

    if rbtLotoMania.Checked then
    begin
      Try
        LotoMania.cdsLotoMania.DisableControls;
        while not Eof(ArqTexto) do
        begin
          ReadLn(ArqTexto, sLinha);
          Application.ProcessMessages;
          LotoMania.getHtmlLotoMania(sLinha);
          Gauge1.progress := Gauge1.progress + 1;
        end;
      finally
        LotoMania.cdsLotoMania.Cancel;
        LotoMania.cdsLotoMania.EnableControls;
        CloseFile(ArqTexto);
      end;
    end;

    if rbtMegaSena.Checked then
    begin
      Try
        MegaSena.cdsMegaSena.DisableControls;
        while not Eof(ArqTexto) do
        begin
          ReadLn(ArqTexto, sLinha);
          Application.ProcessMessages;
          MegaSena.getArquivoCsv(sLinha);
          Gauge1.progress := Gauge1.progress + 1;
        end;
      finally
        MegaSena.cdsMegaSena.Cancel;
        MegaSena.cdsMegaSena.EnableControls;
        CloseFile(ArqTexto);
      end;
    end;

    if DM_Conexao.DBLoteria.Connected then
      if fnMsg(tpDesejaImpOArq) then
      begin
        DM_Conexao.DBLoteria.Connected := False;
        DM_Conexao.DBLoteria.Connected := True;
        try
          DM_Conexao.qryAux.Connection := DM_Conexao.DBLoteria;
          if rbtLotoFacil.Checked then
            LotoFacil.setHtmlLotoFacil
          else if rbtLotoMania.Checked then
            LotoMania.setHtmlLotoMania
          else
            megasena.setArquivoCsv;
        except
          fnMsg(tpErroAoImpArq);
        end;
        fnMsg(tpArqImpSucesso);
      end;
  end;
end;

procedure TFormLoteria.imgJogosClick(Sender: TObject);
var iDez25: array[1..25] of integer;
  i,k: Integer;
  sJogo: String;
  procedure ZerarVetor(edt: TEdit);
  var j : integer;
  begin
    if edt.Text <> '' then
      for j := 1 to 25 do
        if iDez25[j] = StrToInt(edt.Text) then
          iDez25[j] := 0;
  end;
begin
	showmessage('Módulo em manutenção!! a idéia é excluir dezenas e gerar jogos automaticos.');
	
	for i:= 1 to 25 do
    iDez25[i] := i;

  mmoJogos.Lines.Clear;

  ZerarVetor(edt01);
  ZerarVetor(edt02);
  ZerarVetor(edt03);
  ZerarVetor(edt04);
  ZerarVetor(edt05);
  ZerarVetor(edt06);
  ZerarVetor(edt07);
  ZerarVetor(edt08);
  ZerarVetor(edt09);
  ZerarVetor(edt10);

  for k := 1 to 11 do
  begin
    sJogo := '';
    for i:= 1 to 25 do
    begin
      if iDez25[i] > 0 then
        if i = 1 then
          sJogo := sJogo + IntToStr(iDez25[i])
        else
          sJogo := sJogo + ', ' + IntToStr(iDez25[i]);
    end;
    mmoJogos.Lines.add('Ln '+ FormatFloat('00',k)+ ': '+sJogo);
  end;
end;

procedure TFormLoteria.imgCarregarMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  shpSelecao.Top := TImage(Sender).Top-3;
  shpSelecao.Left := TImage(Sender).Left-3;
  shpSelecao.Parent := TImage(Sender).Parent;
  shpSelecao.SendToBack;
  sbarMensagens.Panels[3].Text := '>> ' + TImage(Sender).Hint;
end;

procedure TFormLoteria.imgLimparClick(Sender: TObject);
begin
  if not DM_Conexao.bConectado then
  begin
    fnMsg(tpModoDesconectado);
    exit;
  end;

  if rbtLotoFacil.Checked then
  begin
    if Lotofacil.cdsLotoFacil.IsEmpty then
    begin
      fnMsg(tpCarregueOsDadosOuImp);
      Exit;
    end;
  end
  else
  begin
    if LotoMania.cdsLotoMania.IsEmpty then
    begin
      fnMsg(tpCarregueOsDadosOuImp);
      Exit;
    end;
  end;

  if fnMsg(tpLimparBD) then
  begin
    DM_Conexao.DBLoteria.Connected := False;
    DM_Conexao.DBLoteria.Connected := True;
    Lotofacil.cdsLotoFacil.EmptyDataSet;
    with TFDQuery.create(nil) do
    try
      Connection := DM_Conexao.DBLoteria;
      Close;
      if rbtLotoFacil.Checked then
        SQL.Text := SQL_DELETE_LOTOFACIL
      else
        SQL.Text := SQL_DELETE_LOTOMANIA;
      ExecSQL;
      fnMsg(tpLimpezaEfetuada);
    finally
      Free;
    end;
  end;
end;

procedure TFormLoteria.grdLoteriaCellClick(Column: TColumn);
var i, j: integer;
begin
  mmoOrdem.Clear;
  mmoNSairam.Clear;
  mmoLog.Clear;
  mmoOrdem.Lines.Add('<<Dezenas que saíram>>');
  mmoNSairam.Lines.Add('<<Dezenas que não saíram>>');
  if rbtLotoFacil.Checked then
  begin
    mmoOrdem.Lines.Text := LotoFacil.getJogo(False);
    mmoNSairam.Lines.Text := LotoFacil.getJogo(True);
    LotoFacil.getQtdParImpar(i,j);
  //  mmoLog.Lines.Add(LotoFacil.ge);
    mmoLog.Lines.Add(
      'Entre 1 e 25 Temos: 13 Dezenas Ímpares e 12 Dezenas Pares.'+sLinebreak +
      ' -- Impares sorteadas: '+IntToStr(j)+' -- Pares sorteadas: '+IntToStr(i));
  end
  else if rbtLotoMania.Checked then
  begin
    mmoOrdem.Lines.Text := LotoMania.getJogo(False);
    mmoNSairam.Lines.Text := LotoMania.getJogo(True);
  end
  else
  begin
    mmoOrdem.Lines.Text := MegaSena.getJogo(False);
    mmoNSairam.Lines.Text := MegaSena.getJogo(True);
  end;
end;

procedure TFormLoteria.imgLimpaJogoClick(Sender: TObject);
var i:integer;
begin
  for i := ComponentCount -1 downto 0 do
    if Components[i] is TEdit then
      TEdit(Components[i]).Clear;
end;

procedure TFormLoteria.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if Assigned(LotoFacil) then
    Lotofacil.Free;
  if Assigned(LotoMania) then
    LotoMania.Free;
end;

procedure TFormLoteria.cmbFiltroChange(Sender: TObject);
begin
  imgCarregarClick(Sender);
end;

procedure TFormLoteria.Excluiresteregistro1Click(Sender: TObject);
begin
  if not DM_Conexao.bConectado then
  begin
    fnMsg(tpModoDesconectado);
    exit;
  end;

  if rbtLotoFacil.Checked then
  begin
    if LotoFacil.cdsLotoFacil.IsEmpty then
      exit;
    if fnMsg(tpExcluirRegistro) then
    begin
      try
        LotoFacil.ExcluirJogo(LotoFacil.cdsLotoFacil.FieldByName('concurso_lotofacil_id').AsString);
      finally
        fnMsg(tpOPERACAOSUCESSO);
        FormLoteria.imgCarregarClick(Sender);
      end;
    end;
  end
  else
    fnMsg(tpOPC_N_DISPONIVEL);
end;

procedure TFormLoteria.grdLoteriaTitleClick(Column: TColumn);
begin
  if Column.FieldName = 'Concurso_LotoFacil_ID' then
    Lotofacil.cdsLotoFacil.IndexName := 'idxConcurso_LotoFacil_ID';
end;

procedure TFormLoteria.Image2Click(Sender: TObject);
begin
  fnMsg(tpManutencao);
end;

procedure TFormLoteria.rbtLotoManiaClick(Sender: TObject);
begin
  grdLoteria.DataSource := LotoMania.dsLotoMania;
  cmbFiltro.ItemIndex := 5;
  mmoSeqs.Lines.Clear;
  mmoAtrasos.Lines.Clear;
  mmoOrdem.Lines.Clear;
  mmoNSairam.Lines.Clear;
end;

procedure TFormLoteria.rbtMegaSenaClick(Sender: TObject);
begin
  grdLoteria.DataSource := MegaSena.dsMegaSena;
  cmbFiltro.ItemIndex := 1;
  mmoSeqs.Lines.Clear;
  mmoAtrasos.Lines.Clear;
  mmoOrdem.Lines.Clear;
  mmoNSairam.Lines.Clear;
end;

procedure TFormLoteria.rbtLotoFacilClick(Sender: TObject);
begin
  grdLoteria.DataSource := LotoFacil.dsLotoFacil;
  cmbFiltro.ItemIndex := 1;
  mmoSeqs.Lines.Clear;
  mmoAtrasos.Lines.Clear;
  mmoOrdem.Lines.Clear;
  mmoNSairam.Lines.Clear;
end;

procedure TFormLoteria.imgTendenciasClick(Sender: TObject);
var
  i,j : integer;
  sBola: String;
begin
  mmoSeqs.Lines.Clear;
  mmoAtrasos.Lines.Clear;

  if rbtLotoFacil.Checked then
  begin
    if Lotofacil.cdsLotoFacil.IsEmpty then
    begin
      fnMsg(tpCarregueOsDadosOuImp);
      Exit;
    end;
  end;

  if rbtLotoMania.Checked then
  begin
    if LotoMania.cdsLotoMania.IsEmpty then
    begin
      fnMsg(tpCarregueOsDadosOuImp);
      Exit;
    end;
  end;

  if rbtMegaSena.Checked then
  begin
    if MegaSena.cdsMegaSena.IsEmpty then
    begin
      fnMsg(tpCarregueOsDadosOuImp);
      Exit;
    end;
  end;

  if rbtLotoFacil.Checked then
    if Lotofacil.cdsLotoFacil.RecordCount <> 10 then
    begin
      fnMsg(tpRESTRICAO_LOTOFACIL);
      exit;
    end;

  if rbtLotoMania.Checked then
    if LotoMania.cdsLotoMania.RecordCount <> 30 then
    begin
      fnMsg(tpRESTRICAO_LOTOMANIA);
      exit;
    end;

  if rbtMegaSena.Checked then
    if not (MegaSena.cdsMegaSena.RecordCount in [30,40,50,60]) then
    begin
      fnMsg(tpRESTRICAO_MEGASENA);
      exit;
    end;

  if rbtLotoFacil.Checked then
  begin
    mmoSeqs.lines.Text := LotoFacil.getSequencia;
    mmoAtrasos.lines.Text := LotoFacil.getAtrasos;
    //mmoAtrasos.lines.Text := LotoFacil.getQtdVezDezenasSairam;
    //mmoDesdobramento.lines.Text := LotoFacil.getQtdVezesDezenaSaiu;
    //mmoDesdobramento.lines.ADD(LotoFacil.Sequencia);
    //mmoDesdobramento.lines.ADD(LotoFacil.Atrasos);
  end
  else if rbtLotoMania.Checked then
  begin
    mmoSeqs.lines.Text := LotoMania.getSequencia;
    //mmoJogos.lines.Text := mmoJogos.lines.Text + LotoMania.get;
    mmoAtrasos.lines.Text := LotoMania.getAtrasos;
  end
  else if rbtMegaSena.Checked then
  begin
    if cmbFiltro.text = '30 últ. jogos' then
    begin
      mmoSeqs.lines.Text := MegaSena.getSequencia;
    end;

    {if cmbFiltro.text = '50 últ. jogos' then
    begin
      mmoAtrasos.lines.Text := MegaSena.getSequencia50;
    end;  }


    if cmbFiltro.text = '30 últ. jogos' then
      mmoAtrasos.lines.Text := MegaSena.getAtrasos
    else if cmbFiltro.text = '40 últ. jogos' then
      mmoAtrasos.lines.Text := MegaSena.getAtrasos40
    else if cmbFiltro.text = '50 últ. jogos' then
      mmoAtrasos.lines.Text := MegaSena.getAtrasos50
    else if cmbFiltro.text = '60 últ. jogos' then
      mmoAtrasos.lines.Text := MegaSena.getAtrasos60;
  end;
end;

end.
