


//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_alterar_status_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_configurar_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

Widget dadosUsuario() {
  return GetBuilder<ControllerConfigurarUsuario>(
    init: ControllerConfigurarUsuario(),
    builder: (ctl) => Column(
      children: [
        //
        SizedBox(height: 20),
        // nome
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(width: 75, child: TextoSimples(texto: 't_050'.tr, tamanho: 12)),
              TextoSimples(texto: ctl.nomeUsuario, tamanho: 16, bold: true),
            ],
          ),
        ),
        // email
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(width: 75, child: TextoSimples(texto: 't_051'.tr, tamanho: 12)),
              SizedBox(child: TextoSimples(texto: ctl.emailUsuario, tamanho: 16, bold: true)),
            ],
          ),
        ),
        // active
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(width: 60, child: TextoSimples(texto: 't_052'.tr, tamanho: 12)),
              Checkbox(
                value: ctl.usuarioAtivo,
                onChanged: (bool? novoValor) {
                  ctl.usuarioAtivo = novoValor ?? false;
                  alterarStatusUsuario(ctl.codRecordUser, ctl.usuarioAtivo);
                  ctl.update();
                  Globais.alterouStatusUsuario = true;
                },
              ),
            ],
          ),
        ),
        // password
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(width: 72, child: TextoSimples(texto: 't_002'.tr, tamanho: 12)),
              SizedBox(child: Icon(Icons.settings)),
            ],
          ),
        ),
      ],
    ),
  );
}
