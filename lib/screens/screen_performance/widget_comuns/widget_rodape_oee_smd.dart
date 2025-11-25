



//
//
//
//-----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';


//
//
//
//-----------------------------------------------------------
Widget rodapeOeeSMD(){

  return Row(
    children: [
      //
      TextoSimples(texto: 'vol. produzido:', tamanho: 14),
  //
      SizedBox(width: 10),

      TextoSimples(texto: '1.152', tamanho: 20, bold: true),
      //
      SizedBox(width: 10),
      //
      Expanded(child: TextoSimples(texto: 'mil', tamanho: 14)),
      //
      TextoSimples(texto: 'target:', tamanho: 14),
      //
      SizedBox(width: 20),
      //
      TextoSimples(texto: '73.1', tamanho: 20, bold: true),
      //
    ],
  );
}