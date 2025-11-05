//
//
//
//
import 'dart:convert';

import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_chamado.dart';

//
//
//
//
class ControllerListaChamado extends GetxController {
  //
  //
  //
  static ControllerListaChamado get to => Get.find();

  //
  //
  //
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

  var indiceSelecionado = -1;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller lista chamado [$hashCode]');
    carregarListaChamados();
  }

  //
  //
  //
  @override
  void onClose() {
    print('close');
    print('fechou o controller lista chamado [$hashCode]');
    super.onClose();
  }

  //
  //
  //
  void carregarListaChamados() async {
    //
    try {
      //
      carregandoLista = true;

      update();

      listaChamadosTemp.clear();
      listaChamados.clear();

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
      String url = '/nexel/chamado/listacompleta';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        carregandoLista = false;
        erroLeitura = true;
        update();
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

      update();

      //
    } catch (e) {
      print('erro carregarListaChamados(): $e');
    }
    //
  }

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

      update();
      //
      //
    } catch (e) {
      print('erro aplicarFiltroListaChamados(): $e');
    }
  }

  void atualizarTodosStatus() {
    statusCanceled = statusTodos;
    statusCanceledUser = statusTodos;
    statusNotAsnwered = statusTodos;
    statusCreated = statusTodos;
    statusAccepted = statusTodos;
    statusWorking = statusTodos;
    statusResolved = statusTodos;

    update();
  }
}
