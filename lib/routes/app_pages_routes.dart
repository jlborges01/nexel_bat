



//
//
//
//  DEFINIÇÃO DAS ROTAS USANDO GETX
import 'package:get/get.dart';

//
//
//  imports das telas
import 'package:nexel/screens/screen_splash/screen_splah.dart';
import 'package:nexel/teste.dart';
import 'package:nexel/screens/screen_configurar_servidor/screen_configurar_servidor.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_lista_usuarios.dart';
import 'package:nexel/screens/screen_home/screen_home.dart';
import 'package:nexel/screens/screen_login/screen_login.dart';
import 'package:nexel/screens/screen_lista_fabricas/screen_lista_fabricas.dart';
import 'package:nexel/screens/screen_nenhuma_fabrica/screen_nenhuma_fabrica.dart';
import 'package:nexel/screens/screen_sem_comunicacao/screen_sem_comunicacao.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_configurar_usuario.dart';
import 'package:nexel/screens/screen_configuracao_usuario/screen_adicionar_usuario.dart';
import 'package:nexel/screens/screen_chat/screen_chat_lista.dart';
import 'package:nexel/screens/screen_chat/screen_chat_direto.dart';
import 'package:nexel/screens/screen_chat/screen_chat_novo.dart';
import 'package:nexel/screens/screen_lista_notificacao/screen_lista_notificacao.dart';
import 'package:nexel/screens/screen_chamado/screen_abertura_chamado.dart';
import 'package:nexel/screens/screen_chamado/screen_lista_chamado.dart';
import 'package:nexel/screens/screen_chamado/screen_chamado_grupo.dart';
import 'package:nexel/screens/screen_performance/screen_performance_principal.dart';
import 'package:nexel/screens/screen_performance/screen_performance_celula.dart';
import 'package:nexel/screens/screen_performance/screen_performance_linha.dart';
import 'package:nexel/screens/screen_performance/screen_performance_workcenter.dart';
import 'package:nexel/screens/screen_chamado/screen_consulta_chamado.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_fabrica.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_departamento.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_workcenter.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_equipamento.dart';
import 'package:nexel/screens/screen_cadastro_estrutura/screen_cadastro_motivo.dart';



//
//
//
//  definição das rotas
class AppPages {
  //
  static final pages = <GetPage>[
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
  ];
  //
}
