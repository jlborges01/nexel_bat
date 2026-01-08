//
//
//----------------------------------------------------------
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_dialog_aguarde.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';
import 'package:nexel/widget_comum/widget_texto_simples.dart';

//
//
//----------------------------------------------------------
void popupConfigurarAtendimento(BuildContext context) {
  //
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(5),
      child: Container(
        width:
        MediaQuery.of(context).size.width *
            (MediaQuery.of(context).size.width < 400 ? 0.95 : 0.6),
        height: 400,
        margin: EdgeInsets.all(20),
        child: StatefulBuilder(
          builder: (context, setState) {
            return GetBuilder<ControllerCadastroUsuario>(
              id: 'parametroAtendimento',
              builder: (ctl) => Column(
                children: [
                  TextoSimples(texto: 't_172'.tr, tamanho: 14, bold: true),
                  Divider(height: 1),
                  SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: ctl.listaParametrosAtendimento.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final atendimento = ctl.listaParametrosAtendimento[index];
                        return Row(
                          children: [
                            SizedBox(
                              width: 40,
                              child: Checkbox(
                                value: atendimento.valValor,
                                onChanged: (valorNovo) {
                                  atendimento.valValor = valorNovo!;
                                  ctl.update(['parametroAtendimento']);
                                },
                              ),
                            ),
                            Expanded(
                              child: TextoSimples(texto: atendimento.desParametro, tamanho: 16), //
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Divider(height: 1),
                  SizedBox(height: 10),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //
                      customElevatedButton(
                        funcao: () {
                          Get.back();
                        },
                        texto: 't_009'.tr,
                      ),
                      //

                      customElevatedButton(
                        funcao: () async {
                          mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_173'.tr);
                          await ctl.atualizarParametroAtendimento();
                          await awesomeWarning(context, 't_174'.tr);
                          Get.back();
                          Get.back();
                        },
                        texto: 't_008'.tr,
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    ),
  );
}
