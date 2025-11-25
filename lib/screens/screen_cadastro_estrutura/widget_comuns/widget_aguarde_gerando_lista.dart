
//
//
//----------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widget_comum/widget_texto_simples.dart';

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