//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//------------------------------------------------------------
Future<String> postExcluirTodasNotificacao() async {
  //
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/excluirtodasnotificacao';

    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro postExcluirTodasNotificacao: $e');
    retorno = 'erro';
  }

  return retorno;
}
