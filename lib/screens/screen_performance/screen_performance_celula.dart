//
//
//
//-----------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/widget_comuns/widget_aguarde_gerando_lista.dart';
import 'package:nexel/screens/screen_performance/controller/controller_performance.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//
//-----------------------------------
class ScreenPerformanceCelula extends StatelessWidget {
  const ScreenPerformanceCelula({super.key});

  //
  //
  //
  //-----------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Globais.corBackgroundScaffold,
      body: Column(
        children: [
          appBarPersonalizado(context),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
              width: MediaQuery.of(context).size.width < 880
                  ? MediaQuery.of(context).size.width * 0.9
                  : MediaQuery.of(context).size.width * 0.5,
              child: GetBuilder<ControllerPerformance>(
                id: 'graficoCelula',
                builder: (ctl) => ctl.carregandoValoresCelula
                    ? aguardeCarregandoEstrutura()
                    : ListView.separated(
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 20); // ou SizedBox(height: 20)
                        },
                        itemCount: ctl.listaDadosCelula.length,
                        itemBuilder: (context, index) {
                          final celula = ctl.listaDadosCelula[index];
                          return Card(
                            elevation: 3,
                            color: Colors.white,
                            child: Container(
                              padding: EdgeInsets.only(top: 10.0, left: 10.0, right: 10.0),
                              height: 150,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 130,
                                          alignment: Alignment.centerLeft,
                                          child: TextoSimples(
                                            texto: celula.valCelula!,
                                            tamanho: 18,
                                            bold: true,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 350,
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                TextoSimples(texto: 'OEE', tamanho: 14),
                                                Expanded(child: SizedBox(width: 1)),
                                                SizedBox(
                                                  width: 100,
                                                  child: TextoSimples(
                                                    texto: '${celula.valResultadoOEE!} %',
                                                    tamanho: 14,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                  child: TextoSimples(
                                                    texto: '${celula.valProducaoTotal!} mil',
                                                    tamanho: 14,
                                                  ),
                                                ),
                                                Icon(Icons.check_circle, color: Colors.green),
                                              ],
                                            ),
                                            SizedBox(height: 30),
                                            Row(
                                              children: [
                                                TextoSimples(texto: 'MTBF', tamanho: 14),
                                                Expanded(child: SizedBox(width: 1)),
                                                SizedBox(
                                                  width: 100,
                                                  child: TextoSimples(
                                                    texto: '${celula.valResultadoMTBF!} min',
                                                    tamanho: 14,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                  child: TextoSimples(
                                                    texto: '${celula.valQtdParadas!} stops',
                                                    tamanho: 14,
                                                  ),
                                                ),
                                                Icon(Icons.highlight_off, color: Colors.red),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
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
              texto: 't_113'.tr,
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
