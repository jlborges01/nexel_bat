//
//
//
import "package:flutter/material.dart";
import "package:nexel/models/model_mensagem_chat.dart";
import "package:nexel/screens/screen_chat/widget_comuns/widget_mensagem_comum.dart";
import "package:nexel/utils/variaveis_globais.dart";
import "package:nexel/widget_comum/widget_texto_simples.dart";

//
//
//
Padding mensagemEnviada(BuildContext context, MensagemChat chat, double maxWidthMensagem) {
  return Padding(
    padding: const EdgeInsets.only(top: 10.0, right: 10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidthMensagem, minWidth: 100),
          child: Card(
            elevation: 3,
            color: Globais.corBackgroundMensagemEnviada,
            child: chat.indTipoMensagem == 'texto'
                ? mensagemTipoTexto(chat.valMensagemTexto, 'enviada')
                : chat.indTipoMensagem == 'imagem'
                ? mensagemTipoImagem(context, chat.codRecord)
                : mensagemTipoChamado(chat.valMensagemTexto),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: TextoSimples(texto: chat.dttRecord, tamanho: 12, cor: Colors.black),
        ),
      ],
    ),
  );
}
