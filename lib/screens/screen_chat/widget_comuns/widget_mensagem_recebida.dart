//
//
//

import "package:flutter/material.dart";
import "package:nexel/models/model_mensagem_chat.dart";
import "package:nexel/utils/variaveis_globais.dart";
import "package:nexel/widget_comum/widget_texto_simples.dart";
import 'widget_mensagem_comum.dart';

//
//
//
Padding mensagemRecebida(BuildContext context, MensagemChat chat, double maxWidthMensagem) {
  return Padding(
    padding: const EdgeInsets.only(left: 10.0, top: 10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidthMensagem, minWidth: 100),
          child: Card(
            elevation: 3,
            color: Globais.corBackgroundMensagemRecebida,
            child: chat.indTipoMensagem == 'texto'
                ? mensagemTipoTexto(chat.valMensagemTexto, 'recebida')
                : chat.indTipoMensagem == 'imagem'
                ? mensagemTipoImagem(context , chat.codRecord)
                : mensagemTipoChamado(chat.valMensagemTexto),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: TextoSimples(texto: chat.dttRecord, tamanho: 12, cor: Colors.black),
        ),
      ],
    ),
  );
}


