

//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//------------------------------------------------------------------------------
void alterarStatusUsuario(String codRecordUser, bool usuarioAtivo) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUserAlterar": codRecordUser,
      "novoValor": usuarioAtivo ? "1" : "0",
    };

    //
    // monta a url
    String url = '/nexel/usuario/alterarstatususuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return;
    }
    //
  } catch (e) {
    print('erro: $e');
  }
  //
}
