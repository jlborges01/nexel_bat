//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//---------------------------------------------------------------
Future<String> getBuscarListaNotificacao() async {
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
    String url = '/nexel/usuario/listanotificacao';

    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', true);

    print('resposta notif = [$respostaServidor]');

    return respostaServidor;
    //
  } catch (e) {
    print('erro getBuscarListaNotificacao: $e');
    retorno = 'erro';
  }

  return retorno;
}
