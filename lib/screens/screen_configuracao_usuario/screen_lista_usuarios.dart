//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/screens/screen_configuracao_usuario/controller/controller_lista_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_parametros_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:nexel/screens/screen_configuracao_usuario/widget_comum/widget_lista_usuarios.dart';


//
//
//
class ScreenConfiguracaoUsuario extends StatefulWidget {
  const ScreenConfiguracaoUsuario({super.key});

  @override
  State<ScreenConfiguracaoUsuario> createState() => _ScreenConfiguracaoUsuarioState();
}

//
//
//
class _ScreenConfiguracaoUsuarioState extends State<ScreenConfiguracaoUsuario> with RouteAware {
  //
  //
  //
  @override
  void initState() {
    super.initState();
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Globais.corBackgroundScaffold,
      //
      //appBar: appBar(),
      //
      body: Column(
        children: [
          appBarPersonalizado(context),
          //
          MediaQuery.of(context).size.width < 880
              ? listaUsuariosDispositivoVertical()
              : listaUsuariosDispositivoTablet(),
        ],
      ),
    );
  }

  //
  //
  //
  //------------------------------------------
  Widget listaUsuariosDispositivoVertical() {
    return Expanded(child: listaUsuarios());
  }

  //
  //
  //
  //-----------------------
  Widget listaUsuariosDispositivoTablet() {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // lista
          Container(
            height: double.infinity,
            width: 450,
            padding: EdgeInsets.only(left: 15.0, right: 15.0),
            child: listaUsuarios(),
          ),
          // separador
          Container(width: 2, color: Colors.grey),
          // area para alterar dados do usuario
          Expanded(
            child:  parametrosUsuario(context),
          ),
        ],
      ),
    );
  }


  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: Globais.corAppBar,
      title: TextoSimples(
        texto: 't_044'.tr,
        tamanho: 18,
        cor: Colors.white, //
      ),
      iconTheme: IconThemeData(color: Colors.white),
      actions: [
        IconButton(
          onPressed: () async {
            await Get.find<ControllerListaUsuario>().buscaListaCompletaUsuarios();
          },
          icon: Icon(Icons.refresh),
          color: Colors.white,
        ),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            Get.toNamed('/addusuario')?.then((_) async {
              await Get.find<ControllerListaUsuario>().buscaListaCompletaUsuarios();
            });
          },
        ),
      ],
    );
  }



  //
  //
  //
  Widget appBarPersonalizado(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: Globais.corAppBar,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // cor e opacidade da sombra
            offset: const Offset(0, 4), // deslocamento: 0 no eixo X, 4 no eixo Y (sombra pra baixo)
            blurRadius: 3, // suaviza a sombra
            spreadRadius: 0, // controla o quanto a sombra se espalha
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 35.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 15),
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(Icons.arrow_back),
              color: Colors.white,
            ),
            SizedBox(width: 5),
            TextoSimples(
              texto: 't_044'.tr,
              tamanho: 18,
              cor: Colors.white, //
            ),
            Expanded(child: SizedBox(width: 1)),
            IconButton(
              onPressed: () async {
                await Get.find<ControllerListaUsuario>().buscaListaCompletaUsuarios();
              },
              icon: Icon(Icons.refresh),
              color: Colors.white,
            ),
            IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: () {
                Get.toNamed('/addusuario')?.then((_) async {
                  await Get.find<ControllerListaUsuario>().buscaListaCompletaUsuarios();
                });
              },
            ),
            SizedBox(width: 15),
          ],
        ),
      ), //
    );
  }

}
