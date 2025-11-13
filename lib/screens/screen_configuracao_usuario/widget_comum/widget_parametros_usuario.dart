//
//
//
//-----------------------------------------------------
import 'package:flutter/material.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_cabecalho_usuario_selecionado.dart';

//
//
//
//-----------------------------------------------------
Widget parametrosUsuario(BuildContext context) {
  return Center(
    child: ListView(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(2, 3),
              ),
            ],
          ),

          margin: EdgeInsets.only(top: 30.0, left: 50.0, right: 50.0),
          padding: EdgeInsets.only(left: 10.0, right: 10.0, bottom: 10.0),
          //color: Colors.white,
          child: cabecalhoUsuarioSelecionado(context),
        ),
        //
      ],
    ),
  );
}
