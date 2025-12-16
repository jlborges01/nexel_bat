

//
//
//-------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';

//
//
//-------------------------------------------------------
void dialogChamadoAceito(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setStateDialog) {
          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                color: Colors.white,
                height: 400,
                child: ListView(
                  children: [
                    //
                    TextoSimples(texto: 't_083'.tr, tamanho: 20),

                    //
                    SizedBox(height: 20),

                    //
                    TextoSimples(texto: 't_084'.tr, tamanho: 16),

                    //
                    SizedBox(height: 12),

                    //
                    botaoRetornar(),
                    //
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );

}



//
//
//
Widget textoContadorDecrescente() {
  //
  return TextField(
    controller: Get.find<ControllerChamado>().comentarioChamadoNaoAceitoController,
    keyboardType: TextInputType.multiline,
    maxLines: 5,
    minLines: 5,
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      labelText: 't_072'.tr,
      labelStyle: TextStyle(fontSize: 13),
    ),
  );
  //
}

//
//
//
Widget botaoRetornar() {
  //
  return customElevatedButton(
    funcao: () async {
      Get.offNamed('/home');
    },
    texto: 't_008'.tr,
  );
  //
}

