//
//
//
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexel/comunicacao_api/api_post.dart';
import 'package:nexel/comunicacao_api/api_get.dart';
import 'package:nexel/main.dart';
import 'package:nexel/models/model_fabrica.dart';
import 'package:nexel/preferences/preferences.dart';
import 'package:nexel/screens/screen_home.dart';
import 'package:nexel/screens/screen_lista_fabricas.dart';
import 'package:nexel/utils/variaveis_globais.dart';
import 'package:nexel/widget_comum/bandeira_idiomas.dart';
import 'package:nexel/widget_comum/dialog_aguarde.dart';
import 'package:nexel/widget_comum/widget_comun.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:nexel/screens/screen_nenhuma_fabrica.dart';

//
//
//
class ScreenLogin extends StatefulWidget {
  const ScreenLogin({super.key});

  @override
  State<ScreenLogin> createState() => _ScreenLoginState();
}

//
//
//
class _ScreenLoginState extends State<ScreenLogin> {
  //
  //
  var userController = TextEditingController(text: usuario.userLogin);
  final _passwordController = TextEditingController(text: '1');

  //
  //
  @override
  void initState() {
    //
    super.initState();

    userController.text = usuario.userLogin.toString();
  }

  //
  //
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: EdgeInsets.only(left: 20.0, right: 20.0, top: 70.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  //
                  // Row com as bandeiras de idiomas
                  BandeiraIdiomas(),

                  // espaçamento
                  SizedBox(height: 50),

                  // logo do sistema
                  Image.asset('lib/assets/logo_nexel.png', height: 70),

                  //
                  SizedBox(height: 16),
                  //
                  Center(
                    child: Text(
                      't_004'.tr,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  //
                  SizedBox(height: 32),
                  //
                  // input user
                  EntradaDadosSimples(
                    controllerServidor: userController,
                    iconeSufixo: Icon(Icons.person),
                    labelText: 't_001'.tr,
                  ),

                  //
                  SizedBox(height: 16),

                  // input senha
                  EntradaDadosPassword(
                    controllerPassword: _passwordController,
                    labelTextParameter: 't_002'.tr,
                  ),

                  //
                  SizedBox(height: 10),

                  // botão esqueci a senha
                  Center(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Color(0xFF0062C3),
                      ),
                      onPressed: () {},
                      child: TextoSimples(
                        texto: 't_003'.tr,
                        tamanho: 12,
                      ), // senha // esqueci a senha
                    ),
                  ),

                  // linha divisão - não faz nada
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: const Color.fromARGB(255, 181, 182, 182),
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text('or', style: TextStyle(color: Colors.grey)),
                      ),
                      Expanded(
                        child: Divider(
                          color: const Color.fromARGB(255, 181, 182, 182),
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),

                  // espacamento
                  SizedBox(height: 10),

                  // Botão Entrar
                  ElevatedButton(
                    onPressed: _validarLogin,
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
      ),
    );
  }

  //
  //
  //
  void _validarLogin() async {
    //
    //
    if (userController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      //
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

    //
    mostrarDialogAguardePersonalizado(context, 't_030'.tr, 't_033'.tr);

    //
    bool logSucesso = await chamarApiLoginUsuario();

    if (!mounted) {
      Get.back();
      return;
    }

    if (!logSucesso) {
      await AwesomeDialog(
        context: context,
        dialogType: DialogType.warning,
        width: 500,
        headerAnimationLoop: false,
        animType: AnimType.rightSlide,
        showCloseIcon: true,
        closeIcon: const Icon(Icons.close_fullscreen_outlined),
        title: '',
        desc: 't_017'.tr,
        onDismissCallback: (type) {},
        btnOkOnPress: () {},
      ).show();
      Get.back();
      return;
    }

    //
    gravarPreferenceToken(usuario.token ?? '', userController.text.trim());

    //
    Get.back();

    //
    // verifica se o usuário está cadastrado em mais de uma fábrica
    // caso tenha só uma ..  já vai pra tela de Home direto
    // caso tenha mais de uma ..  vai para uma tela de seleção da fábrica
    //
    buscarListaFabricas();

    //
  }

  //
  //
  //
  Future<bool> chamarApiLoginUsuario() async {
    try {
      //
      // criptografia da senha
      final senhaCriptograda = sha256
          .convert(utf8.encode(_passwordController.text.trim()))
          .toString();

      // json que será enviado para a API
      var bodySend = {
        "nomeDevice": usuario.nomeDevice,
        "ipDevice": usuario.ipDevice,
        "usuarioLogin": userController.text.trim(),
        "password": senhaCriptograda,
      };

      //
      // monta a url
      String url = '/nexel/usuario/login';

      //
      // aguarda a resposta da API
      String respostaServidor = await chamarApiPost(
        bodySend,
        url,
        usuario.token ?? '',
      );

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

  //
  //
  //
  void buscarListaFabricas() async {
    //
    // json que será enviado para a API
    var bodySend = {
      "nomeDevice": usuario.nomeDevice,
      "ipDevice": usuario.ipDevice,
      "codRecordUser": usuario.codRecord,
    };

    //
    // monta a url
    String url = '/nexel/usuario/fabricas';

    //
    // aguarda a resposta da API
    String respostaServidor = await chamarApiGet(
      bodySend,
      url,
      usuario.token ?? '',
    );

    //
    // resposta com erro
    if (respostaServidor == 'erro' || respostaServidor == '[]') {
      //
      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ScreenNenhumaFabrica()),
      );

      return;
    }

    //
    List<dynamic> jsonFabricas = json.decode(respostaServidor);

    //
    if (jsonFabricas.isNotEmpty) {
      //
      Globais.listaFabricas.clear();

      for (var fabrica in jsonFabricas) {
        Globais.listaFabricas.add(
          Fabricas(fabrica['cod_record_fabrica'], fabrica['des_fabrica']),
        );
      }

      if (Globais.listaFabricas.length > 1) {
        //
        // tudo foi validado.. move para a tela para selecionar a fábrica
        print('vai chamar a tela para selecionar a fábrica');
        //
        await Navigator.push(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => ScreenListaFabricas()),
        );
        //
        return;
      } else {
        //
        // atualiza os campos referente à fabrica que foi selecionada
        usuario.codRecordFabrica = Globais.listaFabricas[0].codRecord;
        usuario.desFabrica = Globais.listaFabricas[0].desFabrica;

        //
        // tudo foi validado.. move para a tela principal
        await Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => ScreenHome()),
        );
        //
        return;
      }
      //
    }
    //
  }
}
