//
//
//
import 'dart:convert';
import 'package:nexel/services/servicos_atualizar_mensagem_notificada.dart';
import 'package:nexel/services/servicos_background.dart';
import 'package:nexel/services/servicos_pesquisar_mensagens_nova_chat.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:nexel/services/servicos_show_notification.dart';

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
Future<void> buscarListaMensagensChat() async {
  //
  try {
    //
    // verifica se existe nova mensagem
    String listaNovasMensagens = await pesquisarMensagemNovaChat(
      usuario.codRecord ?? '',
    );

    // caso encontre algum resultado
    // ira processar as mensagens e notificar
    if (listaNovasMensagens != 'erro' || listaNovasMensagens != '') {
      //
      //
      List<dynamic> jsonNotificacoes = [];

      jsonNotificacoes = json.decode(listaNovasMensagens);

      for (var notify in jsonNotificacoes) {
        String mensagemTexto = '';

        if (notify['ind_tipo_mensagem'] == 'texto') {
          mensagemTexto = encrypter.decrypt(
            encrypt.Encrypted.fromBase64(notify['val_mensagem_texto']),
            iv: iv,
          );
        }

        await showNotification(
          notify['nome_remetente'],
          notify['ind_tipo_mensagem'] == 'texto'
              ? mensagemTexto
              : '\uD83D\uDCF7',
          notify['hora_mensagem'],
        );

        // atualiza o status da mensagem
        atualizarMensagemNotificada(notify['cod_record_mensagem_status']);
        //
      }
      //
    }
    //
  } catch (e) {
    print('erro ao buscarListaMensagensChat(): $e');
  }
  //
}
