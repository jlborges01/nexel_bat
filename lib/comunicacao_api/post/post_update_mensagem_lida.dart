



//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//----------------------------------------------
Future<void> postUpdateMensagemLida({required String codRecordChat}) async {
  //
  try {
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": codRecordChat,
    };

    //
    // monta a url
    String url = '/nexel/usuario/updatemensagenslidas';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    print('resposta update [$respostaServidor]');
    //
    // valida a resposta da API
    if (respostaServidor == 'erro' || respostaServidor == 'falha') {
      return;
    }

    //
  } catch (e) {
    print('erro: [$e]');
  }
  //
}
