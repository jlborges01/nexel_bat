//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
//
class ScreenPerformanceCelula extends StatefulWidget {
  const ScreenPerformanceCelula({super.key});

  @override
  State<ScreenPerformanceCelula> createState() => _ScreenPerformanceCelulaState();
}

//
//
//
//
class _ScreenPerformanceCelulaState extends State<ScreenPerformanceCelula> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: Container(color: Colors.amber),
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 't_113'.tr, tamanho: 12, cor: Colors.white),
    );
  }

  //
  //
  //
}
