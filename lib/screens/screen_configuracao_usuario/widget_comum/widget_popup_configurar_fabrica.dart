//
//
//----------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/awesome_warning.dart';
import 'package:nexel/widget_comum/dialog_aguarde.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//----------------------------------------------------------
void popupConfigurarFabrica(BuildContext context) {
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
            (MediaQuery.of(context).size.width < 400 ? 0.9 : 0.5),
        height: 400,
        margin: EdgeInsets.all(20),
        child: StatefulBuilder(
          builder: (context, setState) {
            return GetBuilder<ControllerListaUsuario>(
              id: 'parametroFabrica',
              builder: (ctl) => Column(
                children: [
                  TextoSimples(texto: 'configurar fábrica', tamanho: 14, bold: true),
                  Divider(height: 1),
                  SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: ctl.listaParametrosFabrica.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final fabrica = ctl.listaParametrosFabrica[index];
                        return Row(
                          children: [
                            SizedBox(width: 80, child: Checkbox(value: fabrica.valValor, onChanged: (valorNovo){
                              fabrica.valValor = valorNovo!;
                              ctl.update(['parametroFabrica']);
                            })),
                            Expanded(
                              child: TextoSimples(texto: fabrica.desParametro, tamanho: 16), //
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
                      ElevatedButton(
                        onPressed: () {
                          Get.back();
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                          ),
                          backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
                          foregroundColor: MaterialStateProperty.all(Colors.white),
                        ),
                        child: Text('t_009'.tr, style: TextStyle(fontSize: 16)),
                      ),
                      ElevatedButton(
                        onPressed: () async {

                          //
                          mostrarDialogAguardePersonalizado(context, 't_030'.tr, 'salvando fábricas');

                          await ctl.atualizarParametroFabrica();

                          // ignore: use_build_context_synchronously
                          await awesomeWarning(context, 'parâmetros fábrica salvos com sucesso');

                          Get.back();
                        },
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                          ),
                          backgroundColor: MaterialStateProperty.all(Globais.corAppBar),
                          foregroundColor: MaterialStateProperty.all(Colors.white),
                        ),
                        child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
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
