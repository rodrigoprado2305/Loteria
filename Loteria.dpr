program Loteria;

uses
  Forms,
  SysUtils,
  MidasLib,
  FrmLoteria in 'Fontes\FrmLoteria.pas' {FormLoteria},
  DMConexao in 'Fontes\DMConexao.pas' {DM_Conexao: TDataModule},
  uLotoFacil in 'Fontes\uLotoFacil.pas',
  uConstantes in 'Fontes\uConstantes.pas',
  uMsg in 'Fontes\uMsg.pas',
  uLotoMania in 'Fontes\uLotoMania.pas',
  uComum in 'Fontes\uComum.pas',
  uMegaSena in 'Fontes\uMegaSena.pas';

{$R *.res}

begin
  Application.Initialize;
  //cod splash
//  Application.CreateForm(TFormSplash, FormSplash);
//  FormSplash.pbProc.Max := 100; //inicia o progress bar para o maximo de 100
//  FormSplash.pbProc.Min := 0; //inicia o progress bar para o maximo de 100
//  FormSplash.Show; // Mostra a Formulario
//  FormSplash.refresh; // da um refresh na tela
//  FormSplash.pbProc.Position := 10;
  Application.CreateForm(TDM_Conexao, DM_Conexao);
  Application.CreateForm(TFormLoteria, FormLoteria);
  //  FormSplash.pbProc.Position := 50;
//  FormSplash.pbProc.Position := 100;
//  Sleep(500); // Coloque na Clascula Uses SysUtils,
//  FormSplash.release; // apaga a tela
//  FormSplash := nil;
  //FormLoteria.Show;
  Application.Run;
end.



