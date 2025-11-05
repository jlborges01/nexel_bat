//
//
//
//
import 'dart:convert';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/database_sqlite/sqlite_crud.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_mensagem.dart';
import 'package:nexel/models/model_notificacao.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

//
//
//
//
final key = encrypt.Key.fromUtf8('1234512345123451'); // 16 bytes
final iv = encrypt.IV.fromUtf8('5432154321543215'); // 16 bytes
final encrypter = encrypt.Encrypter(encrypt.AES(key));

//
//
//
//
class ControllerListaNotificacao extends GetxController {
  //
  static ControllerListaNotificacao get to => Get.find();

  List<Notificacao> listaNotificacao = [];
  bool carregando = true;
  Mensagem mensagemDetalhe = Mensagem();
  bool erroLeitura = false;
  Notificacao notificacaoSelecionada = Notificacao();

  //
  //
  //
  @override
  void onInit() {
    super.onInit();
    print('iniciou o controller lista notificacao');
    buscaListaNotificacao();
  }

  //
  //
  //
  @override
  void onClose() {
    print('[ControllerListaNotificacao] onClose hash=$hashCode');
    super.onClose();
  }

  //
  //
  //
  Future<void> buscaListaNotificacao() async {
    try {
      //
      carregando = true;
      erroLeitura = false;
      //
      update();

      listaNotificacao = [];

      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
      };

      //
      // monta a url
      String url = '/nexel/usuario/listanotificacao';

      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }
      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar novas notificaçoes');
        //
        carregando = false;
        //
        erroLeitura = true;
        //
        update();
        //
        return;
      }

      List<dynamic> jsonNotificacoes = json.decode(respostaServidor);

      for (int x = 0; x < jsonNotificacoes.length; x++) {
        //
        Notificacao novaNotificacao = Notificacao();
        novaNotificacao.codRecordNotificacao = jsonNotificacoes[x]['cod_record_notificacao'];
        novaNotificacao.tipoNotificacao = jsonNotificacoes[x]['tipo_notificacao'];
        novaNotificacao.dataHoraNotificacao = jsonNotificacoes[x]['data_hora_notificacao'];
        novaNotificacao.jsonNotificacao = jsonNotificacoes[x]['des_notificacao'];

        // quando for mensagem do chat
        if (novaNotificacao.tipoNotificacao == 'texto' ||
            novaNotificacao.tipoNotificacao == 'imagem') {
          Map<String, dynamic> jsonNot = jsonDecode(novaNotificacao.jsonNotificacao);
          novaNotificacao.remetente = jsonNot['remetente'];
          novaNotificacao.codRecordMensagem = jsonNot['codRecordMensagem'];
          novaNotificacao.profilePicture = base64Decode(jsonNot['profilePicture'] ?? '');
          if (novaNotificacao.tipoNotificacao == 'texto') {
            novaNotificacao.mensagem = encrypter.decrypt(
              encrypt.Encrypted.fromBase64(jsonNot['mensagem']),
              iv: iv,
            );
          } else {
            novaNotificacao.mensagem = '\uD83D\uDCF7';
          }
        }

        // quando for chamado
        if (novaNotificacao.tipoNotificacao == 'chamado') {
          Map<String, dynamic> jsonNot = jsonDecode(novaNotificacao.jsonNotificacao);
          novaNotificacao.remetente = jsonNot['remetente'] ?? '';
          novaNotificacao.departamento = jsonNot['departamento'] ?? '';
          novaNotificacao.workcenter = jsonNot['workcenter'] ?? '';
          novaNotificacao.equipamento = jsonNot['equipamento'] ?? '';
          novaNotificacao.motivo = jsonNot['motivo'] ?? '';
          novaNotificacao.profilePicture = base64Decode(jsonNot['profilePicture'] ?? '');
        }

        // quando for chamado
        if (novaNotificacao.tipoNotificacao == 'performance') {
          Map<String, dynamic> jsonNot = jsonDecode(novaNotificacao.jsonNotificacao);
          novaNotificacao.remetente = jsonNot['remetente'] ?? '';
          novaNotificacao.mensagem = jsonNot['mensagem'] ?? '';
        }

        //
        listaNotificacao.add(novaNotificacao);
        //
      }

      //
      carregando = false;

      //
      update();
      //
    } catch (e) {
      print('erro em buscaListaNotificacao: $e');
      //
      carregando = false;
      update();
    }
  }

  //
  //
  //
  //
  void excluirNotificacao(String codRecordNotificacao) async {
    try {
      erroLeitura = false;
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordNotificacao": codRecordNotificacao,
      };

      //
      // monta a url
      String url = '/nexel/usuario/excluirnotificacao';

      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }
      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        erroLeitura = true;
        update();
        return;
      }

      listaNotificacao.removeWhere((notif) => notif.codRecordNotificacao == codRecordNotificacao);

      //buscaListaNotificacao();
      update();
      //
    } catch (e) {
      print('erro em excluirNotificacao: $e');
    }
  }

  //
  //
  //
  void excluirTodasNotificacao() async {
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
      String url = '/nexel/usuario/excluirtodasnotificacao';

      String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }
      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar novas notificaçoes');
        return;
      }
      //
      buscaListaNotificacao();
      //
    } catch (e) {
      print('erro em excluirTodasNotificacao: $e');
    }
  }

  //
  //
  //
  Future<void> buscarDetalheMensagem(String codRecordMensagem) async {
    try {
      //
      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "codRecordMensagem": codRecordMensagem,
      };

      //
      // monta a url
      String url = '/nexel/usuario/detalhemensagem';

      String respostaServidor = await chamarApiGet(bodySend, url, usuario.token ?? '', false);

      if (respostaServidor == 'autenticacao_token') {
        Get.toNamed('/semcomunicacao');
      }
      //
      // resposta com erro
      if (respostaServidor == 'erro') {
        print('erro ao buscar detalhe da mensagem');
        return;
      }

      List<dynamic> jsonMensagem = json.decode(respostaServidor);

      mensagemDetalhe.profilePicture = base64Decode(jsonMensagem[0]['profile_picture']);

      mensagemDetalhe.nomeExibicao = jsonMensagem[0]['nome_exibicao'] ?? '';
      mensagemDetalhe.dttRecord = jsonMensagem[0]['dtt_record'] ?? '';
      mensagemDetalhe.indTipoMensagem = jsonMensagem[0]['ind_tipo_mensagem'] ?? '';
      mensagemDetalhe.valMensagemTexto = encrypter.decrypt(
        encrypt.Encrypted.fromBase64(jsonMensagem[0]['val_mensagem_texto']),
        iv: iv,
      );

      print('detalhe da mensagem: $jsonMensagem');
      //
      update();
      //
    } catch (e) {
      print('erro em buscarDetalheMensagem: $e');
      //
    }
  }

  //
  //
  //
}
