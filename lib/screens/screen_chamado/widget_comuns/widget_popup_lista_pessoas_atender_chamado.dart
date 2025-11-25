//
//
//-------------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_chamado/controller/controller_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_barra_pesquisa_usuario_associar_chamado.dart';
import 'package:nexel/screens/screen_chamado/widget_comuns/widget_lista_pessoas_associar_chamado.dart';
import 'package:get/get.dart';
import 'package:nexel/widget_comum/widget_custom_elevated_button.dart';

import '../../../widget_comum/widget_texto_simples.dart';

//
//
//-------------------------------------------------------------
void popupListaPessoasAtenderChamado(BuildContext context) {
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
        child: GetBuilder<ControllerChamado>(
          id: 'listaPessoasAssociarChamado',
          builder: (ctl) => ctl.aguardeCarregandoListaUsuarios
              ? aguardeCarregandoListaUsuarios()
              : SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 10),
                      TextoSimples(texto: 't_076'.tr, tamanho: 16), //
                      SizedBox(height: 10),
                      Divider(height: 1),
                      SizedBox(height: 10),
                      //
                      barraPesquisa(),
                      //
                      SizedBox(height: 10),
                      //
                      SizedBox(
                        height: 300,
                        child: SingleChildScrollView(
                          child: listaPessoas(), //
                        ),
                      ),
                      //
                      SizedBox(height: 10),
                      Divider(height: 1),
                      SizedBox(height: 10),
                      Row(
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
                        ],
                      ),
                      SizedBox(height: 10),
                    ], //
                  ),
                ),
        ),
      ), //
    ),
  );
}

//
//
//----------------------------------------------
Widget aguardeCarregandoListaUsuarios() {
  return Container(
    margin: EdgeInsets.all(50),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(),
        SizedBox(height: 30),
        TextoSimples(texto: 't_138'.tr, tamanho: 20),
      ],
    ),
  );
}
