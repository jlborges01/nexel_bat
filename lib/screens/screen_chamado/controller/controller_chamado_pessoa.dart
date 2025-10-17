//
//
//
//
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_usuario.dart';

//
//
//
//
class ControllerChamadoPessoa extends GetxController {
  //
  //
  static ControllerChamadoPessoa get to => Get.find();

  //
  //
  final TextEditingController searchController = TextEditingController();
  //
  List<Usuario> listaUsuariosChamado = [];
  List<Usuario> listaUsuariosChamadoFiltrada = [];
  bool carregando = false;
  bool erroLeitura = false;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    buscarListaUsuarios();
  }

  //
  //
  //
  @override
  void onClose() {
    print('close');
    super.onClose();
  }

  //
  //
  //
  void buscarListaUsuarios() async {
    try {
      //
      //
      carregando = true;
      erroLeitura = false;
      //
      //
      listaUsuariosChamado.clear();

      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
      };

      //
      // monta a url
      String url = '/nexel/usuario/listacompletachamado';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        carregando = false;
        erroLeitura = true;
        update();
        return;
      }

      //
      List<dynamic> jsonUsuarios = json.decode(respostaServidor);

      //
      for (int x = 0; x < jsonUsuarios.length; x++) {
        Usuario user = Usuario();
        user.codRecord = jsonUsuarios[x]['cod_record'];
        user.nomeUsuario = jsonUsuarios[x]['nome_usuario'];
        user.email = jsonUsuarios[x]['email'];
        user.indActive = jsonUsuarios[x]['ind_active'];
        user.profile = jsonUsuarios[x]['profile'];

        if (user.codRecord != usuario.codRecord) {
          listaUsuariosChamado.add(user);
        }
      }

      listaUsuariosChamadoFiltrada = List.from(listaUsuariosChamado);

      carregando = false;

      update();

      //
    } catch (e) {
      print('erro: [$e]');
    }
    //
  }

  //
  //
  //
  void pesquisarUsuarioNaLista() {
    //
    if (searchController.text.isEmpty) {
      //
      listaUsuariosChamadoFiltrada = List.from(listaUsuariosChamado);
      //
    } else {
      //
      List<Usuario> listaUsuarioCompletaFiltradaTemp = [];

      for (int x = 0; x < listaUsuariosChamado.length; x++) {
        if (listaUsuariosChamado[x].nomeUsuario.toString().toLowerCase().contains(
          searchController.text.toLowerCase(),
        )) {
          listaUsuarioCompletaFiltradaTemp.add(listaUsuariosChamado[x]);
        }
      }

      listaUsuariosChamadoFiltrada.clear();

      listaUsuariosChamadoFiltrada = List.from(listaUsuarioCompletaFiltradaTemp);
      //
    }

    update();
    //
  }

  //
  //
  //
  //
  void limparPesquisa() {
    //
    searchController.clear();
    listaUsuariosChamadoFiltrada = List.from(listaUsuariosChamado);
    update();
    //
  }
}
