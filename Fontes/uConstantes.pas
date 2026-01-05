unit uConstantes;

interface

const
  DIRETORIO_TEMP = 'Arquivos\ArqTemp.txt';
  IMGS_CARREGANDO = 'Imgs\Carregando.gif';
  LOTERIA = 'LOTERIA';
  LOTERIA_BD = 'LOTERIA.FDB';
  LOCALHOST = 'LOCALHOST:';  
  CONFIG_INI = 'Config.ini';
  NUM_REGISTROS_10 = 10;
  NUM_REGISTROS_30 = 30;
  NUM_REGISTROS_40 = 40;
  NUM_REGISTROS_50 = 50;
  NUM_REGISTROS_60 = 60;

  //----------------==========
  //----------------==========  LOTO FACIL
  //----------------==========
  TEIMOSINHA20: array[1..20] of Integer = (01,02,03,04,05,06,09,11,12,13,14,15,16,19,20,21,22,23,24,25);
  TEIMOSINHA18: array[1..18] of Integer = (01,02,03,04,07,08,10,11,13,14,15,16,18,19,21,22,24,25);
  NUM_MINDEZENAS = 15;
  NUM_MAXDEZENAS = 25;
  //ARQUIVO_LOTOFACIL = 'D_LOTFAC.htm|D_LOTFAC.htm';
  ARQUIVO_LOTOFACIL = 'arquivo_lotofacil.csv|arquivo_lotofacil.csv';
  //--=-=-=-= SQL
  SQL_SELECT_LOTOFACIL = ' select * from vLOTOFACIL order by Concurso_LotoFacil_ID ';
  SQL_SELECT_LOTOFACIL_10 = ' select first 10 * from vLOTOFACIL order by Concurso_LotoFacil_ID desc ';
  SQL_SELECT_LOTOFACIL_15 = ' select first 15 * from vLOTOFACIL order by Concurso_LotoFacil_ID desc ';
  SQL_SELECT_LOTOFACIL_20 = ' select first 20 * from vLOTOFACIL order by Concurso_LotoFacil_ID desc ';
  SQL_SELECT_LOTOFACIL_25 = ' select first 25 * from vLOTOFACIL order by Concurso_LotoFacil_ID desc ';
  SQL_SELECT_LOTOFACIL_30 = ' select first 30 * from vLOTOFACIL order by Concurso_LotoFacil_ID desc ';
  SQL_SELECT_MAX_CONCURSO = ' select max(Concurso_LotoFacil_ID) from LOTOFACIL ';
  SQL_DELETE_LOTOFACIL = 'delete from lotofacil';

  //----------------==========
  //----------------==========  LOTO MANIA
  //----------------==========
  NUM_MINDEZENASLOTOMANIA = 20;
  NUM_MAXDEZENASLOTOMANIA = 100;
  ARQUIVO_LOTOMANIA = 'D_LOTMAN.htm|D_LOTMAN.htm';
  //--=-=-=-= SQL
  SQL_SELECT_LOTOMANIA = ' select * from LOTOMANIA order by concurso_LOTOMANIA_id ';
  SQL_SELECT_LOTOMANIA_10 = ' select first 10 * from LOTOMANIA order by concurso_LOTOMANIA_id desc ';
  SQL_SELECT_LOTOMANIA_15 = ' select first 15 * from LOTOMANIA order by concurso_LOTOMANIA_id desc ';
  SQL_SELECT_LOTOMANIA_20 = ' select first 20 * from LOTOMANIA order by concurso_LOTOMANIA_id desc ';
  SQL_SELECT_LOTOMANIA_25 = ' select first 25 * from LOTOMANIA order by concurso_LOTOMANIA_id desc ';
  SQL_SELECT_LOTOMANIA_30 = ' select first 30 * from LOTOMANIA order by concurso_LOTOMANIA_id desc ';
  SQL_SELECT_MAX_CONCURSOLOTOMANIA = ' select max(concurso_LOTOMANIA_id) from LOTOMANIA ';
  SQL_DELETE_LOTOMANIA = 'delete from LOTOMANIA';
  SQL_INSERT_LOTOMANIA =
      ' insert into lotomania ( concurso_LOTOMANIA_id, dt_sorteio, ' +
      '   bola01, bola02, bola03, bola04, bola05, bola06, ' +
      '   bola07, bola08, bola09, bola10, bola11, bola12, ' +
      '   bola13, bola14, bola15, bola16, bola17, bola18, bola19, bola20 ' +
      ' ) values ( :concurso_LOTOMANIA_id, :dt_sorteio, ' +
      '   :bola01, :bola02, :bola03, :bola04, :bola05, :bola06, ' +
      '   :bola07, :bola08, :bola09, :bola10, :bola11, :bola12, ' +
      '   :bola13, :bola14, :bola15, :bola16, :bola17, :bola18, :bola19, :bola20) ';

  //----------------==========
  //----------------==========  mega sena
  //----------------==========
  NUM_MINDEZENASMEGASENA = 6;
  NUM_MAXDEZENASMEGASENA = 60;
  ARQUIVO_MEGASENA = 'arquivo_megasena.csv|arquivo_megasena.csv';
  //--=-=-=-= SQL
  SQL_SELECT_MEGASENA = ' select * from MEGASENA order by concurso_MEGASENA_id ';
  SQL_SELECT_MEGASENA_10 = ' select first 10 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_15 = ' select first 15 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_20 = ' select first 20 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_25 = ' select first 25 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_30 = ' select first 30 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_40 = ' select first 40 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_50 = ' select first 50 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MEGASENA_60 = ' select first 60 * from MEGASENA order by concurso_MEGASENA_id desc ';
  SQL_SELECT_MAX_CONCURSOMEGASENA = ' select max(concurso_MEGASENA_id) from MEGASENA ';
  SQL_DELETE_MEGASENA = 'delete from MEGASENA';
  SQL_INSERT_MEGA =
      ' insert into MEGASENA ( concurso_MEGASENA_id, dt_sorteio, ' +
      '   bola01, bola02, bola03, bola04, bola05, bola06 ' +
      ' ) values ( :concurso_MEGASENA_id, :dt_sorteio, ' +
      '   :bola01, :bola02, :bola03, :bola04, :bola05, :bola06 ) ';
  //--=-=-=-= msgs
  MSG_ERRO_AO_CARREGAR = 'Erro ao carregar os dados!';
  MSG_N_EXISTE_JOGOS = 'Não existe jogos no banco, Importe as informações!';
  MSG_DESEJA_IMP_O_ARQ = 'Arquivo carregado com sucesso, Deseja importar este arquivo?';
  MSG_ERRO_AO_IMPORTAR = 'Erro ao importar!';
  MSG_ARQ_IMP_SUCESSO = 'Arquivo importado com sucesso!';
  MSG_LIMPAR_BD = 'Deseja limpar o banco?';
  MSG_LIMPEZA_EFETUADA = 'Limpeza efetuada com sucesso!';
  MSG_CARREGUE_OU_IMP = 'Carregue os dados antes ou Importe as informações!';
  MSG_VALIDAR_JOGO_ATUAL = 'Para validar o jogo atual, preencha todos as 15 dezenas!';
  MSG_INTER_INI_MAIOR_Q_FINAL = 'Intervalor inicial maior que o final. Ação cancelada!';
  MSG_INTER_MINIMO = 'Intervalo deve conter no minimo 16 numeros. Ex: De 1 à 17, ou 2 à 18.';
  MSG_ERRO_CONECTAR_BD = 'Ocorreu um erro ao conectar-se no banco de dados. Sistema ficará em modo Offline.';
  MSG_DESCONECTADO = 'Esta opção só funciona em modo conectado.';
  MSG_CARREGUE_ESTATISTICAS = 'Carregue as estatísticas antes de efetuar o desdobramento!';
  MSG_MANUTENCAO = 'Módulo em manutenção!';
  MSG_RESTRICAO_LOTOFACIL = 'Para cálculo de têndencias,'+#13+' o filtro dos últimos jogos deve estar em: "10 últ jogos".';
  MSG_RESTRICAO_LOTOMANIA = 'Para cálculo de têndencias,'+#13+' o filtro dos últimos jogos deve estar em: "30 últ jogos".';
  MSG_RESTRICAO_MEGASENA = 'Para cálculo de têndencias,'+#13+' o filtro dos últimos jogos deve estar em: "30, 40, 50 ou 60 últ jogos".';
  MSG_OPERACAOSUCESSO = 'Operação concluída com sucesso!';
  MSG_DESEJA_EXCLUIR_O_REG = 'Tem certeza que deseja excluir este concurso?';
  MSG_OPC_N_DISPONIVEL = 'Opção não disponível para este módulo!';

implementation

end.
