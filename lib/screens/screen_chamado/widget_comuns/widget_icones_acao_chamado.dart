//
//
//
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/get/get_buscar_lista_arquivos_anexados_chamado.dart';
import 'package:nexel/models/model_chamado.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_dialog_aguarde.dart';
import 'package:get/get.dart';

//
//
//--------------------------------------

Widget iconeAcaoChamado(BuildContext context, String status, EstruturaChamado chamado) {
  return Column(
    children: [
      SizedBox(
        height: 30,
        child: IconButton(
          onPressed: () async {
            mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_053'.tr);
            Globais.chamadoSelecionadoParaConsulta = chamado;
            await buscarListaArquivosAnexadosChamado();
            Get.back();
            Get.toNamed('/consultachamado');
          },
          icon: Icon(Icons.visibility, size: 25),
        ),
      ),
      SizedBox(
        height: 35,
        child: IconButton(
          onPressed: () {},
          //icon: Icon(Icons.play_arrow_rounded, size: 30),
          icon: Icon(
            Icons.stop,
            size: 30,
            color: status.contains('canceled') || status.contains('resolved')
                ? Colors.black12
                : Colors.black,
          ),
        ),
      ),
      SizedBox(
        height: 35,
        child: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.send_rounded,
            size: 25,
            color:
                status.contains('canceled') ||
                    status.contains('resolved') ||
                    status.contains('working')
                ? Colors.black12
                : Colors.black,
          ),
        ),
      ),
    ],
  );
}
