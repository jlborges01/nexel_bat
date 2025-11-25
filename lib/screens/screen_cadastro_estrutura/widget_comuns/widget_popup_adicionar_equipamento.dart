//
//
//-----------------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/controller/controller_cadastro_estrutura.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';

import '../../../widget_comum/widget_entrada_dados_simples.dart';
import '../../../widget_comum/widget_texto_simples.dart';

//
//
//-----------------------------------------------------------------
void popupAdicionarEquipamento(BuildContext context) {
  //
  Get.find<ControllerEstrutura>().insertDescricaoEquipamento.text = '';

  //
  void funcaoBotao(String descricaoEquipamento) async {
    if (descricaoEquipamento == '') {
      await awesomeWarning(context, 't_012'.tr);
      return;
    }
    String resposta = await Get.find<ControllerEstrutura>().adicionarEquipamento();

    if (resposta == 'erro') {
      // ignore: use_build_context_synchronously
      await awesomeWarning(context, 'erro ao adicionar novo Equipamento');
    } else {
      // ignore: use_build_context_synchronously
      await awesomeWarning(context, 'sucesso');
      await Get.find<ControllerEstrutura>().carregarListaEquipamento();
      Get.back();
    }
  }

  //
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.all(15),
      child: SizedBox(
        width:
        MediaQuery.of(context).size.width *
            (MediaQuery.of(context).size.width < 400 ? 0.9 : 0.5),
        height: 320,
        child: GetBuilder<ControllerEstrutura>(
          builder: (ctl) => Column(
            children: [
              SizedBox(height: 10),
              TextoSimples(texto: 't_151'.tr, tamanho: 16),
              SizedBox(height: 20, child: Divider(height: 1)),
              Container(
                margin: EdgeInsets.all(25.0),
                padding: EdgeInsets.all(25.0),
                child: EntradaDadosSimples(controllerServidor: ctl.insertDescricaoEquipamento),
              ),
              SizedBox(height: 20, child: Divider(height: 1)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  customElevatedButton(
                    funcao: () {
                      Get.back();
                    },
                    texto: 't_009'.tr,
                  ),
                  customElevatedButton(
                    funcao: () =>
                        funcaoBotao(ctl.insertDescricaoEquipamento.text),
                    texto: 't_008'.tr,
                  ),
                ],
              ),
            ],
          ),
        ),
      ), //
    ),
  );
}
