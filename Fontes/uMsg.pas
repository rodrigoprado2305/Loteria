unit uMsg;

interface

uses Forms, Windows, Controls;

type TMsg = (tpErroAoCarregar, tpNExisteJogos, tpDesejaImpOArq,
             tpErroAoImpArq, tpArqImpSucesso, tpCarregueOsDadosOuImp,
             tpLimparBD, tpLimpezaEfetuada, tpCarregueOuImp,
             tpValidarJogoAtual, tpInteIniMaiorQFinal, tpInterMinimo,
             tpErroConectarBD, tpModoDesconectado, tpCarregueEstatisticas,
             tpManutencao, tpRESTRICAO_LOTOFACIL, tpRESTRICAO_LOTOMANIA, tpRESTRICAO_MEGASENA,
             tpOPERACAOSUCESSO, tpExcluirRegistro, tpOPC_N_DISPONIVEL);

function fnMsg(tp: TMsg): Boolean;

implementation

uses uConstantes;

function fnMsg(tp: TMsg): Boolean;
begin
  Result := False;
  if tp = tpOPC_N_DISPONIVEL then
    Application.MessageBox(MSG_OPC_N_DISPONIVEL,LOTERIA,MB_ICONWARNING);
  if tp = tpExcluirRegistro then
    If Application.MessageBox(MSG_DESEJA_EXCLUIR_O_REG,LOTERIA,MB_YESNO) = mrYes then
      Result := True;
  if tp = tpOPERACAOSUCESSO then
    Application.MessageBox(MSG_OPERACAOSUCESSO,LOTERIA,MB_ICONINFORMATION);
  if tp = tpErroAoCarregar then
    Application.MessageBox(MSG_ERRO_AO_CARREGAR,LOTERIA,MB_ICONERROR);
  if tp = tpNExisteJogos then
    Application.MessageBox(MSG_N_EXISTE_JOGOS,LOTERIA,MB_ICONWARNING);
  if tp = tpDesejaImpOArq then
    If Application.MessageBox(MSG_DESEJA_IMP_O_ARQ,LOTERIA,MB_YESNO) = mrYes then
      Result := True;
  if tp = tpErroAoImpArq then
    Application.MessageBox(MSG_ERRO_AO_IMPORTAR,LOTERIA,MB_ICONERROR);
  if tp = tpArqImpSucesso then
    Application.MessageBox(MSG_ARQ_IMP_SUCESSO,LOTERIA,MB_ICONINFORMATION);
  if tp = tpCarregueOsDadosOuImp then
    Application.MessageBox(MSG_CARREGUE_OU_IMP,LOTERIA,MB_ICONINFORMATION);
  if tp = tpLimparBD then
    if Application.MessageBox(MSG_LIMPAR_BD,LOTERIA,MB_YESNO) = mrYes then
      Result := True;
  if tp = tpLimpezaEfetuada then
    Application.MessageBox(MSG_LIMPEZA_EFETUADA,LOTERIA,MB_ICONINFORMATION);
  if tp = tpCarregueOuImp then
    Application.MessageBox(MSG_CARREGUE_OU_IMP,LOTERIA,MB_ICONINFORMATION);
  if tp = tpValidarJogoAtual then
    Application.MessageBox(MSG_VALIDAR_JOGO_ATUAL,LOTERIA,MB_ICONINFORMATION);
  if tp = tpInteIniMaiorQFinal then
    Application.MessageBox(MSG_INTER_INI_MAIOR_Q_FINAL,LOTERIA,MB_ICONINFORMATION);
  if tp = tpInterMinimo then
    Application.MessageBox(MSG_INTER_MINIMO,LOTERIA,MB_ICONINFORMATION);
  if tp = tpErroConectarBD then
    Application.MessageBox(MSG_ERRO_CONECTAR_BD,LOTERIA,MB_ICONERROR);
  if tp = tpModoDesconectado then
    Application.MessageBox(MSG_DESCONECTADO,LOTERIA,MB_ICONWARNING);
  if tp = tpCarregueEstatisticas then
    Application.MessageBox(MSG_CARREGUE_ESTATISTICAS,LOTERIA,MB_ICONWARNING);
  if tp = tpManutencao then
    Application.MessageBox(MSG_MANUTENCAO,LOTERIA,MB_ICONEXCLAMATION);
  if tp = tpRESTRICAO_LOTOFACIL then
    Application.MessageBox(MSG_RESTRICAO_LOTOFACIL,LOTERIA,MB_ICONEXCLAMATION);
  if tp = tpRESTRICAO_LOTOMANIA then
    Application.MessageBox(MSG_RESTRICAO_LOTOMANIA,LOTERIA,MB_ICONEXCLAMATION);
  if tp = tpRESTRICAO_MEGASENA then
    Application.MessageBox(MSG_RESTRICAO_MEGASENA,LOTERIA,MB_ICONEXCLAMATION);
end;

end.
