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
            height: 220,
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
                  pointers: <GaugePointer>[NeedlePointer(value: 72.1)],
                  annotations: <GaugeAnnotation>[
                    GaugeAnnotation(
                      widget: Column(
                        children: [
                          Text('73.1', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                          Text('sp: 73.0', style: TextStyle(fontSize: 20)),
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
          Divider(height: 2),
          SizedBox(height: 20),
          Center(child: TextoSimples(texto: 'MTBF SMD', tamanho: 28, bold: true)),
          SizedBox(
            height: 220,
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
                  pointers: <GaugePointer>[NeedlePointer(value: 55.2)],
                  annotations: <GaugeAnnotation>[
                    GaugeAnnotation(
                      widget: Column(
                        children: [
                          Text('55.2', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                          Text('sp: 73.0', style: TextStyle(fontSize: 20)),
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
          Divider(height: 2),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextoSimples(texto: 'scheduleTime: 750 minutos', tamanho: 14),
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
