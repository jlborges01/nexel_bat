//
//
//
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_parametros.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
List<ParametrosModel> listaParametros = [];
List<ParametrosModel> listaParametrosFabrica = [];
List<ParametrosModel> listaParametrosMenu = [];
List<ParametrosModel> listaParametrosSolucionadores = [];

bool usuarioAtivo = false;

//
//
//
class ScreenParametrosUsuario extends StatefulWidget {
  //
  final String codRecordUser;
  final String nomeUsuario;
  final String emailUsuario;

  const ScreenParametrosUsuario({
    super.key,
    required this.codRecordUser,
    required this.nomeUsuario,
    required this.emailUsuario,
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

    buscaStatusUsuario();

    buscaListaParametros();

    Globais.alterouStatusUsuario = false;
  }

  //
  //
  //
  void buscaStatusUsuario() async {
    //
    try {
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordUserAlterar": widget.codRecordUser,
      };

      //
      // monta a url
      String url = '/nexel/usuario/statususuario';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(
        bodySend,
        url,
        usuario.token ?? '',
      );

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }

      setState(() {
        usuarioAtivo = respostaServidor == '1';
      });
      //
    } catch (e) {
      print('erro: $e');
    }
  }

  //
  //
  //
  void buscaListaParametros() async {
    try {
      //
      listaParametros.clear();
      listaParametrosFabrica.clear();
      listaParametrosMenu.clear();
      listaParametrosSolucionadores.clear();

      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordUserAlterar": widget.codRecordUser,
      };

      //
      // monta a url
      String url = '/nexel/usuario/listaparametros';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(
        bodySend,
        url,
        usuario.token ?? '',
      );

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }

      //
      List<dynamic> jsonParametros = json.decode(respostaServidor);

      for (int x = 0; x < jsonParametros.length; x++) {
        //
        ParametrosModel parametro = ParametrosModel();
        parametro.codRecordParametro =
            jsonParametros[x]['cod_record_parametro'];
        parametro.valGrupo = jsonParametros[x]['val_grupo'];
        parametro.desParametro = jsonParametros[x]['des_parametro'];
        parametro.valValor = jsonParametros[x]['val_valor'] == '1'
            ? true
            : false;
        listaParametros.add(parametro);

        if (jsonParametros[x]['val_grupo'] == 'fabrica') {
          ParametrosModel fabrica = ParametrosModel();
          fabrica.codRecordParametro =
              jsonParametros[x]['cod_record_parametro'];
          fabrica.desParametro = jsonParametros[x]['des_parametro'];
          fabrica.valValor = jsonParametros[x]['val_valor'] == '1'
              ? true
              : false;
          listaParametrosFabrica.add(fabrica);
        }

        if (jsonParametros[x]['val_grupo'] == 'menu') {
          ParametrosModel menu = ParametrosModel();
          menu.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          menu.desParametro = jsonParametros[x]['des_parametro'];
          menu.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosMenu.add(menu);
        }

        if (jsonParametros[x]['val_grupo'] == 'solucionadores') {
          ParametrosModel menu = ParametrosModel();
          menu.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          menu.desParametro = jsonParametros[x]['des_parametro'];
          menu.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosSolucionadores.add(menu);
        }

        //
      }

      setState(() {
        listaParametros;
        listaParametrosFabrica;
        listaParametrosSolucionadores;
      });
      //
    } catch (e) {
      print('erro buscaListaParametros, erro: $e');
    }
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
              TextoSimples(texto: widget.nomeUsuario, tamanho: 16, bold: true),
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
                  texto: widget.emailUsuario,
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
                    alterarStatusUsuario(widget.codRecordUser, usuarioAtivo);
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
                          widget.codRecordUser,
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
                          widget.codRecordUser,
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
                          widget.codRecordUser,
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
  //
  //
  void alterarStatusUsuario(String codRecordUser, bool usuarioAtivo) async {
    //
    try {
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordUserAlterar": codRecordUser,
        "novoValor": usuarioAtivo ? "1" : "0",
      };

      //
      // monta a url
      String url = '/nexel/usuario/alterarstatususuario';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiPost(
        bodySend,
        url,
        usuario.token ?? '',
      );

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }
      //
    } catch (e) {
      print('erro: $e');
    }
    //
  }

  //
  //
  //
  void atualizarParametrosUsuario(
    String codRecordUser,
    String codRecordParametro,
    bool indSelecao,
  ) async {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
      "codRecordUserAlterar": codRecordUser,
      "codRecordParametro": codRecordParametro,
      "novoValor": indSelecao ? "1" : "0",
    };

    //
    // monta a url
    String url = '/nexel/usuario/alterarparametrosusuario';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(
      bodySend,
      url,
      usuario.token ?? '',
    );

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return;
    }
    //
  }

  //
}
