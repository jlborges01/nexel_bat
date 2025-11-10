//
//
//
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/comunicacao_api/post/post_enviar_imagem_chat.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_barra_inferior_mensagem.dart';

//
//
//
//
Future<void> selecionarImagemGaleria(BuildContext context) async {
  final ImagePicker picker = ImagePicker();

  final XFile? imagemSelecionada = await picker.pickImage(source: ImageSource.gallery);

  if (imagemSelecionada != null) {
    File imagem = File(imagemSelecionada.path);

    // Mostra o bottom sheet de confirmação antes de enviar

    bool? confirmarEnvio = await showModalBottomSheet<bool>(
      // ignore: use_build_context_synchronously
      context: context, // ou use seu context, se tiver
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BottomSheetConfirmarImagem(imagem: imagem),
    );

    // Se o usuário confirmou, envia a imagem
    if (confirmarEnvio == true) {
      enviarImagemChat(imagem: imagem,chatSelecionadoCodRecord:  Get.put(ControllerChatDireto()).chatSelecionadoCodRecord);
      Get.put(ControllerChatDireto()).update();
    }
    //
  }
}
