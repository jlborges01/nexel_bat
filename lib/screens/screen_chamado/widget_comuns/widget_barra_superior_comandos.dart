// Dart
//
// Barra superior com comandos utilizados na tela de chamado.
// Cada botão possui ícone, label (com tradução via GetX) e ação placeholder (print).
// Mantive a estrutura original e os estilos já aplicados no código.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';

// Retorna um widget contendo uma linha de botões com espaçamento uniforme.
// A altura global do container é controlada pelo SizedBox externo.
Widget barraSuperiorComandos() {
  return SizedBox(
    height: 100, // Define a altura fixa da barra superior
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Espaça os botões igualmente
      children: [
        //
        // Botão 1: Iniciar chamado
        SizedBox(
          width: 150,
          child: customElevatedButton(
            funcao: () {
              print('iniciar chamado');
            },
            texto: 't_168'.tr,
            icone: Icon(Icons.play_arrow),
          ),
        ),

        // Botão 2: Parar chamado
        SizedBox(
          width: 150,
          child: customElevatedButton(
            funcao: () {
              print('parar chamado');
            },
            texto: 't_169'.tr,
            icone: Icon(Icons.stop),
          ),
        ),

        // Botão 3: Deletar chamado
        SizedBox(
          width: 150,
          child: customElevatedButton(
            funcao: () {
              print('excluir chamado');
            },
            texto: 't_170'.tr,
            icone: Icon(Icons.delete_forever),
          ),
        ),

        // Botão 4: encaminhar para outra pessoa
        SizedBox(
          width: 150,
          child: customElevatedButton(
            funcao: () {
              print('encaminhar chamado');
            },
            texto: 't_171'.tr,
            icone: Icon(Icons.send_rounded),
          ),
        ),
      ],
    ),
  );
}
