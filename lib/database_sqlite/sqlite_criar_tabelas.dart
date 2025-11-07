import 'package:nexel/database_sqlite/sqlite_crud.dart';

Future<void> criarTabelasSqlite() async {
  try {
    //
    // tabela de parametros do sistema
    String sql = '''
        CREATE TABLE IF NOT EXISTS tb_parameter (
          cod_record_user TEXT,
          val_parameter TEXT,
          val_valor TEXT
        )
      ''';
    await SqliteCrud.criarTabelaSqlite(sql);
    //
    //
    // tabela de notificacao
    sql = '''
        CREATE TABLE IF NOT EXISTS tb_notifications (
          id_record INTEGER PRIMARY KEY AUTOINCREMENT ,
          cod_record TEXT,
          cod_record_user TEXT,
          ind_type TEXT,
          des_notification  TEXT,
          ind_notificada  TEXT,
          dtt_record DATETIME,
          created_by  TEXT,
          dtt_update DATETIME,
          updated_by  TEXT,
          ind_active TEXT
        )
      ''';
    await SqliteCrud.criarTabelaSqlite(sql);

    //
    //
    // tabela de lista_chat
    sql = '''
        CREATE TABLE IF NOT EXISTS tb_chat_list (
          cod_record_user TEXT,
          cod_record_chat TEXT,
          des_chat TEXT,
          ind_grupo  TEXT,
          nome_exibicao  TEXT,          
          cod_usuario_exibicao TEXT,
          cod_record_remetente TEXT,
          val_mensagem_texto BLOB,          
          ind_tipo_mensagem TEXT,
          val_url_arquivo TEXT,
          dtt_record  DATETIME, 
          cod_record_mensagem_resposta TEXT,
          cod_record_chat_mensagem_status TEXT, 
          status_se_usuario_ja_leu TEXT, 
          profile_picture BLOB,
          qtd_mensagens_nao_lidas TEXT,
          PRIMARY KEY (cod_record_user, cod_record_chat)
        )
      ''';
    await SqliteCrud.criarTabelaSqlite(sql);


    //
    //
    // tabela de lista_chat
    sql = '''
        CREATE TABLE IF NOT EXISTS tb_chat (
          cod_record_user TEXT,
          cod_record_mensagem TEXT,
          cod_record_chat TEXT,
          cod_record_remetente TEXT,
          val_mensagem_texto BLOB,          
          ind_tipo_mensagem TEXT,
          val_url_arquivo TEXT,
          dtt_record  DATETIME, 
          cod_record_mensagem_resposta TEXT,
          cod_record_chat_mensagem_status TEXT, 
          PRIMARY KEY (cod_record_user, cod_record_mensagem )
        )
      ''';
    await SqliteCrud.criarTabelaSqlite(sql);
    //
    //


  } catch (e) {
    print('erro ao criarTabelasSqlite: $e');
  }
  //
}
