//
//
//
import 'package:flutter/material.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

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
