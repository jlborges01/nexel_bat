


//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_chat/controller/controller_chat_direto.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_comum.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_enviada.dart';
import 'package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_recebida.dart';
import 'package:nexel/widget_comum/widget_comun.dart';


//
//
//
//
Widget areaMensagens(BuildContext context) {
  //
  double maxWidthMensagem = MediaQuery.of(context).size.width < 400 ? 250 : 500;

  //
  return Expanded(
    child: Container(
      color: Colors.white,
      child: GetBuilder(
        init: ControllerChatDireto(),
        builder:
            (ControllerChatDireto ctl) => //
        ctl.gerandoListaChatDireto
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
    ),
  );
}