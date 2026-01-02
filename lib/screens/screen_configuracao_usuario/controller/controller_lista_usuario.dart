//
//
//
//
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/get/get_busca_lista_parametros.dart';
import 'package:nexel/comunicacao_api/get/get_lista_completa_cadastro_usuarios.dart';
import 'package:nexel/comunicacao_api/post/post_adicionar_user_screen.dart';
import 'package:nexel/comunicacao_api/post/post_atualizar_parametros_usuario.dart';
import 'package:nexel/comunicacao_api/post/post_criar_novo_usuario.dart';
import 'package:nexel/models/model_parametros.dart';
import 'package:nexel/models/model_usuario.dart';
import 'package:nexel/widget_comum/widget_awesome_warning.dart';

//
//
//
//-----------------------------------------------------------------
class ControllerCadastroUsuario extends GetxController {
  //
  static ControllerCadastroUsuario get to => Get.find();

  //
  //
  List<Usuario> listaUsuarioCompleta = [];
  bool gerandoLista = true;
  bool erroLeitura = false;

  String usuarioSelecionadoCodRecord = '';
  TextEditingController usuarioSelecionadoLogin = TextEditingController();
  TextEditingController usuarioSelecionadoNome = TextEditingController();
  TextEditingController usuarioSelecionadoEmail = TextEditingController();
  TextEditingController controllerSenhaNova = TextEditingController();
  bool usuarioSelecionadoAtivo = false;
  int indexUsuarioSelecionado = -1;

  //
  //
  List<ParametrosModel> listaParametros = [];
  List<ParametrosModel> listaParametrosFabrica = [];
  List<ParametrosModel> listaParametrosMenu = [];
  List<ParametrosModel> listaParametrosSolucionadores = [];
  List<ParametrosModel> listaParametrosAtendimento = [];
  List<ParametrosModel> listaParametrosGerais = [];

  //
  //
  //
  //
  final TextEditingController loginController = TextEditingController();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  bool usuarioAtivoCadastrar = false;

  //
  //--------------------------------------
  @override
  void onInit() {
    super.onInit();

    usuarioSelecionadoCodRecord = '';
    usuarioSelecionadoLogin.text = '';
    usuarioSelecionadoNome.text = '';
    usuarioSelecionadoEmail.text = '';
    usuarioSelecionadoAtivo = false;
    indexUsuarioSelecionado = -1;
    controllerSenhaNova.text = '';

    gerandoLista = true;
    erroLeitura = false;

    atualizarListaUsuarios();

    enviarAtualizacaoScreen(descricaoScreen: 'ScreenCadastroUsuario');

  }

  //
  //
  //----------------------------------------
  @override
  void onClose() {
    print('onClose()');
    super.onClose();
  }

  //
  //
  //----------------------------------------
  void atualizarListaUsuarios() async {
    await buscaListaCompletaUsuarios();
  }

  //
  //
  //
  //
  Future<void> buscaListaCompletaUsuarios() async {
    //
    listaUsuarioCompleta.clear();

    // aguarda a resposta da API
    String respostaServidor = await getListaCompletaCadastroUsuarios();

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      erroLeitura = true;
      gerandoLista = false;
      //update(['listaUsuarios']);
      return;
    }

    //
    List<dynamic> jsonUsuarios = json.decode(respostaServidor);

    for (int x = 0; x < jsonUsuarios.length; x++) {
      Usuario user = Usuario();
      user.codRecord = jsonUsuarios[x]['cod_record'];
      user.userLogin = jsonUsuarios[x]['user_login'];
      user.nomeUsuario = jsonUsuarios[x]['nome_usuario'];
      user.email = jsonUsuarios[x]['email'];
      user.indActive = jsonUsuarios[x]['ind_active'];
      //user.profile = jsonUsuarios[x]['profile'];

      listaUsuarioCompleta.add(user);
    }
    //
    //
    gerandoLista = false;
    erroLeitura = false;
    //
    update(['listaUsuarios']);
    //
    //
  }

  //
  //
  //--------------------------------------
  void salvarAlteracaoCabecalho() {
    listaUsuarioCompleta[indexUsuarioSelecionado].userLogin = usuarioSelecionadoLogin.text;
    listaUsuarioCompleta[indexUsuarioSelecionado].nomeUsuario = usuarioSelecionadoNome.text;
    listaUsuarioCompleta[indexUsuarioSelecionado].email = usuarioSelecionadoEmail.text;
    listaUsuarioCompleta[indexUsuarioSelecionado].indActive = usuarioSelecionadoAtivo ? '1' : '0';

    update(['listaUsuarios']);
  }


  //
  //
  //
  //-------------------------------------------------
  Future<void> buscaListaParametros() async {
    try {
      //
      listaParametros.clear();
      listaParametrosFabrica.clear();
      listaParametrosMenu.clear();
      listaParametrosSolucionadores.clear();
      listaParametrosAtendimento.clear();
      listaParametrosGerais.clear();


      // aguarda a resposta da API
      String respostaServidor = await getBuscaListaParametros(
        codRecordUser: usuarioSelecionadoCodRecord,
      );

      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }

      //
      List<dynamic> jsonParametros = json.decode(respostaServidor);

      for (int x = 0; x < jsonParametros.length; x++) {
        //
        ParametrosModel parametro = ParametrosModel();
        parametro.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
        parametro.valGrupo = jsonParametros[x]['val_grupo'];
        parametro.desParametro = jsonParametros[x]['des_parametro'];
        parametro.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
        parametro.valValorOriginal = jsonParametros[x]['val_valor'] == '1' ? true : false;
        listaParametros.add(parametro);

        if (jsonParametros[x]['val_grupo'] == 'fabrica') {
          ParametrosModel fabrica = ParametrosModel();
          fabrica.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          fabrica.desParametro = jsonParametros[x]['des_parametro'];
          fabrica.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          fabrica.valValorOriginal = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosFabrica.add(fabrica);
        }

        if (jsonParametros[x]['val_grupo'] == 'menu') {
          ParametrosModel menu = ParametrosModel();
          menu.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          menu.desParametro = jsonParametros[x]['des_parametro'];
          menu.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          menu.valValorOriginal = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosMenu.add(menu);
        }

        if (jsonParametros[x]['val_grupo'] == 'solucionadores') {
          ParametrosModel solucionador = ParametrosModel();
          solucionador.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          solucionador.desParametro = jsonParametros[x]['des_parametro'];
          solucionador.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          solucionador.valValorOriginal = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosSolucionadores.add(solucionador);
        }

        if (jsonParametros[x]['val_grupo'] == 'atendimento') {
          ParametrosModel atendimento = ParametrosModel();
          atendimento.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          atendimento.desParametro = jsonParametros[x]['des_parametro'];
          atendimento.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          atendimento.valValorOriginal = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosAtendimento.add(atendimento);
        }

        if (jsonParametros[x]['val_grupo'] == 'gerais') {
          ParametrosModel gerais = ParametrosModel();
          gerais.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          String descricao = jsonParametros[x]['des_parametro'];
          gerais.desParametro = descricao.tr;
          gerais.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
          gerais.valValorOriginal = jsonParametros[x]['val_valor'] == '1' ? true : false;
          listaParametrosGerais.add(gerais);
        }

        //
      }
      //
      update();
      //

      //
    } catch (e) {
      print('erro buscaListaParametros, erro: $e');
    }
  }

  //
  //
  //-----------------------------------------------------------
  void cadastrarUsuario(BuildContext context) async {
    //
    try {
      if (loginController.text.trim().isEmpty ||
          nomeController.text.trim().isEmpty ||
          emailController.text.trim().isEmpty ||
          senhaController.text.trim().isEmpty) {
        //
        await awesomeWarning(context, 't_012'.tr);
        return;
        //
      }
      //
      final senhaCriptografada = sha256
          .convert(utf8.encode(senhaController.text.trim()))
          .toString();
      //
      String respostaServidor = await postCriarNovoUsuario(
        loginController: loginController.text.trim(),
        nomeController: nomeController.text.trim(),
        emailController: emailController.text.trim(),
        senhaCriptografada: senhaCriptografada,
        usuarioAtivoCadastrar: usuarioAtivoCadastrar ? '1' : '0',
      );
      //
      // valida a resposta da API
      if (respostaServidor == 'erro') {
        //
        // ignore: use_build_context_synchronously
        await awesomeWarning(context, 't_015'.tr);
        return;
        //
      }
      //
      // valida a resposta da API
      if (respostaServidor == 'usuário já existe') {
        //
        // ignore: use_build_context_synchronously
        await awesomeWarning(context, 't_062'.tr);
        return;
        //
      }
      //
      Get.back();
      //
    } catch (e) {
      print('erro cadastro usuario [$e]');
    }
  }

  //
  //
  //-----------------------------------------------
  Future<void> atualizarParametroFabrica() async {
    try {
      for (int x = 0; x < listaParametrosFabrica.length; x++) {
        if (listaParametrosFabrica[x].valValor != listaParametrosFabrica[x].valValorOriginal) {
          listaParametrosFabrica[x].valValorOriginal = listaParametrosFabrica[x].valValor;
          await atualizarParametrosUsuario(
            codRecordUser: usuarioSelecionadoCodRecord,
            codRecordParametro: listaParametrosFabrica[x].codRecordParametro,
            indSelecao: listaParametrosFabrica[x].valValor,
          );
        }
      }
    } catch (e) {
      print('erro atualizarParametroFabrica: $e');
    }
  }

  //
  //
  //-----------------------------------------------
  Future<void> atualizarParametroMenu() async {
    try {
      for (int x = 0; x < listaParametrosMenu.length; x++) {
        if (listaParametrosMenu[x].valValor != listaParametrosMenu[x].valValorOriginal) {
          listaParametrosMenu[x].valValorOriginal = listaParametrosMenu[x].valValor;
          await atualizarParametrosUsuario(
            codRecordUser: usuarioSelecionadoCodRecord,
            codRecordParametro: listaParametrosMenu[x].codRecordParametro,
            indSelecao: listaParametrosMenu[x].valValor,
          );
        }
      }
    } catch (e) {
      print('erro atualizarParametroMenu: $e');
    }
  }


  //
  //
  //-----------------------------------------------
  Future<void> atualizarParametroAtendimento() async {
    try {
      for (int x = 0; x < listaParametrosAtendimento.length; x++) {
        if (listaParametrosAtendimento[x].valValor != listaParametrosAtendimento[x].valValorOriginal) {
          listaParametrosAtendimento[x].valValorOriginal = listaParametrosAtendimento[x].valValor;
          await atualizarParametrosUsuario(
            codRecordUser: usuarioSelecionadoCodRecord,
            codRecordParametro: listaParametrosAtendimento[x].codRecordParametro,
            indSelecao: listaParametrosAtendimento[x].valValor,
          );
        }
      }
    } catch (e) {
      print('erro atualizarParametroAtendimento: $e');
    }
  }


  //
  //
  //-----------------------------------------------
  Future<void> atualizarParametroGerais() async {
    try {
      for (int x = 0; x < listaParametrosGerais.length; x++) {
        if (listaParametrosGerais[x].valValor != listaParametrosGerais[x].valValorOriginal) {
          listaParametrosGerais[x].valValorOriginal = listaParametrosGerais[x].valValor;
          await atualizarParametrosUsuario(
            codRecordUser: usuarioSelecionadoCodRecord,
            codRecordParametro: listaParametrosGerais[x].codRecordParametro,
            indSelecao: listaParametrosGerais[x].valValor,
          );
        }
      }
    } catch (e) {
      print('erro atualizarParametroGerais: $e');
    }
  }

  //
//

}
