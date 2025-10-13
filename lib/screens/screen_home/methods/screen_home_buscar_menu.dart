//
//
//
//
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/screens/screen_home/screen_home.dart';
import 'package:get/get.dart';

//
//
//
//
Future<void> buscaListaMenuUsuario() async {
  //
  try {
    //
    listaMenuUsuario.clear();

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
    String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '');

    if (respostaServidor == 'autenticacao_token') {
      Get.toNamed('/semcomunicacao');
    }

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return;
    }

    //
    List<dynamic> jsonMenu = json.decode(respostaServidor);

    menuOptions.clear();

    for (var menu in jsonMenu) {
      //
      if (menu['des_menu'].toString().toLowerCase() == 'Tabelas') {
        menuOptions.add({
          "title": "t_085".tr,
          "icon": Icons.table_chart,
          "color": Colors.blue,
          "screen": '/tabelas',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'etiquetas') {
        menuOptions.add({
          "title": "t_086".tr,
          "icon": Icons.label,
          "color": Colors.green,
          "screen": '/etiquetas',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'pmcard') {
        menuOptions.add({
          "title": "t_087".tr,
          "icon": Icons.credit_card,
          "color": Colors.orange,
          "screen": '/pmcard',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'ips') {
        menuOptions.add({
          "title": "IPS",
          "icon": Icons.list_alt_rounded,
          "color": Colors.purple,
          "screen": '/ips',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'abrir chamado') {
        menuOptions.add({
          "title": "t_089".tr,
          "icon": Icons.notifications,
          "color": Colors.red,
          "screen": '/aberturachamado',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'chamados') {
        menuOptions.add({
          "title": "t_088".tr,
          "icon": Icons.help,
          "color": Colors.teal,
          "screen": '/listachamados',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'usuários') {
        menuOptions.add({
          "title": "t_090".tr,
          "icon": Icons.settings,
          "color": Colors.grey,
          "screen": '/usuarios',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'mensagem') {
        menuOptions.add({
          "title": "t_091".tr,
          "icon": Icons.message_outlined,
          "color": Colors.indigo,
          "screen": '/listachat',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'performance') {
        menuOptions.add({
          "title": "t_111".tr,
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
