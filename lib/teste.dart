//
//
//
//
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
class Teste extends StatefulWidget {
  const Teste({super.key});

  @override
  State<Teste> createState() => _TesteState();
}

class _TesteState extends State<Teste> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Globais.corBackgroundScaffold,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 150),
            ElevatedButton(
              onPressed: () {
                buscaListaChatSqlite();
              },
              child: Text('listar registros local'), //
            ),
            ElevatedButton(
              onPressed: () {
                sincronismoSqliteBancoServidor();
              },
              child: Text('listar Registros api'), //
            ),
          ],
        ),
      ),
    );
  }
}



//
//
//
void buscaListaChatSqlite() async {
  //
  try {
    //
    String sql = '''select cod_record_chat , dtt_record 
                      from tb_chat_list
                      where cod_record_user = ?
                      order by dtt_record desc  
                   ''';

    List<dynamic> parametros = ['721406B0-714B-4596-8F2F-4BEB998E8B5B'];

    bool continuarLendo = true;

    while (continuarLendo) {
      //
      List<dynamic> listaChat = await SqliteCrud.selectSqlite(
        sql: sql,
        parametros: parametros, //
      );

      for( int x = 0; x < listaChat.length ; x++ ){

        String dataMensagem = buscarDataHoraMensagemMaisNova(dataHoraRegistro: listaChat[x]['dtt_record']);

        print('cod_chat [${listaChat[x]['cod_record_chat']} - dtt_record [$dataMensagem] ');

      }

      continuarLendo = false;
      //await Future.delayed(Duration(seconds: 2));
    }
  } catch (e) {
    print('erro buscaListaChat: $e');
  }
  //
}



//
//
//
String buscarDataHoraMensagemMaisNova({required String dataHoraRegistro }){

  DateTime dttRecord = DateTime.parse(dataHoraRegistro);

  String dataAtual = DateFormat('yyyy-MM-dd').format(DateTime.now());
  String dataRecord = DateFormat('yyyy-MM-dd').format(dttRecord);
  String dataMensagemMaisRecente = DateFormat('HH:mm').format(dttRecord);

  if( dataAtual != dataRecord ){
    dataMensagemMaisRecente = DateFormat('dd/MM').format(dttRecord);
  }
  return dataMensagemMaisRecente;
}


//
//
//
void sincronismoSqliteBancoServidor() async {
  //
  try {
    //
    //
    String sql = '''select cod_record_chat                        
                      from tb_chat_list
                      where cod_record_user = ?
                   ''';

    List<dynamic> parametros = ['721406B0-714B-4596-8F2F-4BEB998E8B5B'];

    var listaCodRecordSqlite = await SqliteCrud.selectSqlite(
      sql: sql,
      parametros: parametros, //
    );

    String listaCodRecordApi = await pesquisarMensagemListaChatTeste();

    if( listaCodRecordApi != 'erro'){

      List<dynamic> jsonApi = jsonDecode(listaCodRecordApi);

      // 3. Extrair os IDs de cada lista
      final idsLocal = listaCodRecordSqlite.map((item) => item['cod_record_chat']).toSet();
      final idsApi = jsonApi.map((item) => item['cod_record_chat']).toSet();
      final idsParaRemover = idsLocal.difference(idsApi);

      if (idsParaRemover.isNotEmpty) {
        await SqliteCrud.excluirChatList(idsParaRemover);
      }

      if( jsonApi.isNotEmpty ) {
        print('vai gravar');
        String resultado = await SqliteCrud.insertChatList(chatList: jsonApi);
        print('gravou resultado $resultado');
      }

    }

    //
  } catch (e) {
    print('erro sincronismoSqliteBancoServidor: $e');
  }
  //
}


//
//
//
//
Future<String> pesquisarMensagemListaChatTeste() async {
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listamensagens';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    if (respostaServidor == 'autenticacao_token') {
    }
    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novas notificaçoes');
    }

    return respostaServidor;
  } catch (e) {
    print('erro ao pesquisar mensagem nova [$e]');
  }
  //
  return '';
} //



