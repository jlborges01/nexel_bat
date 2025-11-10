//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//---------------------------------------------------------
Future<void> postAtualizaFabricaSelecionada() async {
  //
  try {
    //
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codFabrica": '',
      "desFabrica": usuario.desFabrica,
    };

    //
    // monta a url
    String url = '/nexel/log/fabrica';

    //
    await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
  } catch (e) {
    print('erro postAtualizaFabricaSelecionada: $e');
  }
}
