//
//
//
//------------------------------------------
import 'dart:convert';
import 'package:nexel/comunicacao_api/get/get_pesquisar_mensagem_lista_chat.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';

//
//
//
//------------------------------------------
Future<String> buscarChatListServidorAtualizarSqlite({required String chatSelecionadoCodRecord})
async {
  //
  try {
    //
    //
    String sql = '''select cod_record_chat                        
                      from tb_chat_list
                      where cod_record_user = ?
                   ''';

    List<dynamic> parametros = [usuario.codRecord];

    var listaCodRecordSqlite = await SqliteCrud.selectSqlite(
      sql: sql,
      parametros: parametros, //
    );

    String listaCodRecordApi = await pesquisarMensagemListaChat(chatSelecionadoCodRecord: chatSelecionadoCodRecord);

    if (listaCodRecordApi == 'autenticacao_token' ) {
      return 'autenticacao_token';
    }

    if (listaCodRecordApi == 'erro') return 'erro';

    List<dynamic> jsonApi = jsonDecode(listaCodRecordApi);

    // 3. Extrair os IDs de cada lista
    final idsLocal = listaCodRecordSqlite.map((item) => item['cod_record_chat']).toSet();
    final idsApi = jsonApi.map((item) => item['cod_record_chat']).toSet();
    final idsParaRemover = idsLocal.difference(idsApi);

    if (idsParaRemover.isNotEmpty) {
      await SqliteCrud.excluirChatList(idsParaRemover);
    }

    if (jsonApi.isNotEmpty) {

      await SqliteCrud.insertChatList(chatList: jsonApi);

    }

    return 'ok';
    //
  } catch (e) {
    print('erro sincronismoSqliteBancoServidor: $e');
    return 'erro';
  }
  //
}
