//
//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

//
//
//
//-------------------------------------------------
Future<String> getBuscarListaIdiomas() async {
  //
  String retorno = '';

  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice, //
      "ipDevice": usuario.ipDevice,
    };

    //
    // monta a url
    String url = '/nexel/languages';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    return respostaServidor;
    //
  } catch (e) {
    print('erro getBuscarListaIdiomas: $e');
    retorno = 'erro';
  }

  return retorno;
}
