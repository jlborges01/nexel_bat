



import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_dados_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_parametros_fabrica.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_parametros_gerais.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_parametros_menu.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_parametros_solucionadores.dart';

Widget parametrosUsuario(){
  return Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Column(
        children: [
          //
          // dados do usuario
          dadosUsuario(),
          //
          SizedBox(height: 20),
          //
          Expanded(
            child: ListView(
              children: [
                //
                // parametros fabrica
                parametrosFabrica(),
                //
                // parametros menu
                parametrosMenu(),
                //
                //
                parametrosGerais(),
                //
                //
                parametrosSolucionadores(),
                //
              ],
            ),
          ),
        ],
      ),
    ),
  );
}