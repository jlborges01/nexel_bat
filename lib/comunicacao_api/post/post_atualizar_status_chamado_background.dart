//
//
//
// importar pacotes
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/servico_background/on_start/servicos_on_start_android.dart';

//
//
//
//--------------------------------------------------
Future<void> postAtualizarStatusChamadoBackground({required String codRecordChamado , required
String desMotivo}) async {
  //
  try {
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": nomeDevice,
      "ipDevice": ipDevice,
      "codRecordUser": codRecordUser,
      "codRecordChamado": codRecordChamado,
      "desComentario": '',
      "desMotivo": 'received',
    };

    //
    // monta a url
    String url = '/nexel/chamado/atualizarstatuschamado';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, token, false);

    //
    // valida a resposta da API
    if (respostaServidor == 'erro' || respostaServidor == 'falha') {
      return;
    }
  } catch (e) {
    print('erro: [$e]');
  }
  //
}
