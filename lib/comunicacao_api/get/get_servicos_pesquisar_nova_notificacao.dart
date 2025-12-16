//
//
//
//
//
//
//
import 'package:nexel/comunicacao_api/api_get_servico_background.dart';
import 'package:nexel/servico_background/on_start/servicos_on_start_android.dart';

//
//
//
Future<String> pesquisarMensagemNovaChat() async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": nomeDevice,
      "ipDevice": ipDevice,
      "codRecordUser": codRecordUser, //
    };

    //
    // monta a url
    String url = '/nexel/usuario/notificacao';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGetBackground(ipServidor, bodySend, url, token, false);

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      return 'erro';
    }

    if (respostaServidor == 'autenticacao_token') {
      return 'autenticacao_token';
    }

    return respostaServidor;
    //
  } catch (e) {
    print('erro ao pesquisar mensagem nova [$e]');
  }
  //
  return '';
} //
