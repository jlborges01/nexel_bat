



//
//
//
//-----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_performance/controller/controller_performance.dart';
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

      GetBuilder<ControllerPerformance>(builder: (ctl) => TextoSimples(texto: '${ctl
      .smdVolumeTotal}',
          tamanho:
      20, bold:
      true)),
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