//
//
//
// busca novas mensagens de chat
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:nexel/comunicacao_api/get/get_servicos_pesquisar_nova_notificacao.dart';
import 'package:nexel/servico_background/notificacao/servicos_enviar_notificacao.dart';

//
//
//
//-----------------------------------------------
Future<String> buscarNovasMensagensNotificacao({required String codRecordChat}) async {
  try {
    //
    String notificacaoNova = await pesquisarMensagemNovaChat();

    print('----------------------------------');
    print('notificacaoNova: $notificacaoNova');
    print('----------------------------------');

    if (notificacaoNova == 'autenticacao_token') {
      return 'autenticacao_token';
    } else {
      if (notificacaoNova != 'erro' && notificacaoNova != '' && notificacaoNova != '[]') {
        //
        enviarNotificacao(notificacaoNova, codRecordChat);
        //
      } else {
        if (notificacaoNova == 'autenticacao_token') {
          print('passou aqui autenticacao_token');
          FlutterBackgroundService().invoke('token');
          return 'autenticacao_token';
        } else if (notificacaoNova == 'erro') {
          //print('não vai fazer nada porque a API não retornou coisa boa');
        }
      }
    }
    return '';
  } catch (e) {
    print('erro buscarNovasMensagensNotificacao(): $e');
    return '';
  }
}
