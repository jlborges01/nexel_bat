import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nexel/models/model_fabrica.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
import 'package:nexel/models/model_mensagem.dart';

class Globais {
  //
  //

  static bool debugarSistemaComPrint = false;

  static String iconeBandeiraSelecionada =
      "lib/assets/icone-bandeira-inglaterra.png";

  static String? linguagemSelecionada = '1';

  static String nomeLinguagemSelecionada = 'English';

  static bool chamadoSendoNotificado = false;

  //
  //
  static List<Fabricas> listaFabricas = [];
  static List<Mensagem> listaMensagensOriginal = [];
  static List<MensagemChat> listaMensagensChat = [];
  static List<Mensagem> listaMensagensTemp = [];
  static List<Mensagem> listaMensagens = [];
  static List<Mensagem> listaMensagensIndividual = [];
  static String chatSelecionadoCodRecord = '';
  static Uint8List chatSelecionadoProfile = Uint8List(0);
  static String chatSelecionadoNome = '';
  static String chatSelecionadoIndGrupo = '';
  static bool alterouStatusUsuario = false;
  static bool procurarNovasMensagens = true;
  static bool procurarNovasMensagensLista = true;
  static String codRecordUserChamado = '';
  static String codRecordGrupoChamado = '';
  static String codRecordChamadoCriado = '';
  static String idiomaGravadoA = '';
  static String idiomaGravadoB = '';

  //
  //
  static List<Map> linguagens = [
    {
      'id': '1',
      'image': 'lib/assets/icone-bandeira-brasil.png',
      'name': 'Português',
      'locale': const Locale('pt', 'BR'),
      'idioma': 'pt',
      'idiomab': 'BR',
    },
    {
      'id': '2',
      'image': 'lib/assets/icone-bandeira-inglaterra.png',
      'name': 'English',
      'locale': const Locale('en', 'US'),
      'idioma': 'en',
      'idiomab': 'US',
    },
    {
      'id': '3',
      'image': 'lib/assets/icone-bandeira-espanha.png',
      'name': 'Espanol',
      'locale': const Locale('es', 'ES'),
      'idioma': 'es',
      'idiomab': 'ES',
    },
  ];
}
