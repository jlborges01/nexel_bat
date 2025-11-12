



//
//
//
//
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_lista.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//---------------------------------------------------------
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
