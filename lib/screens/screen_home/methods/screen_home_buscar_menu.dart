//
//
//
//
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:nexel/comunicacao_api/get/get_lista_menu_usuario.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
//
//
//
Future<void> buscaListaMenuUsuario() async {
  //
  try {

    // aguarda a resposta da API
    String respostaServidor = await getListaMenuUsuario();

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
          "color":  Colors.white,  //Colors.blue,
          "screen": '/tabelas',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'etiquetas') {
        Globais.menuOptions.add({
          "title": "t_086",
          "icon": Icons.label,
          "color": Colors.white,  //Colors.green,
          "screen": '/etiquetas',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'pmcard') {
        Globais.menuOptions.add({
          "title": "t_087",
          "icon": Icons.credit_card,
          "color": Colors.white,  //Colors.orange,
          "screen": '/pmcard',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'ips') {
        Globais.menuOptions.add({
          "title": "IPS",
          "icon": Icons.list_alt_rounded,
          "color": Colors.white,  //Colors.purple,
          "screen": '/ips',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'abrir chamado') {
        Globais.menuOptions.add({
          "title": "t_089",
          "icon": Icons.notifications,
          "color": Colors.white,  //Colors.red,
          "screen": '/aberturachamado',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'chamados') {
        Globais.menuOptions.add({
          "title": "t_088",
          "icon": Icons.help,
          "color": Colors.white,  //Colors.teal,
          "screen": '/listachamado',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'usuários') {
        Globais.menuOptions.add({
          "title": "t_090",
          "icon": Icons.settings,
          "color": Colors.white,  //Colors.grey,
          "screen": '/usuarios',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'mensagem') {
        Globais.menuOptions.add({
          "title": "t_091",
          "icon": Icons.message_outlined,
          "color": Colors.white,  //Colors.indigo,
          "screen": '/listachat',
        });
      }

      if (menu['des_menu'].toString().toLowerCase() == 'performance') {
        Globais.menuOptions.add({
          "title": "t_111",
          "icon": Icons.bar_chart,
          "color": Colors.white,  //const Color.fromARGB(255, 50, 132, 199),
          "screen": '/performanceprincipal',
        });
      }


      if (menu['des_menu'].toString().toLowerCase() == 'cadastro estrutura') {
        Globais.menuOptions.add({
          "title": "t_139",
          "icon": Icons.factory_outlined,
          "color": Colors.white,  //const Color.fromARGB(255, 39, 246, 209),
          "screen": '/cadastrofabrica',
        });
      }

    }
  } catch (e) {
    print('erro $e');
  }
}
