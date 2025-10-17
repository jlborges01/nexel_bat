//
//
//
//
import 'dart:convert';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_usuario.dart';

//
//
//
//
class ControllerListaUsuario extends GetxController {
  //
  static ControllerListaUsuario get to => Get.find();

  //
  //
  List<Usuario> listaUsuarioCompleta = [];
  bool gerandoLista = true;
  bool erroLeitura = false;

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
  //
  @override
  void onClose() {
    print('onClose()');
    super.onClose();
  }

  //
  //
  //
  //
  Future<void> buscaListaCompletaUsuarios() async {
    //
    gerandoLista = true;
    erroLeitura = false;

    update();

    //
    listaUsuarioCompleta.clear();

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
      erroLeitura = true;
      gerandoLista = false;
      update();
      return;
    }

    //
    List<dynamic> jsonUsuarios = json.decode(respostaServidor);

    for (int x = 0; x < jsonUsuarios.length; x++) {
      Usuario user = Usuario();
      user.codRecord = jsonUsuarios[x]['cod_record'];
      user.userLogin = jsonUsuarios[x]['user_login'];
      user.nomeUsuario = jsonUsuarios[x]['nome_usuario'];
      user.email = jsonUsuarios[x]['email'];
      user.indActive = jsonUsuarios[x]['ind_active'];
      user.profile = jsonUsuarios[x]['profile'];

      listaUsuarioCompleta.add(user);
    }
    //
    //
    gerandoLista = false;
    erroLeitura = false;
    //
    update();
    //
    //
  }

  //
  //
  //
}
