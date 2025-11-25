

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
Widget rodapeMtbfSMD(){
  return Row(
    children: [
      //
      Expanded(child: Text('')),
      //
      TextoSimples(texto: 'target:', tamanho: 14),
      //
      SizedBox(width: 20),
      //
      TextoSimples(texto: '70.8', tamanho: 20, bold: true),
      //
    ],
  );
}