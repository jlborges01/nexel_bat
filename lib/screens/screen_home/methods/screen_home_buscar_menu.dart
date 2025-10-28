//
//
//
//
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:get/get.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
Future<void> buscaListaMenuUsuario() async {
  //
  try {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/menu';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
      false, //
    );

    if (respostaServidor == 'autenticacao_token') {
      Get.offNamed('/semcomunicacao');
    }

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return;
    }

    //
    List<dynamic> jsonMenu = json.decode(respostaServidor);

    Globais.menuOptions.clear();

    for (var menu in jsonMenu) {
      //
      if (menu['des_menu'].toString().toLowerCase() == 'Tabelas') {
        Globais.menuOptions.add({
          "title": "t_085",
          "icon": Icons.table_chart,
          "color": Colors.blue,
          "screen": '/tabelas',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'etiquetas') {
        Globais.menuOptions.add({
          "title": "t_086",
          "icon": Icons.label,
          "color": Colors.green,
          "screen": '/etiquetas',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'pmcard') {
        Globais.menuOptions.add({
          "title": "t_087",
          "icon": Icons.credit_card,
          "color": Colors.orange,
          "screen": '/pmcard',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'ips') {
        Globais.menuOptions.add({
          "title": "IPS",
          "icon": Icons.list_alt_rounded,
          "color": Colors.purple,
          "screen": '/ips',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'abrir chamado') {
        Globais.menuOptions.add({
          "title": "t_089",
          "icon": Icons.notifications,
          "color": Colors.red,
          "screen": '/aberturachamado',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'chamados') {
        Globais.menuOptions.add({
          "title": "t_088",
          "icon": Icons.help,
          "color": Colors.teal,
          "screen": '/listachamado',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'usuários') {
        Globais.menuOptions.add({
          "title": "t_090",
          "icon": Icons.settings,
          "color": Colors.grey,
          "screen": '/usuarios',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'mensagem') {
        Globais.menuOptions.add({
          "title": "t_091",
          "icon": Icons.message_outlined,
          "color": Colors.indigo,
          "screen": '/listachat',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'performance') {
        Globais.menuOptions.add({
          "title": "t_111",
          "icon": Icons.bar_chart,
          "color": const Color.fromARGB(255, 50, 132, 199),
          "screen": '/performanceprincipal',
        });
      }
    }
  } catch (e) {
    print('erro $e');
  }
}
