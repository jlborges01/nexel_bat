//
//
//
//
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nexel/models/model_chamado.dart';
import 'package:nexel/models/model_fabrica.dart';
import 'package:nexel/models/model_idiomas.dart';
import 'package:nexel/models/model_mensagem_chat.dart';
import 'package:nexel/models/model_mensagem.dart';

//
//
//
//
class Globais {
  //
  Globais._();
  //

  static bool debugarSistemaComPrint = false;

  static String iconeBandeiraSelecionada = "lib/assets/icone-bandeira-inglaterra.png";

  static String? linguagemSelecionada = '1';
  static String nomeLinguagemSelecionada = 'English';
  static bool chamadoSendoNotificado = false;

  static List<Map<String, dynamic>> menuOptions = [];

  //
  // idioma e Text_Translations
  static List<ModelIdiomas> listaIdiomas = [];
  static Map<String, Map<String, String>> listaTextTranslation = {};
  static String idiomaLanguageCode = '';
  static String idiomaCountryCode = '';
  static Uint8List idiomaPicture = Uint8List(0);
  static String idiomaSelecionado = '';
  static String idiomaDescricao = '';
  //
  //
  static List<Fabricas> listaFabricas = [];
  static List<Mensagem> listaMensagensOriginal = [];
  static List<MensagemChat> listaMensagensChat = [];
  static List<Mensagem> listaMensagensTemp = [];
  static List<Mensagem> listaMensagensIndividual = [];
  static bool alterouStatusUsuario = false;
  static bool procurarNovasMensagens = true;
  static bool procurarNovasMensagensLista = true;
  static String codRecordUserChamado = '';
  static String nomeUserChamado = '';
  static String codRecordGrupoChamado = '';
  static String codRecordChamadoCriado = '';
  //static String idiomaGravadoA = '';
  //static String idiomaGravadoB = '';
  //
  static Color corAppBar = Color(0xFF0062C3);
  static Color corBackgroundScaffold =  Color(0xFFF5F5F5); //const Color.fromARGB(255, 232, 231, 231);
  //
  static String parametroCodRecordUser = '';
  static String parametroNomeUsuario = '';
  static String parametroEmailUsuario = '';
  //
  //========================================================================
  // configuracao tela chat direto
  //
  static Color corBackgroundTela = Color(0xFFF3F3F3);
  static Color corBackgroundMensagemEnviada = Color.fromARGB(255, 165, 241, 150);
  static Color corLetraMensagemEnviada = Colors.black;
  static Color corBackgroundMensagemRecebida = const Color.fromARGB(255, 243, 242, 242);
  static Color corLetraMensagemRecebida = Colors.black;
  static double tamanhoFonteChat = 14.0;
  static double tamanhoFonteChatTemp = 14.0;
  //
  //========================================================================
  //
  // parametros para a tela chat direto
  //
  //static String? chatSelecionadoNome = '';
  //static String? chatSelecionadoIndGrupo = '';
  //static Uint8List? chatSelecionadoProfile = Uint8List(0);
  //static String? chatSelecionadoCodRecord = '';
  //
  //========================================================================
  static EstruturaChamado chamadoSelecionadoParaConsulta = EstruturaChamado();
  static List<String> listaArquivosAnexados = [];
  //
  static String codRecordUltimaMensagemLida = 'start';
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

  //
  //
}
