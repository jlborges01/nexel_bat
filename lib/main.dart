//
//
//
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/route_manager.dart';
import 'package:nexel/database_sqlite/sqlite_criar_tabelas.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/preferences/preferences.dart';
import 'package:nexel/routes/app_pages_routes.dart';
import 'package:nexel/servico_background/servicos_inicializar_background.dart';
import 'package:nexel/servico_background/servicos_inicializar_notificacao.dart';
import 'package:nexel/servico_background/permissao/servicos_permissao_notificacao.dart';
import 'package:nexel/servico_text_translation/arquivo_inicial_traducoes.dart';
import 'package:nexel/servico_text_translation/text_translation_buscar_lista.dart';
import 'package:nexel/utils/get_device_name.dart';
import 'package:nexel/utils/variaveis_globais.dart';


//
//
//
Usuario usuario = Usuario();
//
//
//
void main() async {
  //
  //
  //
  print('===================================');
  print('iniciar o Main');
  print('===================================');

  //
  //
  try {
    WidgetsFlutterBinding.ensureInitialized();
  }catch(e){
    print('erro ao iniciar o WidgetsFlutterBinding.ensureInitialized() -> $e');
  }

  //
  print('===================================');
  print('get device name');
  await getDeviceName();

  //
  print('===================================');
  print('buscarPreferencias');
  await buscarPreferencias();



  print('===================================');
  print('atualiza languageCode');
  var languageCode = Globais.idiomaLanguageCode != '' ? Globais.idiomaLanguageCode : 'pt';
  var countryCode = Globais.idiomaCountryCode != '' ? Globais.idiomaCountryCode : 'BR';
  print('idioma que será utilizado - language [$languageCode] country [$countryCode]');


  if (usuario.ipServidor != '') {
    print('===================================');
    print('buscarListaTextTranslation');
    await buscarListaTextTranslation();
  }

  //=================================================================
  //
  // inicializar servidor que rodam em background
  //

  print('===================================');
  print('solicitarPermissaoNotificacao');
  await solicitarPermissaoNotificacao();

  print('===================================');
  print('inicializaServicoNotificacao');
  await inicializaServicoNotificacao();

  print('===================================');
  print('inicializaServicoBackground');
  await initializeBackgroundService();


  print('===================================');
  print('criarTabelasSqlite');
  await criarTabelasSqlite();


  print('===================================');
  print('runAPP');

  //
  runApp(
    //
    GetMaterialApp(
      //
      translations: ListaInicialTranslations(),
      locale: Locale(languageCode, countryCode),
      fallbackLocale: Locale(languageCode, countryCode),
      //
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      //
      initialRoute: '/',
      getPages: AppPages.pages,
      //
    ),
    //
  );
}
