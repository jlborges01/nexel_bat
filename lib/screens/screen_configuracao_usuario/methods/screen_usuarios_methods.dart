//
//
//
// ignore_for_file: use_build_context_synchronously
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_parametros.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_lista_usuarios.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_adicionar_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_configurar_usuario.dart';
import 'package:nexel/widget_comum/awesome_warning.dart';

//
//
//
//
Future<void> buscaListaCompletaUsuarios() async {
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
    user.userLogin = jsonUsuarios[x]['user_login'];
    user.nomeUsuario = jsonUsuarios[x]['nome_usuario'];
    user.email = jsonUsuarios[x]['email'];
    user.indActive = jsonUsuarios[x]['ind_active'];
    user.profile = jsonUsuarios[x]['profile'];

    listaUsuarioCompleta.add(user);
  }
  //
}

//
//
//
//
void cadastrarUsuario(BuildContext context) async {
  //
  try {
    if (loginController.text.trim().isEmpty ||
        nomeController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        senhaController.text.trim().isEmpty) {
      //
      await awesomeWarning(context, 't_012'.tr);
      return;
      //
    }

    final senhaCriptograda = sha256
        .convert(utf8.encode(senhaController.text.trim()))
        .toString();

    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "login": loginController.text.trim(),
      "nome": nomeController.text.trim(),
      "email": emailController.text.trim(),
      "password": senhaCriptograda,
      "active": usuarioAtivoCadastrar ? '1' : '0',
    };

    //
    // monta a url
    String url = '/nexel/usuario/criarnovo';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(
      bodySend,
      url,
      usuario.token ?? '',
    );

    //
    // valida a resposta da API
    if (respostaServidor == 'erro') {
      //
      await awesomeWarning(context, 't_015'.tr);
      return;
      //
    }

    //
    // valida a resposta da API
    if (respostaServidor == 'usuário já existe') {
      //
      await awesomeWarning(context, 't_062'.tr);
      return;
      //
    }

    Get.back();
    //
  } catch (e) {
    print('erro cadastro usuario [$e]');
  }
}

//
//
//
//
void alterarStatusUsuario(String codRecordUser, bool usuarioAtivo) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUserAlterar": codRecordUser,
      "novoValor": usuarioAtivo ? "1" : "0",
    };

    //
    // monta a url
    String url = '/nexel/usuario/alterarstatususuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(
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
  } catch (e) {
    print('erro: $e');
  }
  //
}

//
//
//
//
void atualizarParametrosUsuario(
  String codRecordUser,
  String codRecordParametro,
  bool indSelecao,
) async {
  //
  // json que será enviado para a API
  var bodySend = {
    "nomeDevice": usuario.nomeDevice,
    "ipDevice": usuario.ipDevice,
    "codRecordUser": usuario.codRecord,
    "codRecordUserAlterar": codRecordUser,
    "codRecordParametro": codRecordParametro,
    "novoValor": indSelecao ? "1" : "0",
  };

  //
  // monta a url
  String url = '/nexel/usuario/alterarparametrosusuario';

  //
  // aguarda a resposta da API
  String respostaServidor = await chamarApiPost(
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
}

//
//
//
Future<void> buscaStatusUsuario() async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUserAlterar": codRecordUser,
    };

    //
    // monta a url
    String url = '/nexel/usuario/statususuario';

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
  } catch (e) {
    print('erro: $e');
  }
}

//
//
//
//
Future<void> buscaListaParametros() async {
  try {
    //
    listaParametros.clear();
    listaParametrosFabrica.clear();
    listaParametrosMenu.clear();
    listaParametrosSolucionadores.clear();

    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUserAlterar": codRecordUser,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listaparametros';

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
    List<dynamic> jsonParametros = json.decode(respostaServidor);

    for (int x = 0; x < jsonParametros.length; x++) {
      //
      ParametrosModel parametro = ParametrosModel();
      parametro.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
      parametro.valGrupo = jsonParametros[x]['val_grupo'];
      parametro.desParametro = jsonParametros[x]['des_parametro'];
      parametro.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
      listaParametros.add(parametro);

      if (jsonParametros[x]['val_grupo'] == 'fabrica') {
        ParametrosModel fabrica = ParametrosModel();
        fabrica.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
        fabrica.desParametro = jsonParametros[x]['des_parametro'];
        fabrica.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
        listaParametrosFabrica.add(fabrica);
      }

      if (jsonParametros[x]['val_grupo'] == 'menu') {
        ParametrosModel menu = ParametrosModel();
        menu.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
        menu.desParametro = jsonParametros[x]['des_parametro'];
        menu.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
        listaParametrosMenu.add(menu);
      }

      if (jsonParametros[x]['val_grupo'] == 'solucionadores') {
        ParametrosModel menu = ParametrosModel();
        menu.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
        menu.desParametro = jsonParametros[x]['des_parametro'];
        menu.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
        listaParametrosSolucionadores.add(menu);
      }

      //
    }

    //
  } catch (e) {
    print('erro buscaListaParametros, erro: $e');
  }
}
