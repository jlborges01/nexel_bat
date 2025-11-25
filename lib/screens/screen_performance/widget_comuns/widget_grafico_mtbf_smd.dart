


import 'package:flutter/material.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

Widget graficoMtbfSmd() {

  return SfRadialGauge(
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
  );

}