//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

Future<String> chamarApiTesteServidor(String ipDigitado) async {
  try {
    // vai verificar se o servidor responde
    var bodySend = {
      "device": usuario.nomeDevice,
      "ipAddress": usuario.ipDevice,
    };

    // monta a url
    String url = '/nexel/servidor/teste';

    usuario.ipServidor = ipDigitado.toString();

    print('url teste servidor [$url]');

    String respostaServidor = await chamarApiPost(bodySend, url, '');

    print('resposta servidor [$respostaServidor]');

    return respostaServidor;
  } catch (e) {
    return 'erro';
  }
}
