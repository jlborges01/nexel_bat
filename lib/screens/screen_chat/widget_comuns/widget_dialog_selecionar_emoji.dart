//
//
//
//
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_lista.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';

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
        child: SizedBox(
          height: 420,
          width: double.infinity,
          child: Column(
            children: [
              Expanded(
                child: EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    Get.find<ControllerChat>().mensagemTextoController.text += emoji.emoji;
                    Get.find<ControllerChat>().mensagemTextoController.selection =
                        TextSelection.fromPosition(
                          TextPosition(
                            offset: Get.find<ControllerChat>().mensagemTextoController.text.length,
                          ),
                        );
                  },
                  config: Config(
                    emojiViewConfig: EmojiViewConfig(
                      columns: MediaQuery.of(context).size.width < 400 ? 7 : 8,
                      emojiSizeMax: MediaQuery.of(context).size.width * 0.07,
                      verticalSpacing: 8,
                      horizontalSpacing: 8,
                    ),

                    checkPlatformCompatibility: true,
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                child: customElevatedButton(
                  funcao: () {
                    Get.back();
                  },
                  texto: 't_008'.tr,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
