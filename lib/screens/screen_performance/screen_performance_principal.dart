//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_grafico_mtbf_smd.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_grafico_oee_smd.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_rodape_mtbf_smd.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_rodape_oee_smd.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
//---------------------------------------------------------------------------------
class ScreenPerformancePrincipal extends StatelessWidget {
  const ScreenPerformancePrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Globais.corBackgroundScaffold,
      appBar: appBar(),
      body: MediaQuery.of(context).size.width < 880
          ? layoutTelaVertical(context) //
          : layoutTelaHorizontal(),
    );
  }

  //
  //
  //
  Widget layoutTelaHorizontal() {
    return Column(
      children: [
        Expanded(
          flex: 8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                flex: 4,
                child: Container(
                  margin: EdgeInsets.all(50.0),
                  padding: EdgeInsets.all(20.0),
                  decoration: boxDecorationBordaSombra(),
                  child: Column(
                    children: [
                      //
                      TextoSimples(texto: 'OEE SMD', tamanho: 28, bold: true),
                      //
                      Expanded(child: graficoOeeSMD()),
                      //
                      rodapeOeeSMD(),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Container(
                  margin: EdgeInsets.all(50.0),
                  padding: EdgeInsets.all(20.0),
                  decoration: boxDecorationBordaSombra(),
                  child: Column(
                    children: [
                      //
                      TextoSimples(texto: 'MTBF SMD', tamanho: 28, bold: true),
                      //
                      Expanded(child: graficoMtbfSmd()),
                      //
                      rodapeMtbfSMD(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        //
        const Spacer(flex: 1),
//
      ],
    );
  }

  //
  //
  //
  Widget layoutTelaVertical(BuildContext context) {
    //final alturaBox = MediaQuery.of(context).size.height * 0.30;
    return Column(
      children: [
        //
        //
        Expanded(
          flex: 4,
          child: Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20.0),
            decoration: boxDecorationBordaSombra(),
            child: Column(
              children: [
                //
                TextoSimples(texto: 'OEE SMD', tamanho: 28, bold: true),
                //
                Expanded(child: graficoOeeSMD()),
                //
                rodapeOeeSMD(),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20.0),
            decoration: boxDecorationBordaSombra(),
            child: Column(
              children: [
                //
                TextoSimples(texto: 'MTBF SMD', tamanho: 28, bold: true),
                //
                Expanded(child: graficoMtbfSmd()),
                //
                rodapeMtbfSMD(),
              ],
            ),
          ),
        ),
      //
        const Spacer(flex: 1),
        //
      ],
    );
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(texto: 't_112'.tr, tamanho: 16, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.refresh, size: 25, color: Colors.white),
        ),
      ],
    );
  }
}
