


//
//
//
//------------------------------------------
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//------------------------------------------
Future<void> deletarChatSelecionado(String codRecordChat) async {
  try {
    // vai verificar se o servidor responde
    var bodySend = {
      "device": usuario.nomeDevice,
      "ipAddress": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": codRecordChat,
    };

    // monta a url
    String url = '/nexel/usuario/deletarchat';

    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token.toString(), false);

  } catch (e) {
    print('erro: [$e');
  }
}