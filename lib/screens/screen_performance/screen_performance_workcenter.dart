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
class ScreenPerformanceWorkcenter extends StatefulWidget {
  const ScreenPerformanceWorkcenter({super.key});

  @override
  State<ScreenPerformanceWorkcenter> createState() => _ScreenPerformanceWorkcenterState();
}

//
//
//
//
class _ScreenPerformanceWorkcenterState extends State<ScreenPerformanceWorkcenter> {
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
      title: TextoSimples(texto: 't_115'.tr, tamanho: 12, cor: Colors.white),
    );
  }

  //
  //
  //
}
