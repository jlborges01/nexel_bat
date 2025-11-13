//
//
//
//
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_lista_completa_cadastro_usuarios.dart';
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

  String usuarioSelecionadoCodRecord = '';
  TextEditingController usuarioSelecionadoLogin = TextEditingController();
  TextEditingController usuarioSelecionadoNome =  TextEditingController();
  TextEditingController usuarioSelecionadoEmail =  TextEditingController();
  bool usuarioSelecionadoAtivo = false;
  int indexUsuarioSelecionado = -1;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();

    usuarioSelecionadoCodRecord = '';
    usuarioSelecionadoLogin.text = '';
    usuarioSelecionadoNome.text = '';
    usuarioSelecionadoEmail.text = '';
    usuarioSelecionadoAtivo = false;
    indexUsuarioSelecionado = -1;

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

    update(['listaUsuarios']);

    //
    listaUsuarioCompleta.clear();

    // aguarda a resposta da API
    String respostaServidor = await getListaCompletaCadastroUsuarios();

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      erroLeitura = true;
      gerandoLista = false;
      //update(['listaUsuarios']);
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
      //user.profile = jsonUsuarios[x]['profile'];

      listaUsuarioCompleta.add(user);
    }
    //
    //
    gerandoLista = false;
    erroLeitura = false;
    //
    update(['listaUsuarios']);
    //
    //
  }

  //
  //
  //--------------------------------------
  void salvarAlteracaoCabecalho(){

    listaUsuarioCompleta[indexUsuarioSelecionado].userLogin = usuarioSelecionadoLogin.text;
    listaUsuarioCompleta[indexUsuarioSelecionado].nomeUsuario = usuarioSelecionadoNome.text;
    listaUsuarioCompleta[indexUsuarioSelecionado].email = usuarioSelecionadoEmail.text;
    listaUsuarioCompleta[indexUsuarioSelecionado].indActive = usuarioSelecionadoAtivo ? '1' : '0';

    update(['listaUsuarios']);

  }


}
