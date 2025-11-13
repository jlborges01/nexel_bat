//
//
//
import 'package:flutter/material.dart';

//
//
//-------------------------------

Widget barraLateralColorida(String statusChamado) {
  //
  Color corBarraLateral = Colors.amber;
  //
  switch (statusChamado) {
    case 'canceled':
      corBarraLateral = const Color.fromARGB(255, 189, 189, 189);
      break;
    case 'canceled_user':
      corBarraLateral = const Color.fromARGB(255, 189, 189, 189);
      break;
    case 'not_answered':
      corBarraLateral = const Color.fromARGB(255, 240, 96, 13);
      break;
    case 'created':
      corBarraLateral = const Color.fromARGB(255, 10, 104, 1);
      break;
    case 'accepted':
      corBarraLateral = const Color.fromARGB(255, 61, 150, 233);
      break;
    case 'working':
      corBarraLateral = const Color.fromARGB(255, 28, 245, 9);
      break;
    case 'resolved':
      corBarraLateral = const Color.fromARGB(255, 8, 11, 230);
      break;
    default:
      corBarraLateral = Colors.amber;
  }

  //
  return ClipRRect(
    borderRadius: BorderRadius.only(topLeft: Radius.circular(6), bottomLeft: Radius.circular(6)),
    child: Container(width: 15, color: corBarraLateral),
  );
  //
}
