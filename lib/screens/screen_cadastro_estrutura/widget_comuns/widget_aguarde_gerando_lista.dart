
//
//
//----------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:get/get.dart';

//
//
//----------------------------------------------
Widget aguardeCarregandoEstrutura() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: MainAxisSize.min,
    children: [
      SizedBox(height: 50),
      CircularProgressIndicator(),
      SizedBox(height: 30),
      TextoSimples(texto: 't_138'.tr, tamanho: 20),
      SizedBox(height: 50),
    ],
  );
}