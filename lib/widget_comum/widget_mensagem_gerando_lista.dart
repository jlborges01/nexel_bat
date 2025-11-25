
//
//
//--------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//--------------------------------------------------
Center mensagemAguardeGerandoLista() {
  return Center(
    child: ListView(
      children: [
        SizedBox(height: 60),
        Center(child: CircularProgressIndicator()),
        SizedBox(height: 15),
        Center(child: TextoSimples(texto: 't_053'.tr, tamanho: 16)),
      ],
    ),
  );
}
