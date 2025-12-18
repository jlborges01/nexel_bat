//
//
//
//-----------------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_cabecalho_usuario_selecionado.dart';
import 'package:nexel/widget_comum/widget_boxdecoration_borda_sombra.dart';

//
//
//
//-----------------------------------------------------
Widget parametrosUsuario(BuildContext context) {
  return Center(
    child: ListView(
      children: [
        Container(
          decoration: MediaQuery.of(context).size.width < 400 ? null : boxDecorationBordaSombra(),
          margin: EdgeInsets.only(top: 30.0, left: 20.0, right: 20.0),
          padding: EdgeInsets.only(left: 10.0, right: 10.0, bottom: 10.0),
          //color: Colors.white,
          child: cabecalhoUsuarioSelecionado(context),
        ),
        //
      ],
    ),
  );
}
