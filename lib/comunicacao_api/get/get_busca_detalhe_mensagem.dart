//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

Future<String> getBuscaDetalheMensagem({
  required String codRecordMensagem, //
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
      "codRecordMensagem": codRecordMensagem,
    };

    //
    // monta a url
    String url = '/nexel/usuario/detalhemensagem';

    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro getBuscaDetalheMensagem: $e');
    retorno = 'erro';
  }

  return retorno;
}
