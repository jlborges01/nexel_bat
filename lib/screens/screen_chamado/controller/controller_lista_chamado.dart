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
  List<EstruturaChamado> listaChamados = [];
  bool carregandoLista = false;
  bool erroLeitura = false;

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    carregarListaChamados();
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
  void carregarListaChamados() async {
    //
    try {
      //
      carregandoLista = true;

      update();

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
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '');

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        carregandoLista = false;
        erroLeitura = true;
        update();
        return;
      }

      print('resposta = $respostaServidor');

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

        listaChamados.add(chamado);

        print('chamado ${chamado.desWorkcenter}');
        //
      }

      carregandoLista = false;

      update();

      //
    } catch (e) {
      print('erro carregarListaChamados(): $e');
    }
    //
  }
}
