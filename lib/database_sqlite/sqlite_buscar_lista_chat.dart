//
//
//
//
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';

//
//
//
//---------------------------------------------------------
Future<List<dynamic>> buscarListaChatSqlite() async {
  //
  try {
    String sql = '''select *
                      from tb_chat_list
                      where cod_record_user = ?
                      order by dtt_record desc  
                   ''';

    // busca dados na tabela tb_chat_list
    return await SqliteCrud.selectSqlite(
      sql: sql,
      parametros: [usuario.codRecord], //
    );
  } catch (e) {
    print('erro buscarListaChatSqlite: $e');
    return [];
  }
  //
}
