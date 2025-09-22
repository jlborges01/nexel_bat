//
//
//
import 'dart:convert';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/main.dart';
import 'package:nexel/widget_comum/widget_comun.dart';

//
//
//
class ScreenAdicionarUsuario extends StatefulWidget {
  const ScreenAdicionarUsuario({super.key});

  @override
  State<ScreenAdicionarUsuario> createState() => _ScreenAdicionarUsuarioState();
}

class _ScreenAdicionarUsuarioState extends State<ScreenAdicionarUsuario> {
  //
  //
  //

  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  bool usuarioAtivo = false;

  //
  //
  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar(),
      body: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 30.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: ListView(
              children: [
                SizedBox(height: 10),
                //
                EntradaDadosSimples(
                  controllerServidor: _loginController,
                  labelText: 't_001'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                EntradaDadosSimples(
                  controllerServidor: _nomeController,
                  labelText: 't_061'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                EntradaDadosSimples(
                  controllerServidor: _emailController,
                  labelText: 't_051'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                EntradaDadosPassword(
                  controllerPassword: _senhaController,
                  labelTextParameter: 't_002'.tr,
                ),
                //
                SizedBox(height: 20),
                //
                Row(
                  children: [
                    SizedBox(
                      width: 100,
                      child: TextoSimples(texto: 't_052'.tr, tamanho: 14),
                    ),
                    Checkbox(
                      value: usuarioAtivo,
                      onChanged: (bool? novoValor) {
                        setState(() {
                          usuarioAtivo = novoValor ?? false;
                        });
                      },
                    ),
                  ],
                ),
                //
                SizedBox(height: 20),
                // Botão Entrar
                ElevatedButton(
                  onPressed: _cadastrarUsuario,
                  style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    backgroundColor: WidgetStateProperty.all(
                      const Color(0xFF0062C3),
                    ),
                    foregroundColor: WidgetStateProperty.all(
                      const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                  child: Text('t_008'.tr, style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //
  //
  //
  void _cadastrarUsuario() async {
    try {
      if (_loginController.text.trim().isEmpty ||
          _nomeController.text.trim().isEmpty ||
          _emailController.text.trim().isEmpty ||
          _senhaController.text.trim().isEmpty) {
        await AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_012'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }

      final senhaCriptograda = sha256
          .convert(utf8.encode(_senhaController.text.trim()))
          .toString();

      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "codRecordUser": usuario.codRecord,
        "login": _loginController.text.trim(),
        "nome": _nomeController.text.trim(),
        "email": _emailController.text.trim(),
        "password": senhaCriptograda,
        "active": usuarioAtivo ? '1' : '0',
      };

      //
      // monta a url
      String url = '/nexel/usuario/criarnovo';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiPost(
        bodySend,
        url,
        usuario.token ?? '',
      );

      print('resposta vindo do novo usuario [$respostaServidor]');
      //
      // valida a resposta da API
      if (respostaServidor == 'erro') {
        if (!mounted) return;
        await AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_015'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }

      //
      // valida a resposta da API
      if (respostaServidor == 'usuário já existe') {
        if (!mounted) return;
        await AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          width: 500,
          headerAnimationLoop: false,
          animType: AnimType.rightSlide,
          showCloseIcon: true,
          closeIcon: const Icon(Icons.close_fullscreen_outlined),
          title: '',
          desc: 't_062'.tr,
          onDismissCallback: (type) {},
          btnOkOnPress: () {},
        ).show();
        return;
      }

      Get.back();
    } catch (e) {
      print('erro cadastro usuario [$e]');
    }
  }

  //
  //
  //
  AppBar appBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0062C3),
      title: TextoSimples(texto: 't_006'.tr, tamanho: 18, cor: Colors.white),
      iconTheme: IconThemeData(color: Colors.white),
    );
  }

  //
  //
}
