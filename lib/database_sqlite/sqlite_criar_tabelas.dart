import 'package:nexel/database_sqlite/sqlite_crud.dart';

Future<void> criarTabelasSqlite() async {
  try {
    //
    //
    String sql = '''
        CREATE TABLE IF NOT EXISTS tb_parameter (
          cod_record_user TEXT,
          val_parameter TEXT,
          val_valor TEXT
        )
      ''';

    await SqliteCrud.criarTabelaSqlite(sql);
    //
  } catch (e) {
    print('erro ao criarTabelasSqlite: $e');
  }
  //
}
