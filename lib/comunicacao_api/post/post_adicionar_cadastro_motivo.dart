
//
//
//
//----------------------------------------
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//----------------------------------------
Future<String> postAdicionarMotivo({
  required String codRecordEquipamento ,
  required String descricaoMotivo
}) async {
  //
  String retorno = '';

  try {
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordEquipamento": codRecordEquipamento ,
      "desMotivo" : descricaoMotivo
    };

    //
    // monta a url
    String url = '/nexel/cadastros/adicionarmotivo';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);
    //
    return respostaServidor;
    //
  } catch (e) {
    print('erro postAdicionarMotivo: $e');
    retorno = 'erro';
  }

  return retorno;
}
