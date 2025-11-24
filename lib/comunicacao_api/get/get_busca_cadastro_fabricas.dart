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
Future<String> getBuscarCadastroFabricas() async {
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
    };

    //
    // monta a url
    String url = '/nexel/cadastros/listafabricas';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro getListaFabricas: $e');
    retorno = 'erro';
  }

  return retorno;
}
