//
//
//
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';

Future<String> buscaStatusUsuario({required String codRecordUser}) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUserAlterar": codRecordUser,
    };

    //
    // monta a url
    String url = '/nexel/usuario/statususuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro: $e');
  }
  return '';
  //
}
