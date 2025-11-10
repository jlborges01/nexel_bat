

//
//
//
//-----------------------------------------
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//-----------------------------------------
void buscarCodigoUltimaMensagemLidaSqlite() async {
  //
  try {
    //
    String sql = '''
        select cod_record_mensagem 
        from tb_chat
        where cod_record_user = ?
        order by dtt_record desc 
        limit 1
      ''';
    List<dynamic> resposta = await SqliteCrud.selectSqlite(sql: sql, parametros: [usuario.codRecord]);
    //
    if (resposta.isNotEmpty) {
      Globais.codRecordUltimaMensagemLida = resposta[0]['cod_record_mensagem'];
    } else {
      Globais.codRecordUltimaMensagemLida = '';
    }
    //
  } catch (e) {
    print('erro buscarCodigoUltimaMensagemLida: $e');
  }
  //
}
