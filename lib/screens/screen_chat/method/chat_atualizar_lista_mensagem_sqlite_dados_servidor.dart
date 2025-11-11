//
//
//
//-----------------------------------------------------------------
import 'dart:convert';
import 'package:nexel/comunicacao_api/get/get_lista_mensagem_usuario.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';

//
//
//
//-----------------------------------------------------------------
Future<void> buscarMensagemChatServidorAtualizarSqlite() async {
  //
  try {
    //
    String listaMensagensApi = await getListaMensagemUsuario();

    if (listaMensagensApi == 'erro' || listaMensagensApi.isEmpty ){
      print('não encontrou nenhuma mensagem para atualizar');
      return;
    }

    List<dynamic> jsonApi = jsonDecode(listaMensagensApi);

    await SqliteCrud.insertListaMensagem(listaMensagem: jsonApi);
    //
  } catch (e) {
    print('erro buscarMensagemChatServidorAtualizarSqlite: $e');
  }
  //
}