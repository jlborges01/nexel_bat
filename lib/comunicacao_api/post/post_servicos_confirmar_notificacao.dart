//
//
//
//
import 'package:nexel/comunicacao_api/api_post_servico_background.dart';
import 'package:nexel/servico_background/on_start/servicos_on_start_android.dart';

//
//
//
//
Future<void> confirmarRecebimentoNotificacao(String codRecordNotificacao) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": nomeDevice,
      "ipDevice": ipDevice,
      "codRecordUser": codRecordUser,
      "codRecordNotificacao": codRecordNotificacao,
    };

    //
    // monta a url
    String url = '/nexel/usuario/confirmarnotificacao';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPostBackground(
      ipServidor,
      bodySend,
      url,
      token,
      false,
    );

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      return;
    }

    return;
  } catch (e) {
    print('erro ao pesquisar mensagem nova [$e]');
  }
}
