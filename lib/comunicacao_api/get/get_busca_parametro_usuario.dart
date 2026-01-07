//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//--------------------------------------------------
Future<String> getBuscarParametroUsuario({
  required String inCodRecordUser,
  required String inValGrupo,
  required String inDesParametro,
}) async {
  //
  String retorno = '';
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUsuario": inCodRecordUser,
      "valGrupo": inValGrupo,
      "desParametro": inDesParametro,
    };

    //
    // monta a url
    String url = '/nexel/usuario/getparametro';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro getListaDepartamentos: $e');
    retorno = 'erro';
  }

  return retorno;
}
