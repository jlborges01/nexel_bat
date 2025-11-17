




//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//------------------------------------------------------------------------------
Future<String> postAtualizarSenhaUsuarioAtual(String passwordAtual, String passwordNova) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "password": passwordAtual,
      "passwordnova": passwordNova,
    };

    //
    // monta a url
    String url = '/nexel/usuario/atualizarsenha';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return 'erro';
    }

    return '';
    //
  } catch (e) {
    print('erro: $e');
    return 'erro';
  }
  //
}
