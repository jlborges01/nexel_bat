// Dart
//
// Barra superior com comandos utilizados na tela de chamado.
// Cada botão possui ícone, label (com tradução via GetX) e ação placeholder (print).
// Mantive a estrutura original e os estilos já aplicados no código.

// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_status_chamado.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';

// Retorna um widget contendo uma linha de botões com espaçamento uniforme.
// A altura global do container é controlada pelo SizedBox externo.
Widget barraSuperiorComandos(BuildContext context) {
  return SizedBox(
    height: 100, // Define a altura fixa da barra superior
    child: Wrap(
      //mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Espaça os botões igualmente
      children: [
        //
        // Botão 1: Iniciar chamado
        SizedBox(
          width: 170,
          child: customElevatedButton(
            funcao: () async {
              print('iniciar chamado');
              String resposta = await postAtualizarStatusChamado(
                inComentario: '',
                inStatus: 'working',
              );

              if (resposta == 'erro' || resposta == 'falha') {
                awesomeWarning(context, 't_180'.tr);
              } else {
                awesomeWarning(context, 't_181'.tr);
              }
            },
            texto: 't_168'.tr,
            icone: Icon(Icons.play_arrow),
          ),
        ),
        SizedBox(width: 10),

        // Botão 2: Parar chamado
        SizedBox(
          width: 170,
          child: customElevatedButton(
            funcao: () {
              print('parar chamado');
              postAtualizarStatusChamado(inComentario: '', inStatus: 'resolved');
            },
            texto: 't_169'.tr,
            icone: Icon(Icons.stop),
          ),
        ),
        SizedBox(width: 10),

        // Botão 3: Deletar chamado
        SizedBox(
          width: 170,
          child: customElevatedButton(
            funcao: () {
              print('excluir chamado');
              postAtualizarStatusChamado(inComentario: '', inStatus: 'excluded');
            },
            texto: 't_170'.tr,
            icone: Icon(Icons.delete_forever),
          ),
        ),
        SizedBox(width: 10),

        // Botão 4: encaminhar para outra pessoa
        SizedBox(
          width: 170,
          child: customElevatedButton(
            funcao: () {
              print('encaminhar chamado');
              //postAtualizarStatusChamado(inComentario: '', inStatus: 'forwarded');
              Get.find<ControllerChamado>().buscarListaUsuariosRedirecionar(context: context);
            },
            texto: 't_171'.tr,
            icone: Icon(Icons.send_rounded),
          ),
        ),
      ],
    ),
  );
}
