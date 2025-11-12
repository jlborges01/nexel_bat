//
//
//
//
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
//----------------------------------------------------------------
Future<String> postEnviarMensagemTextoChat({
  required String chatSelecionadoCodRecord,
  required String mensagemTexto, //
}) async {
  //
  try {
    //
    // criptografar mensagem
    final textoMensagemCriptografado = encrypter.encrypt(mensagemTexto, iv: iv);
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordChat": chatSelecionadoCodRecord,
      "textoMensagem": textoMensagemCriptografado.base64.toString(),
    };

    //
    // monta a url
    String url = '/nexel/usuario/addmensagemtexto';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //mensagemTextoController.text = '';
    return respostaServidor;

    //update();
  } catch (e) {
    print('erro enviar mensagem: $e');
    return 'erro';
  }
}
