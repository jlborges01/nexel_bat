//
//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:collection/collection.dart';
import 'package:nexel/screens/screen_chat/screen_chat_novo.dart';

//
//
//
//
class ControllerChat extends GetxController {
  //
  static ControllerChat get to => Get.find();

  //
  bool primeiraPesquisaListaChats = true;
  bool gerandoListaChats = true;
  bool procurarNovasMensagensLista = true;
  List<Mensagem> chatListaMensagens = [];
  Uint8List chatSelecionadoProfile = Uint8List(0);
  String chatSelecionadoNome = '';
  String chatSelecionadoIndGrupo = '';

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    monitoraListaNovasMensagens();
  }

  //
  //
  //
  @override
  void onClose() {
    procurarNovasMensagensLista = false;
    super.onClose();
  }

  //
  //
  //
  void pararLeituraListaNovasMensagens() {
    procurarNovasMensagensLista = false;
  }

  //
  //
  //
  Future<void> monitoraListaNovasMensagens() async {
    //
    procurarNovasMensagensLista = true;
    primeiraPesquisaListaChats = true;

    print('nomeDevice [${usuario.nomeDevice}] ');
    //
    while (procurarNovasMensagensLista) {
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
            novaMensagem.indTipoMensagem =
                jsonMensagens[x]['ind_tipo_mensagem'];
            novaMensagem.valMensagemTexto =
                jsonMensagens[x]['val_mensagem_texto'];
            novaMensagem.dttRecord = jsonMensagens[x]['dtt_record'];
            novaMensagem.profilePicture = base64Decode(
              jsonMensagens[x]['profile_picture'],
            );
            novaMensagem.qtdMensagensNaoLidas =
                jsonMensagens[x]['qtd_mensagens_nao_lidas'];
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
            chatListaMensagens = listaTemporaria;
            update();
          }
        }

        //
      } catch (e) {
        print('erro monitarNovasMensagens: $e');
      }

      print(
        'entrou aqui gerando lista [$gerandoListaChats] primeiraPesquisa [$primeiraPesquisaListaChats]',
      );

      if (primeiraPesquisaListaChats) {
        print('PASSOU AQUI');
        primeiraPesquisaListaChats = false;
        gerandoListaChats = false;
        update();
      }

      //
      await Future.delayed(Duration(seconds: 2));
    }
  }

  //

  //
  //
  //
  //
  Future<String> pesquisarMensagemListaChat() async {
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
      String respostaServidor = await chamarApiGet(
        bodySend,
        url,
        usuario.token ?? '',
      );

      if (respostaServidor == 'autenticacao_token') {
        procurarNovasMensagensLista = false;
        Get.toNamed('/semcomunicacao');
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

  //
  //
  //
  Future<void> buscaListaCompletaUsuarios() async {
    //
    try {
      //
      listaUsuarioCompleta.clear();
      listaUsuarioCompletaFiltrada.clear();

      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
      };

      //
      // monta a url
      String url = '/nexel/usuario/listacompleta';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(
        bodySend,
        url,
        usuario.token ?? '',
      );

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }

      //
      List<dynamic> jsonUsuarios = json.decode(respostaServidor);

      for (int x = 0; x < jsonUsuarios.length; x++) {
        Usuario user = Usuario();
        user.codRecord = jsonUsuarios[x]['cod_record'];
        user.nomeUsuario = jsonUsuarios[x]['nome_usuario'];
        user.email = jsonUsuarios[x]['email'];
        user.indActive = jsonUsuarios[x]['ind_active'];
        user.profile = jsonUsuarios[x]['profile'];

        if (user.codRecord != usuario.codRecord) {
          listaUsuarioCompleta.add(user);
        }
      }

      listaUsuarioCompletaFiltrada = List.from(listaUsuarioCompleta);
      //gerandoLista = false;
      //
    } catch (e) {
      print('erro ao buscarListaCompletaUsuarios: $e');
    }
  }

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

      String respostaServidor = await chamarApiPost(
        bodySend,
        url,
        usuario.token.toString(),
      );

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }
    } catch (e) {
      print('erro: [$e');
    }
  }

  //
  //
}
