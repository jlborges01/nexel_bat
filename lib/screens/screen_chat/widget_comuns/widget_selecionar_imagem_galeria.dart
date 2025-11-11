//
//
//
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nexel/comunicacao_api/post/post_enviar_imagem_chat.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_lista.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/remover_xxx_widget_barra_inferior_mensagem.dart';

//
//
//
//
Future<void> selecionarImagemGaleria({required BuildContext context, required String chatSelecionadoCodRecord}) async {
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
      enviarImagemChat(imagem: imagem,chatSelecionadoCodRecord:  chatSelecionadoCodRecord);
      Get.put(ControllerChat()).update(['listaMensagens']);
    }
    //
  }
}




//
//
//
//
class BottomSheetConfirmarImagem extends StatelessWidget {
  final File imagem;

  const BottomSheetConfirmarImagem({super.key, required this.imagem});

  @override
  Widget build(BuildContext context) {
    //
    return Center(
      child: AnimatedPadding(
        duration: Duration(milliseconds: 250),
        padding: MediaQuery.of(context).viewInsets + EdgeInsets.only(left: 12, right: 12),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20)),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -3))],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //
              // Header com nome do chat
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                child: Row(
                  children: [
                    Icon(Icons.image, color: Colors.blueGrey),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        't_055'.tr,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(height: 0),
              SizedBox(height: 12),
              //
              // Imagem com borda
              Container(
                decoration: BoxDecoration(color: Colors.grey),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: InteractiveViewer(
                    panEnabled: true,
                    // permite arrastar
                    scaleEnabled: true,
                    // permite zoom
                    minScale: 1.0,
                    maxScale: 4.0,
                    child: Image.file(imagem, height: 200, fit: BoxFit.contain),
                  ),
                ),
              ),
              SizedBox(height: 16),
              //
              // Botões
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.of(context).pop(false),
                        icon: Icon(Icons.close, color: Colors.red),
                        label: Text('t_009'.tr, style: TextStyle(color: Colors.red)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pop(true),
                        icon: Icon(Icons.send_rounded),
                        label: Text('t_008'.tr),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[600],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
