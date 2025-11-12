//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/post/post_alterar_status_usuario.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_parametros_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_configurar_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_parametros_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenParametrosUsuario extends StatefulWidget {
  const ScreenParametrosUsuario({super.key});

  @override
  State<ScreenParametrosUsuario> createState() => _ScreenParametrosUsuarioState();
}

//
//
//
class _ScreenParametrosUsuarioState extends State<ScreenParametrosUsuario> {
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextoSimples(texto: 't_046'.tr, tamanho: 18, cor: Colors.white),
        backgroundColor: Globais.corAppBar,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: parametrosUsuario(),
      ),
    );
  }





  //
}
