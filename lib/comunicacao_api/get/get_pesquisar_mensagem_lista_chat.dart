//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//------------------------------------------
Future<String> pesquisarMensagemListaChat({
  required String chatSelecionadoCodRecord, //
}) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat" : chatSelecionadoCodRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/listamensagens';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    //
    // resposta com erro
    if (respostaServidor == 'erro') {
      print('erro ao buscar novas notificaçoes');
    }

    return respostaServidor;
    //
  } catch (e) {
    print('erro ao pesquisar mensagem nova [$e]');
    return 'erro';
  }
} //
