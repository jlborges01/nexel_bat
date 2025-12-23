//
//
//
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/route_manager.dart';
import 'package:nexel/database_sqlite/sqlite_criar_tabelas.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/preferences/preferences.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_departamento.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_equipamento.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_fabrica.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_motivo.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_workcenter.dart';
import 'package:nexel/screens/screen_chamado/screen_abertura_chamado.dart';
import 'package:nexel/screens/screen_chamado/screen_chamado_grupo.dart';
import 'package:nexel/screens/screen_chamado/screen_consulta_chamado.dart';
import 'package:nexel/screens/screen_chamado/screen_lista_chamado.dart';
import 'package:nexel/screens/screen_chat/screen_chat_direto.dart';
import 'package:nexel/screens/screen_chat/screen_chat_lista.dart';
import 'package:nexel/screens/screen_chat/screen_chat_novo.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_adicionar_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_configurar_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_lista_usuarios.dart';
import 'package:nexel/screens/screen_configurar_servidor/screen_configurar_servidor.dart';
import 'package:nexel/screens/screen_home/screen_home.dart';
import 'package:nexel/screens/screen_lista_fabricas/screen_lista_fabricas.dart';
import 'package:nexel/screens/screen_lista_notificacao/screen_lista_notificacao.dart';
import 'package:nexel/screens/screen_login/screen_login.dart';
import 'package:nexel/screens/screen_nenhuma_fabrica/screen_nenhuma_fabrica.dart';
import 'package:nexel/screens/screen_performance/screen_performance_celula.dart';
import 'package:nexel/screens/screen_performance/screen_performance_linha.dart';
import 'package:nexel/screens/screen_performance/screen_performance_principal.dart';
import 'package:nexel/screens/screen_performance/screen_performance_workcenter.dart';
import 'package:nexel/screens/screen_sem_comunicacao/screen_sem_comunicacao.dart';
import 'package:nexel/screens/screen_splash/screen_splah.dart';
import 'package:nexel/servico_background/servicos_inicializar_background.dart';
import 'package:nexel/servico_background/servicos_inicializar_notificacao.dart';
import 'package:nexel/servico_background/permissao/servicos_permissao_notificacao.dart';
import 'package:nexel/servico_text_translation/arquivo_inicial_traducoes.dart';
import 'package:nexel/servico_text_translation/text_translation_buscar_lista.dart';
import 'package:nexel/teste.dart';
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
  var languageCode = Globais.idiomaLanguageCode != '' ? Globais.idiomaLanguageCode : 'es';
  var countryCode = Globais.idiomaCountryCode != '' ? Globais.idiomaCountryCode : 'US';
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

  //=================================================================

  print('===================================');
  print('runAPP');

  //
  runApp(
    GetMaterialApp(
      //
      translations: ListaInicialTranslations(),
      locale: Locale(languageCode, countryCode),
      fallbackLocale: Locale(languageCode, countryCode),
      //
      debugShowCheckedModeBanner: false,
      initialRoute: '/servidor',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      //
      getPages: [
        GetPage(name: '/', page: () => ScreenSplash()),
        GetPage(name: '/teste', page: () => Teste()),
        GetPage(name: '/servidor', page: () => ScreenConfigurarServidor()),
        GetPage(name: '/home', page: () => ScreenHome()),
        GetPage(name: '/login', page: () => ScreenLogin()),
        GetPage(name: '/fabricas', page: () => ScreenListaFabricas()),
        GetPage(name: '/nenhumafabrica', page: () => ScreenNenhumaFabrica()),
        GetPage(name: '/semcomunicacao', page: () => ScreenSemComunicacao()),
        GetPage(name: '/usuarios', page: () => ScreenConfiguracaoUsuario()),
        GetPage(name: '/addusuario', page: () => ScreenAdicionarUsuario()),
        GetPage(name: '/listachat', page: () => ScreenListChat()),
        GetPage(name: '/chat', page: () => ScreenChatBat()),
        GetPage(name: '/addchat', page: () => ScreenNovoChat()),
        GetPage(name: '/listanotificacao', page: () => ScreenListaNotificacao()),
        GetPage(name: '/aberturachamado', page: () => ScreenAberturaChamado()),
        GetPage(name: '/listachamado', page: () => ScreenListaChamado()),
        GetPage(name: '/chamadogrupo', page: () => ScreenChamadoGrupo()),
        GetPage(name: '/configurarusuario', page: () => ScreenParametrosUsuario()),
        GetPage(name: '/performanceprincipal', page: () => ScreenPerformancePrincipal()),
        GetPage(name: '/performancecelula', page: () => ScreenPerformanceCelula()),
        GetPage(name: '/performancelinha', page: () => ScreenPerformanceLinha()),
        GetPage(name: '/performanceworkcenter', page: () => ScreenPerformanceWorkcenter()),
        GetPage(name: '/consultachamado', page: () => ScreenConsultaChamado()),
        GetPage(name: '/cadastrofabrica', page: () => ScreenCadastroFabrica()),
        GetPage(name: '/cadastrodepartamento', page: () => ScreenCadastroDepartamento()),
        GetPage(name: '/cadastroworkcenter', page: () => ScreenCadastroWorkcenter()),
        GetPage(name: '/cadastroequipamento', page: () => ScreenCadastroEquipamento()),
        GetPage(name: '/cadastromotivo', page: () => ScreenCadastroMotivo()),
      ],
      //
    ),
    //
  );
}
