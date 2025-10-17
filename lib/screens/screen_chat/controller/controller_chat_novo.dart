//
//
//
//
import 'dart:convert';
import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_usuario.dart';

//
//
//
//

class ControllerChatNovo extends GetxController {
  //
  static ControllerChatNovo get to => Get.find();

  //
  List<Usuario> listaUsuarioCompleta = [];
  List<Usuario> listaUsuarioCompletaFiltrada = [];
  bool gerandoListaUsuarios = true;
  String chatSelecionadoNome = '';
  String chatSelecionadoIndGrupo = '';
  Uint8List chatSelecionadoProfile = Uint8List(0);

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    buscaListaCompletaUsuarios();
  }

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
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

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
      //
      listaUsuarioCompletaFiltrada = List.from(listaUsuarioCompleta);

      gerandoListaUsuarios = false;

      //
      update();
      //
    } catch (e) {
      print('erro ao buscarListaCompletaUsuarios: $e');
    }
  }

  //
  //
  //
  void buscarCodRecordChat(String codRecordUser, String profile, String nomeExibicao) async {
    try {
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordUserChat": codRecordUser,
      };

      //
      // monta a url
      String url = '/nexel/usuario/codrecordchatusuario';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      if (respostaServidor == 'erro' || respostaServidor == '') {
        return;
      }

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }

      chatSelecionadoProfile = base64Decode(profile);
      chatSelecionadoNome = nomeExibicao;
      chatSelecionadoIndGrupo = '0';
      //
      //
      Get.toNamed('/chat');
      //
      //
    } catch (e) {
      print('erro: [$e]');
    }
  }

  //
  //
  //
  void limparListaUsuarioFiltrado() {
    listaUsuarioCompletaFiltrada = List.from(listaUsuarioCompleta);
    update();
  }

  //
  //
  //
  void filtrarListaUsuario(String usuarioFiltrar) {
    //
    List<Usuario> listaUsuarioCompletaFiltradaTemp = [];

    for (int x = 0; x < listaUsuarioCompleta.length; x++) {
      if (listaUsuarioCompleta[x].nomeUsuario.toString().toLowerCase().contains(
        usuarioFiltrar.toLowerCase(),
      )) {
        listaUsuarioCompletaFiltradaTemp.add(listaUsuarioCompleta[x]);
      }
    }

    listaUsuarioCompletaFiltrada.clear();

    listaUsuarioCompletaFiltrada = List.from(listaUsuarioCompletaFiltradaTemp);

    update();
    //
  }

  //
  //
  //
}
