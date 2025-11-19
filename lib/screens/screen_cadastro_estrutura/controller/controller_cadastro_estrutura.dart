import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_cadastro_fabricas.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_fabrica.dart';
import 'package:nexel/comunicacao_api/post/post_excluir_fabrica.dart';
import 'package:nexel/models/model_estrutura.dart';

class ControllerEstrutura extends GetxController {
  //
  static ControllerEstrutura get to => Get.find();

  //
  String selecaoCodDepartamento = '';
  String selecaoCodWorkcenter = '';
  String selecaoCodEquipamento = '';
  String selecaoCodMotivoChamado = '';

  // fabrica
  bool carregandoListaFabrica = false;
  String selecaoCodFabrica = '';
  List<ModelEtrutura> listaFabricas = [];
  TextEditingController insertDescricaoFabrica = TextEditingController();

  //
  //
  //------------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller estrutura [$hashCode]');
    carregarListaFabricas();
  }

  //
  //
  //------------------------------------------
  @override
  void onClose() {
    print('fechou o controller estrutura [$hashCode]');
    super.onClose();
  }

  //
  //
  //------------------------------------------
  Future<void> carregarListaFabricas() async {
    try {
      carregandoListaFabrica = true;

      update(['listaFabricas']);

      listaFabricas.clear();

      String respostaServidor = await getBuscarCadastroFabricas();

      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        carregandoListaFabrica = false;
        update(['listaFabricas']);
        return;
      }

      List<dynamic> jsonFabricas = json.decode(respostaServidor);

      for (int x = 0; x < jsonFabricas.length; x++) {
        ModelEtrutura fabrica = ModelEtrutura();
        fabrica.codRecord = jsonFabricas[x]['cod_record_fabrica'];
        fabrica.descricao = jsonFabricas[x]['des_fabrica'];
        listaFabricas.add(fabrica);
      }

      //

      carregandoListaFabrica = false;

      update(['listaFabricas']);
    } catch (e) {
      print('erro carregarListaFabricas: $e');
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> adicionarFabrica() async {
    try {
      String resposta = await postAdicionarFabrica(descricaoFabrica: insertDescricaoFabrica.text);

      if (resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarFabrica: $e');
      return 'erro';
    }
  }

  //
  //
  //----------------------------
  Future<String> excluirCadastroFabrica() async {
    try {
      String resposta = await postExcluirFabrica(codRecordFabrica: selecaoCodFabrica);

      print('resposta $resposta');

      if (resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro excluirCadastroFabrica: $e');
      return 'erro';
    }
  }

  //
  //
}
