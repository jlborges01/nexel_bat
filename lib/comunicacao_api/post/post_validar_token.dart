//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

Future<String> postValidarToken() async {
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
    String url = '/nexel/servidor/testeautenticacao';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', true);

    print('resposta postValidarToken: $respostaServidor');

    return respostaServidor;
    //
  } catch (e) {
    print('erro postValidarToken: $e');
    retorno = 'erro';
  }

  return retorno;
}
