//
//
//
//
import 'dart:convert';

import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_parametros.dart';
import 'package:nexel/utils/variaveis_globais.dart';

//
//
//
//
class ControllerConfigurarUsuario extends GetxController {
  //
  static ControllerConfigurarUsuario get to => Get.find();

  //
  //
  List<ParametrosModel> listaParametros = [];
  List<ParametrosModel> listaParametrosFabrica = [];
  List<ParametrosModel> listaParametrosMenu = [];
  List<ParametrosModel> listaParametrosSolucionadores = [];

  bool usuarioAtivo = false;

  String codRecordUser = '';
  String nomeUsuario = '';
  String emailUsuario = '';

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    iniciarValores();
  }

  //
  //
  //
  @override
  void onClose() {
    print('onClose()');
    super.onClose();
  }

  //
  //
  //
  void iniciarValores() async {
    //
    codRecordUser = Globais.parametroCodRecordUser;
    nomeUsuario = Globais.parametroNomeUsuario;
    emailUsuario = Globais.parametroEmailUsuario;

    await buscaStatusUsuario();

    await buscaListaParametros();

    Globais.alterouStatusUsuario = false;

    update();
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
      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }
      //
      update();
      //
    } catch (e) {
      print('erro: $e');
    }
    //
  }

  //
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
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      return;
    }
    //
    //
    update();
    //
  }

  //
  //
  //
  Future<void> buscaStatusUsuario() async {
    //
    try {
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordUserAlterar": codRecordUser,
      };

      //
      // monta a url
      String url = '/nexel/usuario/statususuario';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      //
      // resposta com erro
      if (respostaServidor == 'erro' || respostaServidor == '[]') {
        return;
      }

      //
      usuarioAtivo = (respostaServidor == '1');
      //
      update();
      //

      //
    } catch (e) {
      print('erro: $e');
    }
  }

  //
  //
  //
  //
  Future<void> buscaListaParametros() async {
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
        "codRecordUserAlterar": codRecordUser,
      };

      //
      // monta a url
      String url = '/nexel/usuario/listaparametros';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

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
        parametro.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
        parametro.valGrupo = jsonParametros[x]['val_grupo'];
        parametro.desParametro = jsonParametros[x]['des_parametro'];
        parametro.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
        listaParametros.add(parametro);

        if (jsonParametros[x]['val_grupo'] == 'fabrica') {
          ParametrosModel fabrica = ParametrosModel();
          fabrica.codRecordParametro = jsonParametros[x]['cod_record_parametro'];
          fabrica.desParametro = jsonParametros[x]['des_parametro'];
          fabrica.valValor = jsonParametros[x]['val_valor'] == '1' ? true : false;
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
      //
      update();
      //

      //
    } catch (e) {
      print('erro buscaListaParametros, erro: $e');
    }
  }

  //
}
