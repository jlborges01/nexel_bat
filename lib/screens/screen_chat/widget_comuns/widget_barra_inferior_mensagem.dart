



  //
  //
  //
  import 'dart:io';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/screen_chat_direto.dart';



//
//
//
//
class BarraInferiorDigitarMensagem extends StatefulWidget {
  const BarraInferiorDigitarMensagem({super.key});

  @override
  State<BarraInferiorDigitarMensagem> createState() => _BarraInferiorDigitarMensagemState();
}



//
//
//
//
class _BarraInferiorDigitarMensagemState extends State<BarraInferiorDigitarMensagem> {

  bool _emojiVisible = false;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ControllerChatDireto>(
      builder: (ctl) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFF0062C3),
                  //borderRadius: BorderRadius.circular(35),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        !_emojiVisible
                            ? Icons.emoji_emotions_outlined
                            : Icons.keyboard_alt_outlined,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _emojiVisible = !_emojiVisible;
                          if (_emojiVisible) {
                            FocusScope.of(context).unfocus();
                          } else {
                            ctl.focusNode.requestFocus();
                          }
                        });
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
                            setState(() {
                              _emojiVisible = false;
                            });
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
                      width: 30,
                      child: IconButton(
                        icon: Icon(Icons.attach_file, color: Colors.white),
                        onPressed: selecionarImagemGaleria,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.send_outlined, color: Colors.green),
                      onPressed: () =>
                          ctl.enviarMensagemTexto(ctl.mensagemTextoController.text.trim()),
                    ),
                  ],
                ),
              ),
            ),
            if (_emojiVisible)
              SizedBox(
                height: 250,
                child: EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    ctl.mensagemTextoController.text += emoji.emoji;
                    ctl.mensagemTextoController.selection = TextSelection.fromPosition(
                      TextPosition(offset: ctl.mensagemTextoController.text.length),
                    );
                  },
                  config: Config(
                    emojiViewConfig: EmojiViewConfig(emojiSizeMax: 28),
                    checkPlatformCompatibility: true,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }


    //
  //
  //
  Future<void> selecionarImagemGaleria() async {
    final ImagePicker picker = ImagePicker();

    final XFile? imagemSelecionada = await picker.pickImage(source: ImageSource.gallery);

    if (imagemSelecionada != null) {
      File imagem = File(imagemSelecionada.path);

      // Mostra o bottom sheet de confirmação antes de enviar

      if (!mounted) return;

      bool? confirmarEnvio = await showModalBottomSheet<bool>(
        context: context, // ou use seu context, se tiver
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => BottomSheetConfirmarImagem(imagem: imagem),
      );

      // Se o usuário confirmou, envia a imagem
      if (confirmarEnvio == true) {
        Get.put(ControllerChatDireto()).enviarImagem(imagem);
      }
    }
  }

}


