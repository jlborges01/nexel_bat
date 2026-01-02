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
//--------------------------------------------------------------
Future<String> postAtualizarStatusChamado({ required String inComentario , required String
inStatus})
async {
  //
  try {
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": Globais.codRecordChamadoCriado,
      "desComentario": inComentario,
      "desMotivo": inStatus,
    };

    //
    // monta a url
    String url = '/nexel/chamado/atualizarstatuschamado';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // valida a resposta da API
    if (respostaServidor == 'erro' || respostaServidor == 'falha') {
      return respostaServidor;
    }

    return respostaServidor;

    //
  } catch (e) {
    print('erro: [$e]');
    return 'erro';
  }
  //
}
