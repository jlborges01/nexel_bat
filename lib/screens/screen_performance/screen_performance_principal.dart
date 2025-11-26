//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_performance/controller/controller_performance.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_grafico_mtbf_smd.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_grafico_oee_smd.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_rodape_mtbf_smd.dart';
import 'package:nexel/screens/screen_performance/widget_comuns/widget_rodape_oee_smd.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_mensagem_gerando_lista.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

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
      body: GetBuilder<ControllerPerformance>(
        id: 'graficoPrincipal',
        init: ControllerPerformance(),
        builder: (ctl) => Column(
          children: [
            appBarPersonalizado(context),
            ctl.carregandoValores
                ? Expanded(child: Center(child: mensagemAguardeGerandoLista()))
                : Expanded(
                    child: MediaQuery.of(context).size.width < 880
                        ? layoutTelaVertical(context) //
                        : layoutTelaHorizontal(),
                  ),
          ],
        ),
      ),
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
                child: GestureDetector(
                  onTap: () => Get.toNamed('/performancecelula'),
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
              ),
              Expanded(
                flex: 4,
                child: Container(
                  margin: EdgeInsets.all(50.0),
                  padding: EdgeInsets.all(20.0),
                  decoration: boxDecorationBordaSombra(),
                  child: GestureDetector(
                    onTap: () => Get.toNamed('/performancecelula'),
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

  //
  //
  //
  Widget appBarPersonalizado(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Globais.corAppBar,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // cor e opacidade da sombra
            offset: const Offset(0, 4), // deslocamento: 0 no eixo X, 4 no eixo Y (sombra pra baixo)
            blurRadius: 3, // suaviza a sombra
            spreadRadius: 0, // controla o quanto a sombra se espalha
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 35.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 15),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
            ),
            SizedBox(width: 5),
            TextoSimples(
              texto: 't_112'.tr,
              tamanho: 18,
              cor: Colors.white, //
            ),
            Expanded(child: SizedBox(width: 5)),
            IconButton(
              onPressed: () {
                Get.find<ControllerPerformance>().buscarValoresPerformance();
              },
              icon: Icon(Icons.refresh, size: 25, color: Colors.white),
            ),
            SizedBox(width: 5),
          ],
        ),
      ), //
    );
  }
}
