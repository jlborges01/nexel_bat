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
Widget parametrosSolucionadores() {
  return GetBuilder<ControllerCadastroUsuario>(
    builder: (ctl) => ExpansionTile(
      title: Text('t_077'.tr),
      leading: Icon(Icons.group, color: Colors.black87),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            children: ctl.listaParametrosSolucionadores.map((solucionador) {
              return Row(
                children: [
                  Expanded(child: Text(solucionador.desParametro)),
                  Checkbox(
                    value: solucionador.valValor,
                    onChanged: (bool? novoValor) async {
                      solucionador.valValor = novoValor ?? false;
                      await atualizarParametrosUsuario(
                        codRecordUser: ctl.usuarioSelecionadoCodRecord,
                        codRecordParametro: solucionador.codRecordParametro,
                        indSelecao: solucionador.valValor,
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
