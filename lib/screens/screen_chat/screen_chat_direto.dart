//
//
//
//
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_barra_inferior_mensagem.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_enviada.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_recebida.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'widget_comuns/widget_mensagem_comum.dart';

//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
class ScreenChatBat extends StatefulWidget {
  const ScreenChatBat({super.key});

  @override
  State<ScreenChatBat> createState() => _ScreenChatBatState();
}

//
//
//
//
class _ScreenChatBatState extends State<ScreenChatBat> {
  //
  //bool _emojiVisible = false;

  //
  //
  @override
  void initState() {
    super.initState();
    FlutterBackgroundService().invoke('chatAberto', {
      'codRecordChat': Globais.chatSelecionadoCodRecord,
    });
  }

  //
  //
  //
  @override
  void dispose() {
    Get.delete<ControllerChatDireto>();
    //
    FlutterBackgroundService().invoke('chatAberto', {'codRecordChat': ''});
    super.dispose();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    //
    double maxWidthMensagem = MediaQuery.of(context).size.width < 400 ? 250 : 500;
    //
    return GetBuilder<ControllerChatDireto>(
      init: ControllerChatDireto(),
      builder: (ctl) {
        //
        return Scaffold(
          //
          backgroundColor: Globais.corBackgroundTela,
          //
          appBar: appBar(),
          //
          body: SafeArea(
            top: true,
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // area do chat
                    Expanded(
                      child: ctl.gerandoListaChatDireto
                          ? mensagemAguardeGerandoLista()
                          : ctl.erroLeitura
                          ? mensagemErroLeitura()
                          : Scrollbar(
                              controller: ctl.scrollController,
                              interactive: true,
                              thumbVisibility: true,
                              // força exibição da barra
                              trackVisibility: true,
                              // mostra o trilho se quiser
                              thickness: 6,
                              // espessura da barra
                              radius: Radius.circular(8),
                              // borda arredondada
                              child: ListView.builder(
                                itemCount: ctl.listaMensagensChat.length,
                                controller: ctl.scrollController,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  //
                                  var chat = ctl.listaMensagensChat[index];
                                  //
                                  return chat.indTipoMensagem == 'data'
                                      ? mostrarData(chat.dttRecord)
                                      : chat.codRecordRemetente != usuario.codRecord
                                      ? mensagemRecebida(context, chat, maxWidthMensagem)
                                      : mensagemEnviada(context, chat, maxWidthMensagem);
                                },
                              ),
                            ),
                    ),
                    //
                    // barra onde digita a mensagem nova
                    BarraInferiorDigitarMensagem(),
                    //
                    //
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          buildAvatarChat(Globais.chatSelecionadoIndGrupo, Globais.chatSelecionadoProfile),
          SizedBox(width: 5),
          TextoSimples(texto: '${Globais.chatSelecionadoNome}', tamanho: 16, cor: Colors.white),
        ],
      ),
      actions: [
        
      ],
    );
  }



}
