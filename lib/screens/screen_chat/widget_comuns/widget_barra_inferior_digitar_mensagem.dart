//
//
//
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/post/post_enviar_mensagem_texto_chat.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_lista.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_selecionar_imagem_galeria.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:get/get.dart';

//
//
//
//
Widget barraInferiorDigitarMensagemNew(BuildContext context) {
  bool emojiVisible = false;

  return Container(
    color: Globais.corAppBar,
    height: 50,
    child: GetBuilder<ControllerChat>(
      builder: (ctl) => Row(
        children: [
          IconButton(
            icon: Icon(
              // ignore: dead_code
              !emojiVisible ? Icons.emoji_emotions_outlined : Icons.keyboard_alt_outlined,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () {
              abrirDialogSelecionarImoji(context);
            },
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6.0, bottom: 6.0),
              child: TextField(
                controller: ctl.mensagemTextoController,
                focusNode: ctl.focusNode,
                maxLines: 5,
                onTap: () {
                  emojiVisible = false;
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 't_054'.tr,
                  contentPadding: EdgeInsets.only(left: 6.0, top: 12.0),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 50,
            child: IconButton(
              icon: Icon(Icons.attach_file, color: Colors.white, size: 30),
              onPressed: () {
                // enviar imagem
                selecionarImagemGaleria(
                  context: context,
                  chatSelecionadoCodRecord: ctl.chatSelecionadoCodRecord,
                );
              },
            ),
          ),
          IconButton(
            icon: Icon(Icons.send_outlined, color: Colors.white, size: 30),
            onPressed: () async {
              // enviar texto
              await enviarMensagemTextoChat(
                chatSelecionadoCodRecord: ctl.chatSelecionadoCodRecord,
                mensagemTexto: ctl.mensagemTextoController.text.trim(),
              );
              ctl.mensagemTextoController.text = '';
              ctl.update();
            },
          ),
        ],
      ),
    ),
  );
}

//
//
//
//
void abrirDialogSelecionarImoji(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SizedBox(
            height: 320,
            child: Column(
              children: [
                EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    Get.find<ControllerChat>().mensagemTextoController.text += emoji.emoji;
                    Get.find<ControllerChat>()
                        .mensagemTextoController
                        .selection = TextSelection.fromPosition(
                      TextPosition(
                        offset:
                            Get.find<ControllerChat>().mensagemTextoController.text.length,
                      ),
                    );
                  },
                  config: Config(
                    emojiViewConfig: EmojiViewConfig(emojiSizeMax: 28),
                    checkPlatformCompatibility: true,
                  ),
                ),
                Container(
                  color: Colors.white,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                      ),
                      backgroundColor: WidgetStateProperty.all(Globais.corAppBar),
                      foregroundColor: WidgetStateProperty.all(
                        const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
