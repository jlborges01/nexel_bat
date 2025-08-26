//
//
//
//import 'package:flutter/material.dart';

//
//
//
import 'dart:convert';
import 'package:nexel/models/model_estrutura_chamado.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/services/servicos_atualiza_chamado_notificado.dart';
import 'package:nexel/services/servicos_notificacao_chamado.dart';
import 'package:nexel/services/servicos_pesquisar_novo_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
void buscarNovosChamado(Usuario usuario) async {
  try {
    //
    //if (Globais.chamadoSendoNotificado) return;

    // chama api para pesquisar novos chamados
    String listaNovoChamado = await pesquisarNovoChamado(usuario);

    //
    if (listaNovoChamado == 'erro' ||
        listaNovoChamado == '' ||
        listaNovoChamado == '[]') {
      return;
    }

    //
    List<dynamic> jsonChamado = [];

    jsonChamado = json.decode(listaNovoChamado);

    for (var chamadoApi in jsonChamado) {
      //
      print('achou chamado cod_record = [${chamadoApi['cod_record_chamado']}]');

      EstruturaChamadoModel chamado = EstruturaChamadoModel();
      chamado.codRecordChamado = chamadoApi['cod_record_chamado'];
      chamado.desDepartamento = chamadoApi['des_departamento'];
      chamado.desWorkcenter = chamadoApi['des_workcenter'];
      chamado.desEquipamento = chamadoApi['des_equipamento'];
      chamado.desMotivoChamado = chamadoApi['des_motivo'];
      chamado.desComentario = chamadoApi['des_comentario'];
      chamado.criadoPor = chamadoApi['criado_por'];
      chamado.profile = chamadoApi['profile'];
      chamado.dttRecord = chamadoApi['dtt_record'];

      atualizarChamadoNotificado(chamadoApi['cod_record_chamado']);

      showCallNotificationChamado(chamado);

      Globais.chamadoSendoNotificado = true;
    }

    //
  } catch (e) {
    print('erro buscarNovosChamado():  [$e]');
  }
}
