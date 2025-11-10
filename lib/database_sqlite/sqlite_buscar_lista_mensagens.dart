//
//
//
//--------------------------------------------------------
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';

Future<List<dynamic>> buscaListaMensagemSqlite({
  required String chatSelecionadoCodRecord,
  required String dataHoraUltimaMensagem, //
}) async {
  //
  try {
    String sql = '''select *
                      from tb_chat
                      where cod_record_user = ?
                      and cod_record_chat = ?
                      and dtt_record > ?
                      order by dtt_record  
                   ''';

    List<dynamic> parametros = [];
    parametros.add(usuario.codRecord);
    parametros.add(chatSelecionadoCodRecord);
    parametros.add(dataHoraUltimaMensagem);

    // busca dados na tabela tb_chat
    return await SqliteCrud.selectSqlite(
      sql: sql,
      parametros: parametros, //
    );
    //
  } catch (e) {
    return [];
  }
  //
}
