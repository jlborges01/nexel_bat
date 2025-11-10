//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

Future<String> postCriarNovoUsuario({
  required String loginController,
  required String nomeController,
  required String emailController,
  required String senhaCriptografada,
  required String usuarioAtivoCadastrar,
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "login": loginController,
      "nome": nomeController,
      "email": emailController,
      "password": senhaCriptografada,
      "active": usuarioAtivoCadastrar,
    };

    //
    // monta a url
    String url = '/nexel/usuario/criarnovo';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro getListaEstrutura: $e');
    retorno = 'erro';
  }

  return retorno;
}
