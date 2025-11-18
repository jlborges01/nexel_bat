


//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_parametros_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';


//
//
//
Widget parametrosMenu() {
  return GetBuilder<ControllerCadastroUsuario>(
    builder: (ctl) => ExpansionTile(
      title: Text('t_048'.tr),
      leading: Icon(Icons.menu),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            children: ctl.listaParametrosMenu.map((fabrica) {
              return Row(
                children: [
                  Expanded(child: Text(fabrica.desParametro)),
                  Checkbox(
                    value: fabrica.valValor,
                    onChanged: (bool? novoValor) async {
                      fabrica.valValor = novoValor ?? false;
                      await atualizarParametrosUsuario(
                        codRecordUser: ctl.usuarioSelecionadoCodRecord,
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
