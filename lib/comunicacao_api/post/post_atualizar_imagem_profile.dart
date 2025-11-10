//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//-----------------------------------------------------
Future<void> postAtualizarImagemProfile({
  required String imagemReduzida, //
}) async {
  //
  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "usuarioLogin": usuario.codRecord,
      "profile": imagemReduzida,
    };

    //
    // monta a url
    String url = '/nexel/usuario/updateprofile';

    //
    // aguarda a resposta da API
    await chamarApiPost(bodySend, url, usuario.token ?? '', false);
  } catch (e) {
    print('erro getListaEstrutura: $e');
  }
}
