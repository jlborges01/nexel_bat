//
//
//
// busca novas mensagens de chat
import 'package:nexel/comunicacao_api/get/get_servicos_pesquisar_nova_notificacao.dart';
import 'package:nexel/servico_background/notificacao/servicos_enviar_notificacao.dart';

//
//
//
//-----------------------------------------------
Future<void> buscarNovasMensagensNotificacao({required String codRecordChat}) async {
  try {
    //
    String notificacaoNova = await pesquisarMensagemNovaChat();

    if (notificacaoNova == 'autenticacao_token') {
      return;
    } else {
      if (notificacaoNova != 'erro' && notificacaoNova != '' && notificacaoNova != '[]') {
        //
        enviarNotificacao(notificacaoNova, codRecordChat);
        //
      } else {
        if (notificacaoNova == 'autenticacao_token') {
          //print('não vai fazer nada porque a API não retornou coisa boa');
          //FlutterBackgroundService().invoke('token');
        } else if (notificacaoNova == 'erro') {
          //print('não vai fazer nada porque a API não retornou coisa boa');
        }
      }
    }
  } catch (e) {
    print('erro buscarNovasMensagensNotificacao(): $e');
  }
}
