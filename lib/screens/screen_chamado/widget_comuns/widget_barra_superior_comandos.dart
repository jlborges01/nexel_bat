//
//
//---------------------------------------------
import 'package:flutter/material.dart';

//
//
//---------------------------------------------
Widget barraSuperiorComandos() {
  return SizedBox(
    height: 100, //
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          width: 150,
          child: ElevatedButton.icon(
            onPressed: () {
              print('iniciar chamado');
            },
            icon: const Icon(Icons.play_arrow),
            label: Text('Iniciar'),
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
              ),
              backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
              foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
        SizedBox(
          width: 150,
          child: ElevatedButton.icon(
            onPressed: () {
              print('parar');
            },
            icon: const Icon(Icons.stop),
            label: Text('Parar'),
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
              ),
              backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
              foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
        SizedBox(
          width: 150,
          child: ElevatedButton.icon(
            onPressed: () {
              print('iniciar chamado');
            },
            icon: const Icon(Icons.delete),
            label: Text('Excluir'),
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
              ),
              backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
              foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
        SizedBox(
          width: 150,
          child: ElevatedButton.icon(
            onPressed: () {
              print('iniciar chamado');
            },
            icon: const Icon(Icons.send_rounded),
            label: Text('Encaminhar'),
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
              ),
              backgroundColor: WidgetStateProperty.all(const Color(0xFF0062C3)),
              foregroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
      ],
    ),
  );
}
