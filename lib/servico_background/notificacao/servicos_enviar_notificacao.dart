//
//
//
//

import 'dart:convert';
import 'package:nexel/comunicacao_api/post/post_servicos_confirmar_notificacao.dart';
import 'package:nexel/servico_background/notificacao/servicos_notificar_dispositivo.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
//
void enviarNotificacao(String notificacaoNova, String codRecordChatAberto) async {
  //
  try {
    //
    List<dynamic> jsonNotificacoes = json.decode(notificacaoNova);

    for (int x = 0; x < jsonNotificacoes.length; x++) {
      //
      Map<String, dynamic> jsonNot = jsonDecode(jsonNotificacoes[x]['des_notificacao']);

      String remetente = '';
      String mensagemDescriptografada = '';
      String mensagem = '';
      String codRecordChat = jsonNot['codRecordChat'] ?? 'vazio';

      print('notificacao recebida: ${jsonNotificacoes[x]['tipo_notificacao']}');

      //==============================================================
      // notificacao de performance
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'performance') {
        //
        remetente = jsonNot['remetente'] ?? '';
        //
        mensagem = jsonNot['mensagem'] ?? '';
        //
        showNotification('\u{1F4CA} - $remetente', mensagem);
      }

      //==============================================================
      // notificacao de texto
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'texto') {
        //
        remetente = jsonNot['remetente'] ?? '';
        //
        mensagemDescriptografada = encrypter.decrypt(
          encrypt.Encrypted.fromBase64(jsonNot['mensagem']),
          iv: iv,
        );
        //
        if (codRecordChatAberto.toString() != codRecordChat.toString()) {
          showNotification('\u{1F4E9} - $remetente', mensagemDescriptografada);
        }
      }

      //==============================================================
      // notificacao de imagem
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'imagem') {
        //
        remetente = jsonNot['remetente'] ?? '';
        //
        mensagem = '\uD83D\uDCF7';
        //
        if (codRecordChatAberto != codRecordChat) {
          showNotification('\u{1F4E9} - $remetente', mensagem);
        }
      }



      //==============================================================
      // notificacao de imagem
      //
      if (jsonNotificacoes[x]['tipo_notificacao'] == 'chamado') {

        print('notificacao de chamado recebida');

      }
      //==============================================================
      // vai confirmar notificacao
      //
      await confirmarRecebimentoNotificacao(jsonNotificacoes[x]['cod_record_notificacao']);
      //
      //
    }
    //
    //
  } catch (e) {
    print('erro enviarNotificacao(): $e');
  }
}
