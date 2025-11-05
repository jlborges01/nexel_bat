//
//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:collection/collection.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerChat extends GetxController {
  //
  static ControllerChat get to => Get.find<ControllerChat>();

  //
  final primeiraPesquisaListaChats = true.obs;
  final gerandoListaChats = true.obs;
  final procurarNovasMensagensLista = true.obs;
  final chatListaMensagens = <Mensagem>[].obs;
  final chatSelecionadoProfile = Uint8List(0).obs;
  final chatSelecionadoNome = ''.obs;
  final chatSelecionadoIndGrupo = ''.obs;
  final erroLeitura = false.obs;
  var indiceSelecionado = -1;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    print('[ControllerChat] onInit hash=$hashCode');
    buscarParametroTamanhoFonteChat();
    Globais.chatSelecionadoCodRecord = '';
    monitoraListaNovasMensagens();
  }

  //
  //
  //
  @override
  void onClose() {
    procurarNovasMensagensLista.value = false;
    super.onClose();
  }

  //
  //
  //
  void pararLeituraListaNovasMensagens() {
    procurarNovasMensagensLista.value = false;
  }

  //
  //
  //
  void reiniciarLeituraListaNovasMensagens() {
    //monitoraListaNovasMensagens();
    procurarNovasMensagensLista.value = true;
  }

  //
  //
  //
  Future<void> monitoraListaNovasMensagens() async {
    //
    procurarNovasMensagensLista.value = true;
    primeiraPesquisaListaChats.value = true;

    //
    while (true) {
      if (procurarNovasMensagensLista.value) {
        //
        try {
          //
          // ignore: use_build_context_synchronously
          String listaMensagens = await pesquisarMensagemListaChat();

          List<Mensagem> listaTemporaria = [];

          if (listaMensagens == 'erro') {
          } else {
            //
            //
            List<dynamic> jsonMensagens = json.decode(listaMensagens);

            for (int x = 0; x < jsonMensagens.length; x++) {
              //
              Mensagem novaMensagem = Mensagem();
              novaMensagem.codRecordChat = jsonMensagens[x]['cod_record_chat'];
              novaMensagem.indGrupo = jsonMensagens[x]['ind_grupo'];
              novaMensagem.nomeExibicao = jsonMensagens[x]['nome_exibicao'];
              novaMensagem.indTipoMensagem = jsonMensagens[x]['ind_tipo_mensagem'];
              novaMensagem.valMensagemTexto = jsonMensagens[x]['val_mensagem_texto'];
              novaMensagem.dttRecord = jsonMensagens[x]['dtt_record'];
              novaMensagem.profilePicture = base64Decode(jsonMensagens[x]['profile_picture']);
              novaMensagem.qtdMensagensNaoLidas = jsonMensagens[x]['qtd_mensagens_nao_lidas'];
              //
              listaTemporaria.add(novaMensagem);
              //
            }
            int tamanhoAnterior = chatListaMensagens.length;
            int tamanhoNova = listaTemporaria.length;

            if (tamanhoAnterior == tamanhoNova) {
              for (int x = 0; x < listaTemporaria.length; x++) {
                final comparaMensagem = const DeepCollectionEquality().equals(
                  chatListaMensagens[x].toJson(),
                  listaTemporaria[x].toJson(),
                );

                if (!comparaMensagem) {
                  chatListaMensagens[x] = listaTemporaria[x];
                }
              }

              //
            } else {
              chatListaMensagens.value = listaTemporaria;
            }
          }

          update();

          //
        } catch (e) {
          print('erro monitarNovasMensagens: $e');
        }

        if (primeiraPesquisaListaChats.value) {
          primeiraPesquisaListaChats.value = false;
          gerandoListaChats.value = false;
          update();
        }
        //
      }

      //
      await Future.delayed(Duration(seconds: 2));
    }

    //
    //
  }

  //
  //
  //
  //
  Future<String> pesquisarMensagemListaChat() async {
    try {
      erroLeitura.value = false;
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

      print('resposta get lista chat [$hashCode] - [$respostaServidor]');

      if (respostaServidor == 'autenticacao_token') {
        procurarNovasMensagensLista.value = false;
        Get.offNamed('/semcomunicacao');
      }
      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar novas notificaçoes');
        erroLeitura.value = true;
        update();
      }

      return respostaServidor;
    } catch (e) {
      print('erro ao pesquisar mensagem nova [$e]');
    }
    //
    return '';
  } //

  //
  //
  //
  void deletarChatSelecionado(String codRecordChat) async {
    try {
      // vai verificar se o servidor responde
      var bodySend = {
        "device": usuario.nomeDevice,
        "ipAddress": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordChat": codRecordChat,
      };

      // monta a url
      String url = '/nexel/usuario/deletarchat';

      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token.toString(), false);

      if (respostaServidor == 'autenticacao_token') {
        Get.offNamed('/semcomunicacao');
      }
    } catch (e) {
      print('erro: [$e');
    }
  }

  //
  //
  //
  Future<void> buscarParametroTamanhoFonteChat() async {
    try {
      String sql = '''
                    select val_valor 
                    from tb_parameter 
                    where cod_record_user = ? 
                    and val_parameter = ?
                  ''';

      List<dynamic> parametros = [];
      parametros.add(usuario.codRecord);
      parametros.add('chat_font_size');

      var tamanho = await SqliteCrud.selectSqlite(sql: sql,parametros: parametros);

      if (tamanho.isEmpty) {
        sql = '''
            insert into tb_parameter 
            (
              cod_record_user , 
              val_parameter , 
              val_valor 
            )
            values( ? , ? , ? )
        ''';
        parametros = [];
        parametros.add(usuario.codRecord);
        parametros.add('chat_font_size');
        parametros.add(Globais.tamanhoFonteChat);

        await SqliteCrud.insertSqlite('tb_parameter', sql, parametros);
        //
      } else {
        Globais.tamanhoFonteChat = double.parse(tamanho[0]['val_valor']);
        Globais.tamanhoFonteChatTemp = Globais.tamanhoFonteChat;
      }

      //
    } catch (exception) {
      print(exception.toString());
    }
  }


  //
  //
  //
}
