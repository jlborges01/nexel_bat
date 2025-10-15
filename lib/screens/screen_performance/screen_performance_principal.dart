//
//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class ScreenPerformancePrincipal extends StatelessWidget {
  const ScreenPerformancePrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: ListView(
        children: [
          SizedBox(height: 20),
          Center(child: TextoSimples(texto: 'OEE SMD', tamanho: 28, bold: true)),
          SizedBox(
            height: 200,
            child: SfRadialGauge(
              axes: <RadialAxis>[
                RadialAxis(
                  minimum: 0,
                  maximum: 110,
                  ranges: <GaugeRange>[
                    GaugeRange(
                      startValue: 0,
                      endValue: 50,
                      color: Colors.red,
                      startWidth: 10,
                      endWidth: 10,
                    ),
                    GaugeRange(
                      startValue: 50,
                      endValue: 70,
                      color: Colors.orange,
                      startWidth: 10,
                      endWidth: 10,
                    ),
                    GaugeRange(
                      startValue: 70,
                      endValue: 150,
                      color: Colors.green,
                      startWidth: 10,
                      endWidth: 10,
                    ),
                  ],
                  pointers: <GaugePointer>[
                    NeedlePointer(
                      value: 72.1, // posicao do ponteiro
                      enableAnimation: true, // torna o ponteiro animado
                      animationDuration: 2000, // tempo de animação
                    ),
                  ],
                  annotations: <GaugeAnnotation>[
                    GaugeAnnotation(
                      widget: Column(
                        children: [
                          Text('73.1', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                          TextoSimples(texto: '%', tamanho: 14),
                        ],
                      ),
                      angle: 90,
                      positionFactor: 1.4,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 20.0, right: 20.0),
            child: Row(
              children: [
                TextoSimples(texto: 'vol. produzido:', tamanho: 14),
                SizedBox(width: 10),
                TextoSimples(texto: '1.152', tamanho: 20, bold: true),
                SizedBox(width: 10),
                Expanded(child: TextoSimples(texto: 'mil', tamanho: 14)),
                TextoSimples(texto: 'target:', tamanho: 14),
                SizedBox(width: 20),
                TextoSimples(texto: '73.1', tamanho: 20, bold: true),
              ],
            ),
          ),
          Divider(height: 2),
          SizedBox(height: 20),
          Center(child: TextoSimples(texto: 'MTBF SMD', tamanho: 28, bold: true)),
          SizedBox(
            height: 200,
            child: SfRadialGauge(
              axes: <RadialAxis>[
                RadialAxis(
                  minimum: 0,
                  maximum: 110,
                  ranges: <GaugeRange>[
                    GaugeRange(
                      startValue: 0,
                      endValue: 50,
                      color: Colors.red,
                      startWidth: 10,
                      endWidth: 10,
                    ),
                    GaugeRange(
                      startValue: 50,
                      endValue: 70,
                      color: Colors.orange,
                      startWidth: 10,
                      endWidth: 10,
                    ),
                    GaugeRange(
                      startValue: 70,
                      endValue: 150,
                      color: Colors.green,
                      startWidth: 10,
                      endWidth: 10,
                    ),
                  ],
                  pointers: <GaugePointer>[
                    NeedlePointer(
                      value: 55.2, // posicao do ponteiro
                      enableAnimation: true, // torna o ponteiro animado
                      animationDuration: 1500, // tempo de animação
                    ),
                  ],
                  annotations: <GaugeAnnotation>[
                    GaugeAnnotation(
                      widget: Column(
                        children: [
                          Text('55.2', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                          TextoSimples(texto: 'min.', tamanho: 14),
                        ],
                      ),
                      angle: 90,
                      positionFactor: 1.4,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 20.0),
            child: Row(
              children: [
                Expanded(child: Text('')),
                TextoSimples(texto: 'target:', tamanho: 14),
                SizedBox(width: 20),
                TextoSimples(texto: '70.8', tamanho: 20, bold: true),
              ],
            ),
          ),
          Divider(height: 2),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextoSimples(texto: 'scheduleTime: 320 minutos', tamanho: 14),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10.0),
            child: TextoSimples(texto: 'data atualização: 10/15/2025 07:38', tamanho: 14),
          ),
        ],
      ),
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
