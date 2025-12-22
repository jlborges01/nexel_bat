import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_busca_cadastro_workcenter.dart';
import 'package:nexel/comunicacao_api/get/get_busca_cadastro_departamento.dart';
import 'package:nexel/comunicacao_api/get/get_busca_cadastro_fabricas.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_cadastro_departamento.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_cadastro_equipamento.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_cadastro_fabrica.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/comunicacao_api/post/post_alterar_cadastro_departamento.dart';
import 'package:nexel/comunicacao_api/post/post_alterar_cadastro_fabrica.dart';
import 'package:nexel/comunicacao_api/post/post_alterar_cadastro_workcenter.dart';
import 'package:nexel/comunicacao_api/post/post_excluir_cadastro_departamento.dart';
import 'package:nexel/comunicacao_api/post/post_excluir_cadastro_fabrica.dart';
import 'package:nexel/comunicacao_api/post/post_excluir_cadastro_workcenter.dart';
import 'package:nexel/models/model_estrutura.dart';
import '../../../comunicacao_api/get/get_busca_cadastro_equipamento.dart';
import '../../../comunicacao_api/get/get_busca_cadastro_motivo.dart';
import '../../../comunicacao_api/post/post_adicionar_cadastro_motivo.dart';
import '../../../comunicacao_api/post/post_adicionar_cadastro_workcenter.dart';
import '../../../comunicacao_api/post/post_alterar_cadastro_equipamento.dart';
import '../../../comunicacao_api/post/post_alterar_cadastro_motivo.dart';
import '../../../comunicacao_api/post/post_excluir_cadastro_equipamento.dart';
import '../../../comunicacao_api/post/post_excluir_cadastro_motivo.dart';

class ControllerEstrutura extends GetxController {
  //
  static ControllerEstrutura get to => Get.find();

  // fabrica
  bool carregandoListaFabrica = false;
  bool erroLeituraFabrica = false;
  String selecaoCodFabrica = '';
  String selecaoDesFabrica = '';
  List<ModelEtrutura> listaFabricas = [];
  TextEditingController insertDescricaoFabrica = TextEditingController();

  // departamento
  bool carregandoListaDepartamento = true;
  bool erroLeituraDepartamento = false;
  String selecaoCodDepartamento = '';
  String selecaoDesDepartamento = '';
  List<ModelEtrutura> listaDepartamento = [];
  TextEditingController insertDescricaoDepartamento = TextEditingController();

  // workcenter
  bool carregandoListaWorkcenter = true;
  bool erroLeituraWorkcenter = false;
  String selecaoCodWorkcenter = '';
  String selecaoDesWorkcenter = '';
  List<ModelEtrutura> listaWorkcenter = [];
  TextEditingController insertDescricaoWorkcenter = TextEditingController();

  // equipamento
  bool carregandoListaEquipamento = true;
  bool erroLeituraEquipamento = false;
  String selecaoCodEquipamento = '';
  String selecaoDesEquipamento = '';
  List<ModelEtrutura> listaEquipamento = [];
  TextEditingController insertDescricaoEquipamento = TextEditingController();

  // motivo de chamado
  bool carregandoListaMotivo = true;
  bool erroLeituraMotivo = false;
  String selecaoCodMotivo = '';
  List<ModelEtrutura> listaMotivo = [];
  TextEditingController insertDescricaoMotivo = TextEditingController();

  //
  //
  //------------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller estrutura [$hashCode]');
    carregandoListaFabrica = true;
    carregarListaFabricas();
    enviarAtualizacaoScreen(descricaoScreen: 'ScreenCadastroEstrutura');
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
      erroLeituraFabrica = false;

      listaFabricas.clear();

      String respostaServidor = await getBuscarCadastroFabricas();

      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        print('passou aqui');
        carregandoListaFabrica = false;
        erroLeituraFabrica = true;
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
      erroLeituraFabrica = true;
      update(['listaFabricas']);
      print('erro carregarListaFabricas: $e');
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> adicionarFabrica() async {
    try {
      String resposta = await postAdicionarFabrica(descricaoFabrica: insertDescricaoFabrica.text);

      if (resposta.contains('erro') || resposta.contains('falha')) {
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
  //---------------------------------------------------
  Future<String> alterarFabrica() async {
    try {
      String resposta = await postAlterarFabrica(
        codRecordFabrica: selecaoCodFabrica,
        descricaoFabrica: insertDescricaoFabrica.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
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

      if (resposta.contains('erro') || resposta.contains('falha')) {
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
  //---------------------------
  void atualizarListaFabricas() async {
    carregandoListaFabrica = true;
    update(['listaFabricas']);
    carregarListaFabricas();
  }

  //
  //
  //---------------------------
  void atualizarListaDepartamentos() async {
    carregandoListaDepartamento = true;
    update(['listaDepartamentos']);
    carregarListaDepartamento();
  }

  //
  //
  //---------------------------
  Future<void> carregarListaDepartamento() async {
    try {
      erroLeituraDepartamento = false;

      listaDepartamento.clear();

      String respostaServidor = await getBuscarCadastroDepartamento(
        codRecordFabrica: selecaoCodFabrica,
      );

      // resposta com erro
      if (respostaServidor == 'erro' ) {
        carregandoListaDepartamento = false;
        erroLeituraDepartamento = true;
        update(['listaDepartamentos']);
        return;
      }

      List<dynamic> jsonDepartamento = json.decode(respostaServidor);

      for (int x = 0; x < jsonDepartamento.length; x++) {
        ModelEtrutura departamento = ModelEtrutura();
        departamento.codRecord = jsonDepartamento[x]['cod_record_departamento'];
        departamento.descricao = jsonDepartamento[x]['des_departamento'];
        listaDepartamento.add(departamento);
      }

      carregandoListaDepartamento = false;

      update(['listaDepartamentos']);
    } catch (e) {
      erroLeituraDepartamento = true;
      update(['listaDepartamentos']);
      print('erro carregarListaDepartamento: $e');
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> adicionarDepartamento() async {
    try {
      String resposta = await postAdicionarDepartamento(
        codRecordFabrica: selecaoCodFabrica,
        descricaoDepartamento: insertDescricaoDepartamento.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarDepartamento: $e');
      return 'erro';
    }
  }

  //
  //
  //----------------------------
  Future<String> excluirCadastroDepartamento() async {
    try {
      String resposta = await postExcluirDepartamento(
        codRecordDepartamento: selecaoCodDepartamento,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro excluirCadastroDepartamento: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> alterarDepartamento() async {
    try {
      String resposta = await postAlterarDepartamento(
        codRecordDepartamento: selecaoCodDepartamento,
        descricaoDepartamento: insertDescricaoDepartamento.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarDepartamento: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------
  Future<void> carregarListaWorkcenter() async {
    try {
      erroLeituraWorkcenter = false;

      listaWorkcenter.clear();

      String respostaServidor = await getBuscarCadastroWorkcenter(
        codRecordDepartamento: selecaoCodDepartamento,
      );

      // resposta com erro
      if (respostaServidor == 'erro' ) {
        carregandoListaWorkcenter = false;
        erroLeituraWorkcenter = true;
        update(['listaWorkcenters']);
        return;
      }

      List<dynamic> jsonWorkcenter = json.decode(respostaServidor);

      for (int x = 0; x < jsonWorkcenter.length; x++) {
        ModelEtrutura workcenter = ModelEtrutura();
        workcenter.codRecord = jsonWorkcenter[x]['cod_record_workcenter'];
        workcenter.descricao = jsonWorkcenter[x]['des_workcenter'];
        listaWorkcenter.add(workcenter);
      }

      carregandoListaWorkcenter = false;

      update(['listaWorkcenters']);
      //
    } catch (e) {
      carregandoListaWorkcenter = false;
      erroLeituraWorkcenter = true;
      update(['listaWorkcenters']);
      print('erro carregarListaWorkcenter: $e');
    }
  }

  //
  //
  //---------------------------
  void atualizarListaWorkcenter() async {
    carregandoListaWorkcenter = true;
    update(['listaWorkcenters']);
    carregarListaWorkcenter();
  }

  //
  //
  //----------------------------
  Future<String> excluirCadastroWorkcenter() async {
    try {
      String resposta = await postExcluirWorkcenter(codRecordWorkcenter: selecaoCodWorkcenter);

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro excluirCadastroWorkcenter: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> alterarWorkcenter() async {
    try {
      String resposta = await postAlterarWorkcenter(
        codRecordWorkcenter: selecaoCodWorkcenter,
        descricaoWorkcenter: insertDescricaoWorkcenter.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarWorkcenter: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> adicionarWorkcenter() async {
    try {
      String resposta = await postAdicionarWorkcenter(
        codRecordDepartamento: selecaoCodDepartamento,
        descricaoWorkcenter: insertDescricaoWorkcenter.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarWorkcenter: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------
  Future<void> carregarListaMotivo() async {
    try {
      erroLeituraMotivo = false;

      listaMotivo.clear();

      String respostaServidor = await getBuscarCadastroMotivo(
        codRecordEquipamento: selecaoCodEquipamento,
      );

      // resposta com erro
      if (respostaServidor == 'erro' ) {
        carregandoListaMotivo = false;
        erroLeituraMotivo = true;
        update(['listaMotivos']);
        return;
      }

      List<dynamic> jsonMotivo = json.decode(respostaServidor);

      for (int x = 0; x < jsonMotivo.length; x++) {
        ModelEtrutura motivo = ModelEtrutura();
        motivo.codRecord = jsonMotivo[x]['cod_record_motivo'];
        motivo.descricao = jsonMotivo[x]['des_motivo'];
        listaMotivo.add(motivo);
      }

      carregandoListaMotivo = false;

      update(['listaMotivos']);
      //
    } catch (e) {
      carregandoListaMotivo = false;
      erroLeituraMotivo = true;
      update(['listaMotivos']);
      print('erro carregarListaMotivo: $e');
    }
  }

  //
  //
  //---------------------------
  void atualizarListaMotivo() async {
    carregandoListaMotivo = true;
    update(['listaMotivos']);
    carregarListaMotivo();
  }

  //
  //
  //----------------------------
  Future<String> excluirCadastroMotivo() async {
    try {
      String resposta = await postExcluirMotivo(codRecordMotivo: selecaoCodMotivo);

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro excluirCadastroMotivo: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> alterarMotivo() async {
    try {
      String resposta = await postAlterarMotivo(
        codRecordMotivo: selecaoCodMotivo,
        descricaoMotivo: insertDescricaoMotivo.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarcMotivo: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> adicionarMotivo() async {
    try {
      String resposta = await postAdicionarMotivo(
        codRecordEquipamento: selecaoCodEquipamento,
        descricaoMotivo: insertDescricaoMotivo.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarMotivo: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------
  Future<void> carregarListaEquipamento() async {
    try {
      erroLeituraEquipamento = false;

      listaEquipamento.clear();

      String respostaServidor = await getBuscarCadastroEquipamento(
        codRecordWorkcenter: selecaoCodWorkcenter,
      );

      // resposta com erro
      if (respostaServidor == 'erro' ) {
        carregandoListaEquipamento = false;
        erroLeituraEquipamento = true;
        update(['listaEquipamentos']);
        return;
      }

      List<dynamic> jsonEquipamento = json.decode(respostaServidor);

      for (int x = 0; x < jsonEquipamento.length; x++) {
        ModelEtrutura equipamento = ModelEtrutura();
        equipamento.codRecord = jsonEquipamento[x]['cod_record_equipamento'];
        equipamento.descricao = jsonEquipamento[x]['des_equipamento'];
        listaEquipamento.add(equipamento);
      }

      carregandoListaEquipamento = false;

      update(['listaEquipamentos']);
      //
    } catch (e) {
      carregandoListaEquipamento = false;
      erroLeituraEquipamento = true;
      update(['listaEquipamentos']);
      print('erro carregarListaEquipamento: $e');
    }
  }

  //
  //
  //---------------------------
  void atualizarListaEquipamento() async {
    carregandoListaEquipamento = true;
    update(['listaEquipamentos']);
    carregarListaEquipamento();
  }

  //
  //
  //----------------------------
  Future<String> excluirCadastroEquipamento() async {
    try {
      String resposta = await postExcluirEquipamento(codRecordEquipamento: selecaoCodEquipamento);

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro excluirCadastroEquipamento: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> alterarEquipamento() async {
    try {
      String resposta = await postAlterarEquipamento(
        codRecordEquipamento: selecaoCodEquipamento,
        descricaoEquipamento: insertDescricaoEquipamento.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarEquipamento: $e');
      return 'erro';
    }
  }

  //
  //
  //---------------------------------------------------
  Future<String> adicionarEquipamento() async {
    try {
      String resposta = await postAdicionarEquipamento(
        codRecordWorkcenter: selecaoCodWorkcenter,
        descricaoEquipamento: insertDescricaoEquipamento.text,
      );

      if (resposta.contains('erro') || resposta.contains('falha')) {
        return 'erro';
      }

      return 'sucesso';
    } catch (e) {
      print('erro adicionarEquipamento: $e');
      return 'erro';
    }
  }

  //
  //
  //
}
