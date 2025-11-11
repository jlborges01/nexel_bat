//
//
//
import 'dart:convert';
import 'dart:io';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//-------------------------------------------------------
void enviarImagemChat({
  required File imagem,
  required String chatSelecionadoCodRecord, //
}) async {
  //
  try {
    //
    final bytes = await imagem.readAsBytes();
    final imagemBase64 = base64Encode(bytes);

    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": chatSelecionadoCodRecord,
      "imagemBase64": imagemBase64,
      "tipo": "arquivo", // controle no back-end
    };

    String url = '/nexel/usuario/addmensagemimagem';

    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
  } catch (e) {
    print('Erro ao enviar imagem: $e');
  }
}
