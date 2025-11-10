


//
//
//
//-----------------------------------------------------------------
import 'dart:convert';

import 'package:nexel/comunicacao_api/get/get_lista_mensagem_usuario.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';

Future<void> buscarMensagemChatServidorAtualizarSqlite() async {
  //
  try{
    //
    String listaMensagensApi = await getListaMensagemUsuario();

    print('retorno [$listaMensagensApi]');

    if( listaMensagensApi == 'erro') return;

    List<dynamic> jsonApi = jsonDecode(listaMensagensApi);

    await SqliteCrud.insertListaMensagem(listaMensagem: jsonApi);
    //
  }catch(e){
    print('erro buscarMensagemChatServidorAtualizarSqlite: $e');
  }
  //
}