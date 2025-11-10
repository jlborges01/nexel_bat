//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//---------------------------------------------
Future<String> postExcluirNotificacao({
  required String codRecordNotificacao, //
}) async {
  //
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordNotificacao": codRecordNotificacao,
    };

    //
    // monta a url
    String url = '/nexel/usuario/excluirnotificacao';

    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro postExcluirNotificacao: $e');
    retorno = 'erro';
  }

  return retorno;
}
