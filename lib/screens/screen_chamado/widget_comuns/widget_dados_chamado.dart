//
//
//
import 'package:flutter/material.dart';

import '../../../widget_comum/widget_texto_simples.dart';

//
//
//-----------------------------------
Widget dadosChamado({required String titulo, required String conteudo}) {
  return Column(
    mainAxisSize: MainAxisSize.max,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      //
      TextoSimples(texto: titulo, tamanho: 12),
      //
      TextoSimples(texto: conteudo, tamanho: 16, bold: true),
      //
      SizedBox(height: 10),
    ],
  );
}
