//
//
//
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/models/model_parametros.dart';
import 'package:nexel/screens/screen_configuracao_usuario/methods/screen_usuarios_methods.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
List<ParametrosModel> listaParametros = [];
List<ParametrosModel> listaParametrosFabrica = [];
List<ParametrosModel> listaParametrosMenu = [];
List<ParametrosModel> listaParametrosSolucionadores = [];

bool usuarioAtivo = false;

final String codRecordUser = '';
final String nomeUsuario = '';
final String emailUsuario = '';

//
//
//
class ScreenParametrosUsuario extends StatefulWidget {
  const ScreenParametrosUsuario({
    super.key,
    required codRecordUser,
    required nomeUsuario,
    required emailUsuario,
  });

  @override
  State<ScreenParametrosUsuario> createState() =>
      _ScreenParametrosUsuarioState();
}

//
//
//
class _ScreenParametrosUsuarioState extends State<ScreenParametrosUsuario> {
  //
  //
  @override
  void initState() {
    //
    super.initState();

    inicializarDados();
  }

  void inicializarDados() async {
    await buscaStatusUsuario();

    await buscaListaParametros();

    Globais.alterouStatusUsuario = false;

    setState(() {
      listaParametros;
      listaParametrosFabrica;
      listaParametrosSolucionadores;
    });
  }

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextoSimples(texto: 't_046'.tr, tamanho: 18, cor: Colors.white),
        backgroundColor: const Color(0xFF0062C3),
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
  Column dadosUsuario() {
    return Column(
      children: [
        //
        SizedBox(height: 20),
        // nome
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(
                width: 75,
                child: TextoSimples(texto: 't_050'.tr, tamanho: 12),
              ),
              TextoSimples(texto: nomeUsuario, tamanho: 16, bold: true),
            ],
          ),
        ),
        // email
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(
                width: 75,
                child: TextoSimples(texto: 't_051'.tr, tamanho: 12),
              ),
              SizedBox(
                child: TextoSimples(
                  texto: emailUsuario,
                  tamanho: 16,
                  bold: true,
                ),
              ),
            ],
          ),
        ),
        // active
        SizedBox(
          height: 30,
          child: Row(
            children: [
              SizedBox(
                width: 60,
                child: TextoSimples(texto: 't_052'.tr, tamanho: 12),
              ),
              Checkbox(
                value: usuarioAtivo,
                onChanged: (bool? novoValor) {
                  setState(() {
                    usuarioAtivo = novoValor ?? false;
                    alterarStatusUsuario(codRecordUser, usuarioAtivo);
                    Globais.alterouStatusUsuario = true;
                  });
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
              SizedBox(
                width: 72,
                child: TextoSimples(texto: 't_002'.tr, tamanho: 12),
              ),
              SizedBox(child: Icon(Icons.settings)),
            ],
          ),
        ),
      ],
    );
  }

  //
  //
  //
  ExpansionTile parametrosFabrica() {
    return ExpansionTile(
      title: Text('t_047'.tr), // fabrica
      leading: Icon(Icons.factory),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            children: listaParametrosFabrica.map((fabrica) {
              return Row(
                children: [
                  Expanded(child: Text(fabrica.desParametro)),
                  Checkbox(
                    value: fabrica.valValor,
                    onChanged: (bool? novoValor) {
                      setState(() {
                        fabrica.valValor = novoValor ?? false;
                        atualizarParametrosUsuario(
                          codRecordUser,
                          fabrica.codRecordParametro,
                          fabrica.valValor,
                        );
                      });
                    },
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  //
  //
  //
  ExpansionTile parametrosMenu() {
    return ExpansionTile(
      title: Text('t_048'.tr),
      leading: Icon(Icons.menu),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            children: listaParametrosMenu.map((fabrica) {
              return Row(
                children: [
                  Expanded(child: Text(fabrica.desParametro)),
                  Checkbox(
                    value: fabrica.valValor,
                    onChanged: (bool? novoValor) {
                      setState(() {
                        fabrica.valValor = novoValor ?? false;
                        atualizarParametrosUsuario(
                          codRecordUser,
                          fabrica.codRecordParametro,
                          fabrica.valValor,
                        );
                      });
                    },
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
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
  ExpansionTile parametrosSolucionadores() {
    return ExpansionTile(
      title: Text('t_077'.tr),
      leading: Icon(Icons.group, color: Colors.black87),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20.0),
          child: Column(
            children: listaParametrosSolucionadores.map((solucionador) {
              return Row(
                children: [
                  Expanded(child: Text(solucionador.desParametro)),
                  Checkbox(
                    value: solucionador.valValor,
                    onChanged: (bool? novoValor) {
                      setState(() {
                        solucionador.valValor = novoValor ?? false;
                        atualizarParametrosUsuario(
                          codRecordUser,
                          solucionador.codRecordParametro,
                          solucionador.valValor,
                        );
                      });
                    },
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  //
}
