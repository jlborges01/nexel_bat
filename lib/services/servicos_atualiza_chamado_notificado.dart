//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/services/servicos_background.dart';

//
//
//
void atualizarChamadoNotificado(String codRecordChamado) async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": codRecordChamado,
    };

    //
    // monta a url
    String url = '/nexel/usuario/atualizachamadonotificado';

    //
    // aguarda a resposta da API
    await chamarApiPost(bodySend, url, usuario.token ?? '');

    //
  } catch (e) {
    print('erro atualizarChamadoNotificado(): $e ');
  }
}
