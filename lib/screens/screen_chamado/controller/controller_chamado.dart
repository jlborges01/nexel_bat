//
//
//------------------------------------------
// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nexel/comunicacao_api/get/get_busca_detalhe_chamado.dart';
import 'package:nexel/comunicacao_api/get/get_lista_completa_chamado.dart';
import 'package:nexel/comunicacao_api/get/get_lista_completa_usuarios_chamado.dart';
import 'package:nexel/comunicacao_api/get/get_lista_estrutura.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_chamado.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_novo_chat_chamado.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_status_chamado.dart';
import 'package:nexel/comunicacao_api/post/post_enviar_imagem_chamado.dart';
import 'package:nexel/models/model_chamado.dart';
import 'package:nexel/models/model_estrutura_chamado.dart';
import 'package:nexel/models/model_imagem_selecionada.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_dialog_chamado_aceito.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_dialog_chamado_rejeitado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_dialog_comentario_chamado_nao_aceito.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_popup_lista_pessoas_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_dialog_aguarde.dart';

//
//
//------------------------------------------
class ControllerChamado extends GetxController {
  //
  static ControllerChamado get to => Get.find();

  final String nomeTelaChamando;

  ControllerChamado({required this.nomeTelaChamando});

  //
  //------------------------------------------
  List<EstruturaChamado> listaChamadosTemp = [];
  List<EstruturaChamado> listaChamados = [];
  bool carregandoLista = false;
  bool erroLeitura = false;
  bool statusTodos = true;
  bool statusCanceled = true;
  bool statusCanceledUser = true;
  bool statusNotAsnwered = true;
  bool statusCreated = true;
  bool statusAccepted = true;
  bool statusWorking = true;
  bool statusResolved = true;
  bool aguardandoAceite = false;
  var indiceSelecionado = -1;

  //-------------------------
  // abertura chamado
  //-------------------------
  bool aguardeGravandoChamado = false;
  final List<ImagemSelecionada> imagensSelecionadas = [];
  String? codRecordDepartamentoSelecionado;
  String? codRecordWorkcenterSelecionado;
  String? codRecordEquipamentoSelecionado;
  String? codRecordMotivoSelecionado;
  List<EstruturaChamadoModel> listaEstrutura = [];
  List<DropdownMenuItem<String>> listaDepartamento = [];
  List<DropdownMenuItem<String>> listaWorkcenter = [];
  List<DropdownMenuItem<String>> listaEquipamento = [];
  List<DropdownMenuItem<String>> listaMotivo = [];
  TextEditingController comentarioController = TextEditingController();
  TextEditingController comentarioChamadoNaoAceitoController = TextEditingController();
  bool aguardeCarregandoEstrutura = false;
  int tempoAguardandoAtendimento = 60;

  //--------------------------------
  // associar usuario
  //--------------------------------
  final TextEditingController searchController = TextEditingController();
  List<Usuario> listaUsuariosChamado = [];
  List<Usuario> listaUsuariosChamadoFiltrada = [];
  bool aguardeCarregandoListaUsuarios = false;
  String nomeUsuarioChamado = '';

  //
  //
  //------------------------------------------
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller lista chamado [$hashCode]');
    Globais.chamadoSelecionadoParaConsulta = EstruturaChamado();
    Globais.listaArquivosAnexados = [];
    if (nomeTelaChamando == 'ScreenListaChamado') {
      enviarAtualizacaoScreen(descricaoScreen: 'ScreenListaChamado');
      carregarListaChamados();
    }

    if (nomeTelaChamando == 'ScreenAberturaChamado') {
      enviarAtualizacaoScreen(descricaoScreen: 'ScreenAberturaChamado');
      carregarListaEstrutura();
    }
  }

  //
  //
  //------------------------------------------
  @override
  void onClose() {
    print('fechou o controller lista chamado [$hashCode]');
    super.onClose();
  }

  //
  //
  //------------------------------------------
  void carregarListaChamados() async {
    try {
      //
      carregandoLista = true;

      update(['listaChamados']);

      listaChamadosTemp.clear();
      listaChamados.clear();

      String respostaServidor = await getListaCompletaChamado();

      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        carregandoLista = false;
        erroLeitura = true;
        update(['listaChamados']);
        return;
      }

      //
      List<dynamic> jsonChamados = json.decode(respostaServidor);

      //
      for (int x = 0; x < jsonChamados.length; x++) {
        var chamado = EstruturaChamado();
        chamado.codRecordChamado = jsonChamados[x]['cod_record_chamado'];
        chamado.codRecordFabrica = jsonChamados[x]['cod_record_fabrica'];
        chamado.codRecordDepartamento = jsonChamados[x]['cod_record_departamento'];
        chamado.desDepartamento = jsonChamados[x]['des_departamento'];
        chamado.codRecordWorkcenter = jsonChamados[x]['cod_record_workcenter'];
        chamado.desWorkcenter = jsonChamados[x]['des_workcenter'];
        chamado.codRecordEquipamento = jsonChamados[x]['cod_record_equipamento'];
        chamado.desEquipamento = jsonChamados[x]['des_equipamento'];
        chamado.codRecordMotivoChamado = jsonChamados[x]['cod_record_motivo_chamado'];
        chamado.desMotivoChamado = jsonChamados[x]['des_motivo_chamado'];
        chamado.desComentario = jsonChamados[x]['des_comentario'];
        chamado.codRecordUsuario = jsonChamados[x]['cod_record_usuario'];
        chamado.nomeUsuarioEnderecado = jsonChamados[x]['nome_usuario_enderecado'];
        chamado.codRecordGrupoSolucionador = jsonChamados[x]['cod_record_grupo_solucionador'];
        chamado.desGrupoSolucionadorEnderecado =
            jsonChamados[x]['des_grupo_solucionador_enderecado'];
        chamado.indStatus = jsonChamados[x]['ind_status'];
        chamado.dttAceite = jsonChamados[x]['dtt_aceite'];
        chamado.dttStart = jsonChamados[x]['dtt_start'];
        chamado.dttEnd = jsonChamados[x]['dtt_end'];
        chamado.desComentarioCancelamento = jsonChamados[x]['des_comentario_cancelamento'];
        chamado.dataCriacao = jsonChamados[x]['data_criacao'];
        chamado.codRecordCriadoPor = jsonChamados[x]['cod_record_criado_por'];
        chamado.nomeUsuarioCriadoPor = jsonChamados[x]['nome_usuario_criado_por'];
        chamado.dataAlteracao = jsonChamados[x]['data_alteracao'];
        chamado.codRecordAlteradoPor = jsonChamados[x]['cod_record_alterado_por'];
        chamado.nomeUsuarioAlteradoPor = jsonChamados[x]['nome_usuario_alterado_por'];
        chamado.indActive = jsonChamados[x]['ind_active'];

        listaChamadosTemp.add(chamado);

        //
      }

      aplicarFiltroListaChamados();

      carregandoLista = false;

      erroLeitura = false;

      update(['listaChamados']);

      //
    } catch (e) {
      print('erro carregarListaChamados(): $e');
    }
  }

  //
  //
  //------------------------------------------
  Future<void> aplicarFiltroListaChamados() async {
    try {
      //
      listaChamados.clear();
      //
      for (EstruturaChamado chamado in listaChamadosTemp) {
        switch (chamado.indStatus) {
          case 'canceled':
            if (statusCanceled) listaChamados.add(chamado);
            break;
          case 'canceled_user':
            if (statusCanceledUser) listaChamados.add(chamado);
            break;
          case 'not_answered':
            if (statusNotAsnwered) listaChamados.add(chamado);
            break;
          case 'created':
            if (statusCreated) listaChamados.add(chamado);
            break;
          case 'accepted':
            if (statusAccepted) listaChamados.add(chamado);
            break;
          case 'working':
            if (statusWorking) listaChamados.add(chamado);
            break;
          case 'resolved':
            if (statusResolved) listaChamados.add(chamado);
            break;
        }
      }
      //
      carregandoLista = false;

      erroLeitura = false;

      update(['listaChamados']);
      //
      //
    } catch (e) {
      print('erro aplicarFiltroListaChamados(): $e');
    }
  }

  //
  //
  //------------------------------------------
  void atualizarTodosStatus() {
    statusCanceled = statusTodos;
    statusCanceledUser = statusTodos;
    statusNotAsnwered = statusTodos;
    statusCreated = statusTodos;
    statusAccepted = statusTodos;
    statusWorking = statusTodos;
    statusResolved = statusTodos;

    update(['listaFiltros']);
  }

  //
  //
  //--------------------------------------------------
  void atualizarListaWorkcenter() {
    try {
      listaWorkcenter.clear();
      listaEquipamento.clear();
      listaMotivo.clear();

      codRecordWorkcenterSelecionado = null;
      codRecordEquipamentoSelecionado = null;
      codRecordMotivoSelecionado = null;

      String workcenterAnterior = '';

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

            workcenterAnterior = listaEstrutura[x].desWorkcenter;
          }
        }
      }
      //
      update(['dropDownWorkcenter']);
      update(['dropDownEquipamento']);
      update(['dropDownMotivo']);
      //
    } catch (e) {
      print('erro atualizarListaWorkcenter(): $e');
    }
  }

  //
  //
  //---------------------------------------------------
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
            equipamentoAnterior = listaEstrutura[x].desEquipamento;
          }
        }
      }
      //
      update(['dropDownEquipamento']);
      update(['dropDownMotivo']);
      //
    } catch (e) {
      print('erro atualizarListaEquipamento(): $e');
    }
  }

  //
  //
  //---------------------------------------------------
  void atualizarListaMotivo() {
    try {
      String motivoAnterior = '';

      listaMotivo.clear();

      codRecordMotivoSelecionado = null;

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
            motivoAnterior = listaEstrutura[x].desMotivoChamado;
          }
        }
      }
      //
      update(['dropDownMotivo']);
      //
    } catch (e) {
      print('erro atualizarListaMotivo(): $e');
    }
  }

  //
  //
  //---------------------------------------------------
  void gravarAberturaChamado(BuildContext context) async {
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
      mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_116'.tr);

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
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_166'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        Get.back();
        return;
      }

      //
      Globais.codRecordChamadoCriado = respostaServidor;

      for (int x = 0; x < imagensSelecionadas.length; x++) {
        postEnviarImagem(imagensSelecionadas[x].bytes);
      }

      Get.back();

      aguardandoAceite = true;

      update(['aberturaChamado']);
      //

      loopAguardarAceiteChamado(context);

      //
    } catch (e) {
      print('erro: [$e]');
    }
  }

  //
  //
  //------------------------------------------------------------------------
  void carregarListaEstrutura() async {
    try {
      aguardeCarregandoEstrutura = true;

      Globais.codRecordUserChamado = '';

      update(['aberturaChamado']);

      String respostaServidor = await getListaEstrutura();

      if (respostaServidor == 'erro') return;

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
          departamentoAnterior = listaEstruturaJson[x]['des_departamento'];
        }
        //
      }

      aguardeCarregandoEstrutura = false;

      update(['aberturaChamado']);

      //
    } catch (e) {
      print('erro: $e');
    }
  }

  //
  //
  //------------------------------------------
  void loopAguardarAceiteChamado(BuildContext context) async {
    try {
      tempoAguardandoAtendimento = 60;

      while (aguardandoAceite) {
        await Future.delayed(const Duration(seconds: 1));

        String respostaServidor = await getBuscarDetalheChamado();

        if (respostaServidor != 'erro' && respostaServidor.isNotEmpty && respostaServidor != '[]') {
          List<dynamic> detalheChamado = json.decode(respostaServidor);

          if (detalheChamado[0]['ind_status'] == 'accepted') {
            aguardandoAceite = false;
            Get.back();
            dialogChamadoAceito(context);
            return;
          }

          if (detalheChamado[0]['ind_status'] == 'not_answered') {
            aguardandoAceite = false;
            update(['aberturaChamado']);
            dialogChamadoRejeitado(context);
            return;
          }
        }

        tempoAguardandoAtendimento--;

        update(['tempoAguardandoAtendimento']);

        if (tempoAguardandoAtendimento <= 0) {
          aguardandoAceite = false;
          update(['aberturaChamado']);
          dialogChamadoNaoAceito(context);
        } else {}
      }
    } catch (e) {
      print('erro loopAguardarAceiteChamado: $e');
    }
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
  void limparPesquisa() {
    //
    searchController.clear();
    listaUsuariosChamadoFiltrada = List.from(listaUsuariosChamado);
    update();
    //
  }

  //
  //
  //
  void buscarListaUsuariosAbertura({required BuildContext context}) {
    buscarListaUsuarios(
      context: context,
      codRecordWorkCenter: codRecordWorkcenterSelecionado ?? '',
      adicionarRedirecionar: 'ADICIONAR',
    );
  }

  //
  //
  //
  void buscarListaUsuariosRedirecionar({required BuildContext context}) {
    buscarListaUsuarios(
      context: context,
      codRecordWorkCenter: Globais.chamadoSelecionadoParaConsulta.codRecordDepartamento,
      adicionarRedirecionar: 'REDIRECIONAR',
    );
  }

  //
  //
  //
  void buscarListaUsuarios({
    required BuildContext context,
    required String codRecordWorkCenter,
    required String adicionarRedirecionar,
  }) async {
    try {

      if (codRecordWorkcenterSelecionado ==  null || codRecordWorkcenterSelecionado == '') {
        await AwesomeDialog(
          context: Get.context!,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_175'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }

      //
      aguardeCarregandoListaUsuarios = true;
      searchController.text = '';
      //
      update(['listaPessoasAssociarChamado']);
      //
      listaUsuariosChamado.clear();

      // aguarda a resposta da API
      String respostaServidor = await getListaCompletaUsuariosChamado(
        inCodRecordWorkcenter: codRecordWorkcenterSelecionado!,
      );

      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        aguardeCarregandoListaUsuarios = false;
        await AwesomeDialog(
          context: Get.context!,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_110'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }

      //
      // resposta com erro
      if (respostaServidor == '[]') {
        aguardeCarregandoListaUsuarios = false;
        await AwesomeDialog(
          context: Get.context!,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_191'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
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
        //user.profile = jsonUsuarios[x]['profile'];

        //if (user.codRecord != usuario.codRecord) {
        listaUsuariosChamado.add(user);
        //}
      }

      listaUsuariosChamadoFiltrada = List.from(listaUsuariosChamado);

      aguardeCarregandoListaUsuarios = false;

      update(['listaPessoasAssociarChamado']);

      if (adicionarRedirecionar == 'ADICIONAR') {
        //popupListaPessoasAtenderChamado(context);
        popupListaPessoasChamado(context: context, adicionarRedimencionar: 'ADICIONAR');
      } else {
        popupListaPessoasChamado(context: context, adicionarRedimencionar: 'REDIRECIONAR');
      }

      //
    } catch (e) {
      print('erro: [$e]');
    }
    //
  }

  //
  //
  //------------------------------------
  void cancelarAberturaChamado(BuildContext context) {
    if (tempoAguardandoAtendimento <= 0) {
      // abrir dialog para o usuario comentar alguma coisa
      dialogChamadoNaoAceito(context);
    } else {
      // post para atualizar o chamado como cancelado pelo usuario
      //postChamadoCanceladoPeloUsuario();
      postAtualizarStatusChamado(inComentario: '', inStatus: 'canceled_user');
      aguardandoAceite = false;
      update(['aberturaChamado']);
    }
  }

  //
  //
  //--------------------------------------------------
  Future<void> adicionarNovoChatAoChamadoSelecionado() async {
    try {
      //DateFormat formatoEntrada = DateFormat('dd/MM/yyyy HH:mm:ss');
      //DateTime data = formatoEntrada.parse(Globais.chamadoSelecionadoParaConsulta.dataCriacao);

      DateTime data = DateFormat(
        'dd/MM/yyyy HH:mm:ss',
      ).parse(Globais.chamadoSelecionadoParaConsulta.dataCriacao);

      String dataFormatada = DateFormat('dd/MM HH:mm').format(data);

      String desChat =
          '${Globais.chamadoSelecionadoParaConsulta.desDepartamento}-${Globais.chamadoSelecionadoParaConsulta.desWorkcenter} [$dataFormatada]';

      String resposta = await postAdicionarNovoChatChamado(
        inCodRecordChamado: Globais.codRecordChamadoCriado,
        inCodRecordUserOrigem: Globais.chamadoSelecionadoParaConsulta.codRecordCriadoPor,
        inCodRecordUserDestino: Globais.chamadoSelecionadoParaConsulta.codRecordUsuario,
        inDesChat: desChat,
      );

      if (resposta != 'erro') {
        Get.toNamed('/listachat');
      }

    } catch (e) {
      print('erro adicionarNovoChatAoChamadoSelecionado: $e');
    }
  }



  //
//
//
  Future<void> removerUsuariosAssociadoAoChamado() async {

    try {

      Globais.codRecordUserChamado = '';
      nomeUsuarioChamado = '';
      update(['nomeUsuarioChamado']);

      //
    } catch (e) {
      print('erro removerUsuariosAssociadoAoChamado: $e');
    }
  }

  //
  //
  //
}
