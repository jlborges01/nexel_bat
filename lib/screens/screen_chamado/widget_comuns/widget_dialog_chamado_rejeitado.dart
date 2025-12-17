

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
void dialogChamadoRejeitado(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            color: Colors.white,
            height: 240,
            child: ListView(
              children: [
                //
                Image.asset(
                  "lib/assets/chamado-rejeitado.png",
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                ),

                //
                SizedBox(height: 30),

                //
                Center(child: TextoSimples(texto: 't_083'.tr, tamanho: 18)),

                //
                SizedBox(height: 30),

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
      Get.back();
    },
    texto: 't_008'.tr,
  );
  //
}

