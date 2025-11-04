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
import 'package:nexel/screens/screen_chat/widget_comuns/widget_area_mensagens.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_barra_inferior_digitar_mensagem.dart';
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
    return Scaffold(
      //
      backgroundColor: Colors.white,
      //
      //appBar: appBar(),
      //
      body: Column(
        children: [
          // appBar
          appBarPersonalizado(),
          Divider(height: 1, color: Globais.corBackgroundScaffold),
          // area de mensagens
          areaMensagens(context),
          // area onde digita as mensagens
          barraInferiorDigitarMensagemNew(context),
          SizedBox(height: 50,),
        ],
      ),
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
      actions: [],
    );
  }

  //
  //
  //
  Widget appBarPersonalizado() {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // cor e opacidade da sombra
            offset: const Offset(0, 4), // deslocamento: 0 no eixo X, 4 no eixo Y (sombra pra baixo)
            blurRadius: 3, // suaviza a sombra
            spreadRadius: 0, // controla o quanto a sombra se espalha
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 35.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back),
              color: Globais.corAppBar,
            ),
            SizedBox(width: 20),
            buildAvatarChat(Globais.chatSelecionadoIndGrupo, Globais.chatSelecionadoProfile),
            SizedBox(width: 5),
            TextoSimples(
              texto: '${Globais.chatSelecionadoNome}',
              tamanho: 16,
              cor: Globais.corAppBar,
            ),
          ],
        ),
      ), //
    );
  }
}
