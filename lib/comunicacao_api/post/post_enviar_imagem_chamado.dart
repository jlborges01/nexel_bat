//
//
//
import 'dart:convert';
import 'dart:typed_data';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//-----------------------------------------------------
void postEnviarImagem(Uint8List imagem) async {
  try {
    final imagemBase64 = base64Encode(imagem);

    print('envindo arquivo');

    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChamado": Globais.codRecordChamadoCriado,
      "imagemBase64": imagemBase64,
    };

    String url = '/nexel/chamado/addarquivo';

    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    print('resposta addarquivo [$respostaServidor]');
  } catch (e) {
    print('Erro ao enviar imagem: $e');
  }
}
