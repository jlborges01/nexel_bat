//
//
//
import 'package:flutter/material.dart';
import 'package:nexel/models/model_chamado.dart';
import 'package:get/get.dart';

import '../../../widget_comum/widget_texto_simples.dart';

//
//
//-------------------------------------

Widget dadosDoChamado(EstruturaChamado chamado) {
  return Expanded(
    child: Padding(
      padding: EdgeInsets.only(left: 10.0, top: 10.0, bottom: 10.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //
            textoWorkCenter(chamado.desWorkcenter),
            //
            textoResponsavel(chamado.nomeUsuarioEnderecado),
            //
            textoMotivoChamado(chamado.desMotivoChamado),
            //
            textoStatus(chamado.indStatus),
            //
            textoDataChamado(chamado.dataCriacao),
            //
          ],
        ),
      ),
    ),
  );
}

//
//
//
Widget textoWorkCenter(String desWorkcenter) {
  return Row(
    mainAxisSize: MainAxisSize.max,
    children: [
      SizedBox(
        width: 80,
        child: Align(
          alignment: AlignmentGeometry.centerLeft,
          child: TextoSimples(texto: 't_066'.tr, tamanho: 12, bold: true),
        ),
      ),
      TextoSimples(texto: desWorkcenter, tamanho: 14, bold: true),
    ],
  );
}

//
//
//
Widget textoResponsavel(String responsavel) {
  return Row(
    children: [
      SizedBox(
        width: 80,
        child: TextoSimples(texto: 't_075'.tr, tamanho: 12, bold: false), // texto
      ),
      TextoSimples(texto: responsavel, tamanho: 14, bold: false),
    ],
  );
}

//
//
//
Widget textoMotivoChamado(String motivoChamado) {
  return Row(
    children: [
      SizedBox(
        width: 80,
        child: TextoSimples(texto: 't_068'.tr, tamanho: 12, bold: false), // label
      ),
      TextoSimples(texto: motivoChamado, tamanho: 14, bold: false),
    ],
  );
}


//
//
//
Widget textoStatus(String status) {
  return Row(
    children: [
      SizedBox(
        width: 80,
        child: TextoSimples(texto: 'status', tamanho: 12, bold: false), //label
      ),
      TextoSimples(texto: status, tamanho: 14, bold: false),
    ],
  );
}

//
//
//
Widget textoDataChamado(String dataChamado) {
  return Row(
    children: [
      SizedBox(
        width: 80,
        child: TextoSimples(texto: 'data chamado', tamanho: 12, bold: false), //label
      ),
      TextoSimples(texto: dataChamado, tamanho: 12, bold: false),
    ],
  );
}

