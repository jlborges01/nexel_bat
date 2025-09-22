//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/services/servicos_background.dart';

//
//
//
Future<void> atualizarMensagemNotificada(String codRecordMensagemStatus) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySendNotificacao = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordMensagemStatus": codRecordMensagemStatus,
    };

    //
    // monta a url
    String url = '/nexel/usuario/atualizarnotificacoes';

    //
    // aguarda a resposta da API
    await chamarApiPost(bodySendNotificacao, url, usuario.token ?? '');

    //
  } catch (e) {
    print('erro ao atualizar notificacao: $e');
  }
  //
}
