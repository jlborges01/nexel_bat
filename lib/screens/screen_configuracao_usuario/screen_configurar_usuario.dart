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
        child: Center(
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
        ),
      ),
    );
  }

  //
  //
  //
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

  //
  //
  //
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

  //
  //
  //
  Widget parametrosMenu() {
    return GetBuilder<ControllerConfigurarUsuario>(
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

  //
  //
  //
  ExpansionTile parametrosGerais() {
    return ExpansionTile(
      title: Text('t_049'.tr),
      leading: Icon(Icons.build),
      children: <Widget>[
        ListTile(title: Text('Item 1')),
        ListTile(title: Text('Item 2')),
      ],
    );
  }

  //
  //
  //
  Widget parametrosSolucionadores() {
    return GetBuilder<ControllerConfigurarUsuario>(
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
                          codRecordUser: ctl.codRecordUser,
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

  //
}
