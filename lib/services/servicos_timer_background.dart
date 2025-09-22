//
//
//
import 'dart:async';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/services/servicos_background.dart';
import 'package:nexel/services/servicos_buscar_lista_mensagens_chat.dart';
import 'package:nexel/services/servicos_buscar_novos_chamados.dart';

//
//
//
void timerServicoBackground(ServiceInstance service) {
  //
  Timer.periodic(Duration(seconds: 5), (timer) async {
    //
    try {
      //
      if (service is AndroidServiceInstance &&
          !await service.isForegroundService()) {
        print('passou aqui teste teste test');
        return;
      }

      if (usuario.codRecord == null || usuario.codRecord.toString().isEmpty) {
        print('não vai fazer nada, nenhum usuario conectado');
      } else {
        print('usuario [${usuario.codRecord}] nome [${usuario.nomeUsuario}]');

        //
        // verificar se tem novo chamado
        buscarNovosChamado(usuario);

        // verificar se tem novas mensagens de chat
        await buscarListaMensagensChat();

        //
      }
    } catch (t) {
      print('erro timer [$t]');
    }
    //
  });
  //
  //
}
