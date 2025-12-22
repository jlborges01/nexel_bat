



//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//-------------------------------------------------------
void enviarAtualizacaoScreen({
  required String descricaoScreen
}) async {
  //
  try {
    //
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "desScreen": descricaoScreen,
    };

    String url = '/nexel/usuario/navegacaotela';

    String resposta = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
  } catch (e) {
    print('Erro ao atualizar screen: $e');
  }
}
