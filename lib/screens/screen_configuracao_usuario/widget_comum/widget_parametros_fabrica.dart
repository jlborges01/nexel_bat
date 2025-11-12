



//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_alterar_status_usuario.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_parametros_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_configurar_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';



Widget parametrosFabrica() {
  return GetBuilder<ControllerConfigurarUsuario>(
    builder: (ctl) => ExpansionTile(
      title: Text('t_047'.tr), // fabrica
      leading: Icon(Icons.factory),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            children: ctl.listaParametrosFabrica.map((fabrica) {
              return Row(
                children: [
                  Expanded(child: Text(fabrica.desParametro)),
                  Checkbox(
                    value: fabrica.valValor,
                    onChanged: (bool? novoValor) async {
                      fabrica.valValor = novoValor ?? false;
                      await atualizarParametrosUsuario(
                        codRecordUser: ctl.codRecordUser,
                        codRecordParametro: fabrica.codRecordParametro,
                        indSelecao: fabrica.valValor,
                      );
                      ctl.update();
                    },
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    ),
  );
}
