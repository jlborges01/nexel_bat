//
//
//
//

import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';

//
//
//
//
Future<bool> chamarApiLoginUsuario(String userController, String passwordController) async {
  try {
    //
    // criptografia da senha
    final senhaCriptograda = sha256.convert(utf8.encode(passwordController)).toString();

    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "usuarioLogin": userController,
      "password": senhaCriptograda,
    };


    print('senha cript = [$senhaCriptograda]');

    //
    // monta a url
    String url = '/nexel/usuario/login';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiPost(bodySend, url, usuario.token ?? '', false);

    //
    // valida a resposta da API
    if (respostaServidor == 'erro') return false;

    //
    // API respondeu com sucesso
    // agora é mapear os dados do usuario que foi selecionado
    Map<String, dynamic> dadosUsuario = json.decode(respostaServidor);

    //
    // verifica se o campo cod_record retornou vazio
    // caso vazio,   é porque o usuario não foi encontrado ou senha errada
    if (dadosUsuario['cod_record'] == '') return false;

    //
    // dados dos usuários
    usuario.codRecord = dadosUsuario['cod_record'] ?? '';
    usuario.userLogin = dadosUsuario['user_login'] ?? '';
    usuario.nomeUsuario = dadosUsuario['nome_usuario'] ?? '';
    usuario.email = dadosUsuario['email'] ?? '';
    usuario.profile = dadosUsuario['profile_picture'] ?? '';
    usuario.token = dadosUsuario['token'] ?? '';

    //
  } catch (e) {
    print('erro [chamarApiLoginUsuario]: [$e]');
    return false;
  }
  //
  return true;
}
