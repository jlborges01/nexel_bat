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
class ScreenPerformanceLinha extends StatefulWidget {
  const ScreenPerformanceLinha({super.key});

  @override
  State<ScreenPerformanceLinha> createState() => _ScreenPerformanceLinhaState();
}

//
//
//
//
class _ScreenPerformanceLinhaState extends State<ScreenPerformanceLinha> {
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
      title: TextoSimples(texto: 't_114'.tr, tamanho: 12, cor: Colors.white),
    );
  }

  //
  //
  //
}
