

//
//
//
//-----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_performance/controller/controller_performance.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'package:get/get.dart';

//
//
//
//-----------------------------------------------------------
Widget rodapeMtbfSMD(){
  return Row(
    children: [
      //
      TextoSimples(texto: 'qtd. paradas:', tamanho: 14),
      //
      SizedBox(width: 10),

      GetBuilder<ControllerPerformance>(builder: (ctl) => TextoSimples(texto: '${ctl
          .smdValorQtdParadas}',
          tamanho:
          20, bold:
          true)),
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