//
//
//
//
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_grupos_solucionadores.dart';

//
//
//
//
class ControllerChamadoGrupo extends GetxController {
  //
  //
  static ControllerChamadoGrupo get to => Get.find();

  //
  //
  //
  //
  final TextEditingController searchController = TextEditingController();
  //
  List<GruposSolucionadores> listaGruposChamado = [];
  List<GruposSolucionadores> listaGruposChamadoFiltrada = [];
  bool carregando = true;
  bool erroLeitura = false;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    buscarListaGrupos();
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
  void buscarListaGrupos() async {
    try {
      //
      carregando = true;
      erroLeitura = false;
      update();
      //
      //
      listaGruposChamado.clear();

      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordFabrica": usuario.codRecordFabrica,
      };

      //
      // monta a url
      String url = '/nexel/grupos/listacompletachamado';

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
        GruposSolucionadores grupo = GruposSolucionadores();
        grupo.codRecordSolucionadores = jsonUsuarios[x]['cod_record_solucionador'];
        grupo.desSolucionadores = jsonUsuarios[x]['des_solucionador'];

        listaGruposChamado.add(grupo);
      }

      listaGruposChamadoFiltrada = List.from(listaGruposChamado);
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
  //
  void atualizarPesquisaGrupo() {
    //
    if (searchController.text.isEmpty) {
      //
      listaGruposChamadoFiltrada = List.from(listaGruposChamado);
      //
    } else {
      //
      List<GruposSolucionadores> listaGruposCompletaFiltradaTemp = [];

      for (int x = 0; x < listaGruposChamado.length; x++) {
        if (listaGruposChamado[x].desSolucionadores.toString().contains(searchController.text)) {
          listaGruposCompletaFiltradaTemp.add(listaGruposChamado[x]);
        }
      }

      listaGruposChamadoFiltrada.clear();

      listaGruposChamadoFiltrada = List.from(listaGruposCompletaFiltradaTemp);
      //
    }

    update();
  }

  //
  //
  //
  void limparPesquisaGrupo() {
    searchController.clear();
    listaGruposChamadoFiltrada = List.from(listaGruposChamado);
    update();
  }
}
