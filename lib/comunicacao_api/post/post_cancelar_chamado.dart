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
//-----------------------------------------------
void cancelarChamado() async {
  try {
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": Globais.codRecordChamadoCriado,
      "desComentario": '',
      "desMotivo": 'cancelado',
    };

    //
    // monta a url
    String url = '/nexel/chamado/cancelarchamado';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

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
