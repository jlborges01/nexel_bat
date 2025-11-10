//
//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/comunicacao_api/get/get_lista_estrutura.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_chamado.dart';
import 'package:nexel/comunicacao_api/post/post_enviar_imagem_chamado.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_estrutura_chamado.dart';
import 'package:nexel/models/model_imagem_selecionada.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerAberturaChamado extends GetxController {
  //
  //
  static ControllerAberturaChamado get to => Get.find();

  //
  //
  TextEditingController comentarioController = TextEditingController();

  List<EstruturaChamadoModel> listaEstrutura = [];
  List<DropdownMenuItem<String>> listaDepartamento = [];
  List<DropdownMenuItem<String>> listaWorkcenter = [];
  List<DropdownMenuItem<String>> listaEquipamento = [];
  List<DropdownMenuItem<String>> listaMotivo = [];
  String? codRecordDepartamentoSelecionado;
  String? codRecordWorkcenterSelecionado;
  String? codRecordEquipamentoSelecionado;
  String? codRecordMotivoSelecionado;
  final List<ImagemSelecionada> imagensSelecionadas = [];
  bool aguardeGravandoChamado = false;

  //
  //
  //
  @override
  void onInit() {
    carregarListaEstrutura();
    super.onInit();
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
  void carregarListaEstrutura() async {
    try {
      String respostaServidor = await getListaEstrutura();

      if (respostaServidor == 'erro') return;

      print('respostaServidor: $respostaServidor');

      List<dynamic> listaEstruturaJson = json.decode(respostaServidor);

      String departamentoAnterior = '';

      for (int x = 0; x < listaEstruturaJson.length; x++) {
        //
        EstruturaChamadoModel estrutura = EstruturaChamadoModel();
        estrutura.codRecordDepartamento = listaEstruturaJson[x]['cod_record_departamento'];
        estrutura.desDepartamento = listaEstruturaJson[x]['des_departamento'];
        estrutura.codRecordWorkcenter = listaEstruturaJson[x]['cod_record_workcenter'];
        estrutura.desWorkcenter = listaEstruturaJson[x]['des_workcenter'];
        estrutura.codRecordEquipamento = listaEstruturaJson[x]['cod_record_equipamento'];
        estrutura.desEquipamento = listaEstruturaJson[x]['des_equipamento'];
        estrutura.codRecordMotivoChamado = listaEstruturaJson[x]['cod_record_motivo_chamado'];
        estrutura.desMotivoChamado = listaEstruturaJson[x]['des_motivo_chamado'];
        listaEstrutura.add(estrutura);
        //
        if (departamentoAnterior != listaEstruturaJson[x]['des_departamento']) {
          listaDepartamento.add(
            DropdownMenuItem<String>(
              value: listaEstruturaJson[x]['cod_record_departamento'],
              child: Text(listaEstruturaJson[x]['des_departamento']),
            ),
          );

          print(
            'departamento = ${listaEstruturaJson[x]['cod_record_departamento']} - ${listaEstruturaJson[x]['des_departamento']}',
          );

          departamentoAnterior = listaEstruturaJson[x]['des_departamento'];
        }
        //
      }

      update();

      //
    } catch (e) {
      print('erro: $e');
    }
    //
  }

  //
  //
  //
  void gravarAberturaChamado(BuildContext context) async {
    //
    try {
      //
      if (codRecordDepartamentoSelecionado == null ||
          codRecordWorkcenterSelecionado == null ||
          codRecordEquipamentoSelecionado == null ||
          codRecordMotivoSelecionado == null) {
        await AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_012'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }
      //
      //
      if (Globais.codRecordUserChamado == '' && Globais.codRecordGrupoChamado == '') {
        await AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_079'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }
      //

      aguardeGravandoChamado = true;

      update();

      //
      // aguarda a resposta da API
      String respostaServidor = await postAdicionarChamado(
        codRecordDepartamentoSelecionado: codRecordDepartamentoSelecionado,
        codRecordWorkcenterSelecionado: codRecordWorkcenterSelecionado,
        codRecordEquipamentoSelecionado: codRecordEquipamentoSelecionado,
        codRecordMotivoSelecionado: codRecordMotivoSelecionado,
        comentarioController: comentarioController.text,
      );

      //
      // valida a resposta da API
      if (respostaServidor == 'erro' || respostaServidor == 'falha') {
        await AwesomeDialog(
          // ignore: use_build_context_synchronously
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 'erro ao gravar chamado, tente novamente',
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        aguardeGravandoChamado = false;
        update();
        return;
      }

      //
      Globais.codRecordChamadoCriado = respostaServidor;

      for (int x = 0; x < imagensSelecionadas.length; x++) {
        enviarImagem(imagensSelecionadas[x].bytes);
      }

      aguardeGravandoChamado = false;

      update();

      //
      //
      Get.toNamed('/chamadoaguardando');

      //
    } catch (e) {
      print('erro: [$e]');
    }
    //
  }




  //
  //
  //
  void atualizarListaWorkcenter() {
    try {
      listaWorkcenter.clear();
      listaEquipamento.clear();
      listaMotivo.clear();

      codRecordWorkcenterSelecionado = null;
      codRecordEquipamentoSelecionado = null;
      codRecordMotivoSelecionado = null;

      String workcenterAnterior = '';

      print('==================================');

      print('codRecordDepartamentoSelecionado: $codRecordDepartamentoSelecionado');

      for (int x = 0; x < listaEstrutura.length; x++) {
        if (listaEstrutura[x].codRecordDepartamento == codRecordDepartamentoSelecionado) {
          if (workcenterAnterior != listaEstrutura[x].desWorkcenter) {
            //
            listaWorkcenter.add(
              DropdownMenuItem<String>(
                value: listaEstrutura[x].codRecordWorkcenter,
                child: Text(listaEstrutura[x].desWorkcenter),
              ),
            );

            print(
              'workcenter = ${listaEstrutura[x].codRecordWorkcenter} - ${listaEstrutura[x].desWorkcenter}',
            );

            workcenterAnterior = listaEstrutura[x].desWorkcenter;
          }
        }
      }

      print('==================================');

      //
      update();

      //
    } catch (e) {
      print('erro atualizarListaWorkcenter(): $e');
    }

    //
  }

  //
  //
  //
  void atualizarListaEquipamento() {
    try {
      listaEquipamento.clear();
      listaMotivo.clear();

      codRecordEquipamentoSelecionado = null;
      codRecordMotivoSelecionado = null;

      String equipamentoAnterior = '';

      for (int x = 0; x < listaEstrutura.length; x++) {
        if (listaEstrutura[x].codRecordWorkcenter == codRecordWorkcenterSelecionado) {
          //
          if (equipamentoAnterior != listaEstrutura[x].desEquipamento) {
            listaEquipamento.add(
              DropdownMenuItem<String>(
                value: listaEstrutura[x].codRecordEquipamento,
                child: Text(listaEstrutura[x].desEquipamento),
              ),
            );
            print(
              'equipamento = ${listaEstrutura[x].codRecordEquipamento} - ${listaEstrutura[x].desEquipamento}',
            );
            equipamentoAnterior = listaEstrutura[x].desEquipamento;
          }
        }
      }

      //
      update();

      //
    } catch (e) {
      print('erro atualizarListaEquipamento(): $e');
    }

    //
  }

  //
  //
  //
  void atualizarListaMotivo() {
    try {
      //
      //codRecordEquipamentoSelecionado = valor;

      String motivoAnterior = '';

      listaMotivo.clear();

      update();

      for (int x = 0; x < listaEstrutura.length; x++) {
        //
        if (listaEstrutura[x].codRecordEquipamento == codRecordEquipamentoSelecionado) {
          //
          if (motivoAnterior != listaEstrutura[x].desMotivoChamado) {
            listaMotivo.add(
              DropdownMenuItem<String>(
                value: listaEstrutura[x].codRecordMotivoChamado,
                child: Text(listaEstrutura[x].desMotivoChamado),
              ),
            );

            print(
              'motivo = ${listaEstrutura[x].codRecordMotivoChamado} - ${listaEstrutura[x].desMotivoChamado}',
            );
            motivoAnterior = listaEstrutura[x].desMotivoChamado;
          }
        }
      }

      update();
      //
    } catch (e) {
      print('erro atualizarListaMotivo(): $e');
    }

    //
    //
  }
}
