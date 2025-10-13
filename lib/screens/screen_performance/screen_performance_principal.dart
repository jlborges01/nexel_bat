//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//
class ScreenPerformancePrincipal extends StatefulWidget {
  const ScreenPerformancePrincipal({super.key});

  @override
  State<ScreenPerformancePrincipal> createState() => _ScreenPerformancePrincipalState();
}

//
//
//
//
class _ScreenPerformancePrincipalState extends State<ScreenPerformancePrincipal> {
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
      title: TextoSimples(texto: 't_112'.tr, tamanho: 12, cor: Colors.white),
    );
  }

  //
  //
  //
}
