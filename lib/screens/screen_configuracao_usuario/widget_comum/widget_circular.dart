


//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';


//
//
//----------------------------------------------
Expanded circular() {
  return Expanded(
    child: Column(
      children: [
        //
        SizedBox(height: 60),
        //
        Center(child: CircularProgressIndicator()),
        //
        SizedBox(height: 15),
        //
        TextoSimples(texto: 't_045'.tr, tamanho: 16),
      ],
    ),
  );
}