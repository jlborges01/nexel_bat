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


  } catch (e) {
    print('erro ao criarTabelasSqlite: $e');
  }
  //
}
