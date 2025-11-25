


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_performance/controller/controller_performance.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

Widget graficoMtbfSmd() {

  return GetBuilder<ControllerPerformance>(
    builder: (ctl) => SfRadialGauge(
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
              value: ctl.smdValorMtbf, // posicao do ponteiro
              enableAnimation: true, // torna o ponteiro animado
              animationDuration: 1500, // tempo de animação
            ),
          ],
          annotations: <GaugeAnnotation>[
            GaugeAnnotation(
              widget: Column(
                children: [
                  Text('${ctl.smdValorMtbf}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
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
  );

}