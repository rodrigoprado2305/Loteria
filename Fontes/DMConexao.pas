unit DMConexao;

interface

uses
  SysUtils, Classes, Forms,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Comp.Client, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Phys.IBBase, FireDAC.Phys.FB,
  Data.DB, FireDAC.Phys.FBDef;

type
  TDM_Conexao = class(TDataModule)
    DBLoteria: TFDConnection;
    spLotofacil: TFDStoredProc;
    qryAux: TFDQuery;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    spMegaSena: TFDStoredProc;
    procedure DataModuleCreate(Sender: TObject);
    procedure FDPhysFBDriverLink1DriverCreated(Sender: TObject);
  private
    { Private declarations }
    procedure setConexao;
  public
    bConectado: Boolean;
    { Public declarations }
  end;

var
  DM_Conexao: TDM_Conexao;

implementation

Uses uComum, uConstantes, uMsg;

{$R *.dfm}

{ TDM_Conexao }

procedure TDM_Conexao.FDPhysFBDriverLink1DriverCreated(Sender: TObject);
begin
	TFDPhysFBDriverLink(Sender).VendorLib := ExtractFilePath(ParamStr(0)) + 'fbclient.dll';
end;

procedure TDM_Conexao.setConexao;
begin
  Try
    DBLoteria.Connected := False;
    //DBLoteria.DatabaseName := getCaminhoBD;
    DBLoteria.Params.Values['DataBase'] := getCaminhoBD;
    DBLoteria.Connected := True;
    bConectado := true;
  except
    bConectado := False;
  end;
end;

procedure TDM_Conexao.DataModuleCreate(Sender: TObject);
begin
  setConexao;
end;

end.
