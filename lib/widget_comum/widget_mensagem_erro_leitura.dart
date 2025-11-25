//
//
//----------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
//----------------------------------------------------
Widget mensagemErroLeitura() {
  return Center(
    child: Column(
      children: [
        SizedBox(height: 60),
        Center(child: Icon(Icons.error, size: 50, color: Colors.red)),
        SizedBox(height: 15),
        Center(
          child: TextoSimples(texto: 't_110'.tr, tamanho: 16, cor: Colors.red),
        ),
        SizedBox(height: 15),
      ],
    ),
  );
}
